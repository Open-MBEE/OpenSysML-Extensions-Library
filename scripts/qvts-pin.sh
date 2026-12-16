#!/usr/bin/env bash
# Single source of the Open-MBEE/qvts pin that libraries/QVTSView.sysml is
# copied from, sourced by scripts/check-qvts-view.sh.
#
# The tag names the release; the commit is what the tag must resolve to, and
# the blob is the git object id of QVTS_PATH at that commit, so the copy can be
# checked without reading qvts. Change them together, in the pull request that
# re-copies the file.
QVTS_REPO="${QVTS_REPO:-Open-MBEE/qvts}"
QVTS_TAG="${QVTS_TAG:-v0.2.0}"
QVTS_COMMIT="${QVTS_COMMIT:-376d9a2477e9a1e08830ff609a8fbf13932b47b4}"
QVTS_PATH="${QVTS_PATH:-sysml/QVTSView.sysml}"
QVTS_BLOB="${QVTS_BLOB:-fd1b678cc9d5ae4c2741c4bb40323669dbc95a4e}"
# Branches and tags of qvts watched for a change to QVTS_PATH, space separated.
QVTS_WATCH_REFS="${QVTS_WATCH_REFS:-develop}"
