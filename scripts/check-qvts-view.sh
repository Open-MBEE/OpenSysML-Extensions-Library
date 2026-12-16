#!/usr/bin/env bash
# Check libraries/QVTSView.sysml against its source, sysml/QVTSView.sysml in
# Open-MBEE/qvts at the release scripts/qvts-pin.sh pins.
#
# Without arguments: the copy, less the NON-NORMATIVE statement this repository
# adds, must be byte-identical to the pinned blob. Needs no network.
#
# With --upstream: also ask GitHub that the pinned tag still resolves to the
# pinned commit, that the commit holds the pinned blob, and that every watched
# ref still holds it. Needs gh and a GH_TOKEN that can read the qvts repository.
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
# shellcheck source=scripts/qvts-pin.sh
. "$repo_root/scripts/qvts-pin.sh"

upstream=0
case "${1:-}" in
"") ;;
--upstream) upstream=1 ;;
*)
	echo "usage: $0 [--upstream]" >&2
	exit 2
	;;
esac

copy="$repo_root/libraries/QVTSView.sysml"
note_1=$'\t * NON-NORMATIVE QVTS view vocabulary for SysML v2; not part of the OMG'
note_2=$'\t * SysML or KerML standard library.'

for line in "$note_1" "$note_2"; do
	count="$(grep -cxF -- "$line" "$copy" || true)"
	if [[ "$count" -ne 1 ]]; then
		echo "error: libraries/QVTSView.sysml has $count line(s) reading '${line#$'\t'}', expected exactly one" >&2
		echo "       the NON-NORMATIVE statement is the only difference allowed from $QVTS_REPO $QVTS_PATH" >&2
		exit 1
	fi
done

blob="$(grep -vxF -e "$note_1" -e "$note_2" "$copy" | git hash-object --stdin)"
if [[ "$blob" != "$QVTS_BLOB" ]]; then
	echo "error: libraries/QVTSView.sysml without the NON-NORMATIVE statement is blob $blob," >&2
	echo "       but $QVTS_REPO $QVTS_PATH at $QVTS_TAG ($QVTS_COMMIT) is blob $QVTS_BLOB" >&2
	echo "       the copy has drifted from its source: change the file in $QVTS_REPO, re-copy it from" >&2
	echo "       a release and move scripts/qvts-pin.sh in the same pull request" >&2
	exit 1
fi
echo "libraries/QVTSView.sysml matches $QVTS_REPO $QVTS_PATH at $QVTS_TAG ($QVTS_BLOB)"

if [[ "$upstream" -eq 0 ]]; then
	exit 0
fi

# qvts_api prints one field of a GitHub API answer about the qvts repository.
qvts_api() {
	local what="$1" jq="$2" out
	if ! out="$(gh api "repos/$QVTS_REPO/$what" --jq "$jq")"; then
		echo "error: cannot read repos/$QVTS_REPO/$what; GH_TOKEN must be able to read $QVTS_REPO" >&2
		exit 1
	fi
	printf '%s' "$out"
	return 0
}

resolved="$(qvts_api "commits/$QVTS_TAG" .sha)"
if [[ "$resolved" != "$QVTS_COMMIT" ]]; then
	echo "error: $QVTS_REPO tag $QVTS_TAG resolves to $resolved, scripts/qvts-pin.sh pins $QVTS_COMMIT" >&2
	exit 1
fi

pinned="$(qvts_api "contents/$QVTS_PATH?ref=$QVTS_COMMIT" .sha)"
if [[ "$pinned" != "$QVTS_BLOB" ]]; then
	echo "error: $QVTS_REPO $QVTS_PATH at $QVTS_COMMIT is blob $pinned, scripts/qvts-pin.sh pins $QVTS_BLOB" >&2
	exit 1
fi
echo "Pin verified: $QVTS_REPO tag $QVTS_TAG is $QVTS_COMMIT and holds blob $QVTS_BLOB"

fail=0
for ref in $QVTS_WATCH_REFS; do
	head="$(qvts_api "commits/$ref" .sha)"
	# The commit was just read, so a failure here means the file is gone.
	if ! current="$(gh api "repos/$QVTS_REPO/contents/$QVTS_PATH?ref=$head" --jq .sha 2>/dev/null)"; then
		echo "error: $QVTS_REPO at $ref ($head) has no $QVTS_PATH: qvts moved or removed the file after $QVTS_TAG" >&2
		fail=1
	elif [[ "$current" != "$QVTS_BLOB" ]]; then
		echo "error: $QVTS_REPO $QVTS_PATH at $ref ($head) is blob $current, the copy is blob $QVTS_BLOB from $QVTS_TAG" >&2
		echo "       qvts changed the file after $QVTS_TAG: re-copy it from the release that carries the" >&2
		echo "       change and move scripts/qvts-pin.sh in the same pull request" >&2
		fail=1
	else
		echo "$QVTS_REPO $QVTS_PATH at $ref ($head) is still blob $QVTS_BLOB"
	fi
done
exit "$fail"
