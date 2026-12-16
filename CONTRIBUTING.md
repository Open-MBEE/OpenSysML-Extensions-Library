# Contributing

## Proposing a library

Open an issue or pull request stating the library's purpose, its intended
consumers, and its portability (any SysML v2 tool, or an executing engine).

## Naming

- UpperCamelCase; the package name equals the file stem.
- One top-level `library package` per file.
- Never reuse an OMG standard-library package name.
- `.kerml` only for KerML-only content; everything else is `.sysml`.

### Rendering and view vocabulary

Use a standard filtered view wherever one exists; a library name is only an
optional shorter form of it. The extension libraries are for what standard
SysML cannot express: mixed diagrams, results from runs, and layout. A
proposal for new rendering or view vocabulary must show that no standard view
(a `GeneralView`, `GridView`, `InterconnectionView` or other standard view
with a filter) expresses the same diagram.

## Documentation

- A top-level `doc` that says NON-NORMATIVE and what the library is for.
- Every public definition documented.

## Validation

- `./scripts/validate-libraries.sh` must pass on the pinned pilot with 0
  errors and 0 warnings.
- `validation/allowed-warnings.txt` only shrinks: never add an entry.
- Never write `standard library package` — that keyword is reserved for the
  OMG standard library and the pilot validator warns on it.
- A README table row is required; CI checks the table against `libraries/`.
- Run `./scripts/write-project-meta.py` after changing anything under
  `libraries/` or `LICENSE` and commit the regenerated `.meta.json`; CI runs
  it with `--check` and fails when a checksum, the root-namespace index or
  `.project.json`'s fields and `usage` list drift from the tree. The `usage`
  list is derived from the imports and qualified references in the units, so
  a new dependency on an OMG standard-library archive is added there.
- State the semver impact of your change in the pull request (see Versioning
  in the README).

## The engine contract

`engine-contract.json` records the qualified names OpenSysML binds to.
Changing or removing a manifest entry is a breaking change: it needs
`contract` bumped, a coordinated Open-MBEE/OpenSysML pull request that
moves the version of this module it requires, and a MAJOR release. New engine
bindings are added to the manifest by the OpenSysML-side pull request that
introduces them — upstream there first.

## Review

At least one maintainer approval. Changes OpenSysML's runtime depends on need
a matching OpenSysML pull request that moves the version of this module it
requires. OpenSysML holds no copy of the libraries, so every edit comes here.

## Releasing

1. Open a release-prep pull request that sets `version` in `.project.json` to
   the version the tag will carry (semver per the README); `.meta.json` does
   not change. CI checks the field.
2. After it merges, a maintainer tags that commit `vX.Y.Z`. `release.yml`
   fails when the tag does not equal the committed `version`, otherwise builds
   the `.kpar` from the manifests and attaches it to the GitHub release.

## Bumping the pilot pin

Edit `scripts/pilot-pin.sh` (`PILOT_TAG` and `PILOT_COMMIT` together) and
re-run `./scripts/verify-pilot-pin.sh` and `./scripts/validate-libraries.sh`.

## Re-copying QVTSView

`libraries/QVTSView.sysml` is `sysml/QVTSView.sysml` of Open-MBEE/qvts at the
release `scripts/qvts-pin.sh` pins, plus the NON-NORMATIVE statement. Never
edit it here: change it in qvts. When the weekly `QVTS drift` workflow fails,
copy the file from the qvts release that carries the change, keep the
NON-NORMATIVE statement, set `QVTS_TAG`, `QVTS_COMMIT` and `QVTS_BLOB`
together and re-run `./scripts/check-qvts-view.sh --upstream`.
