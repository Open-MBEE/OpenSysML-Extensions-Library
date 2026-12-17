# OpenSysML Extension Libraries

A community repository of **non-normative** SysML v2 / KerML extension
libraries. They are maintained here and consumed by
[OpenSysML](https://github.com/Open-MBEE/OpenSysML) and any other SysML v2
tool. They are **not** part of the OMG standard library; some of them are
proposed for standardization (DiagramLayout, IdentityMetadata and
MigrationMetadata say so in their doc text).

A model that uses one of these libraries is valid SysML v2 that depends on a
non-normative OpenSysML library; other tools resolve it when given the
`libraries/` folder (OpenSysML bundles the same files as its
`OpenSysML Libraries` folder).

## The libraries

| Library | File | Description | Portability |
|---|---|---|---|
| AnalysisRecords | AnalysisRecords.sysml | Metadata a run, sweep or sample records itself with: when it ran, the tool and command, verdicts and evaluations. | Executing engine |
| DiagramLayout | DiagramLayout.sysml | Diagram geometry: element placement, edge waypoints and the drawing extent. | Any SysML v2 tool |
| DocumentQueries | DocumentQueries.sysml | Calc definitions (OwnedElements, Descendants, Ancestors, …) that document views evaluate to select elements. | Executing engine |
| IdentityMetadata | IdentityMetadata.sysml | Binds notation to repository element identity. | Any SysML v2 tool |
| MOSA | MOSA.sysml | Modular Open Systems Approach (10 U.S.C. § 4401) vocabulary. | Any SysML v2 tool |
| NASASTD7009 | NASASTD7009.sysml | NASA-STD-7009B models-and-simulations vocabulary: the 43 M&S requirements and the Appendix A Requirements Identification Matrix, the recommendations (Appendix B), the Appendix D criticality assessment matrix, the Appendix E capability and results assessment factors with their level definitions, and the section 4.3.8 report of M&S results. | Any SysML v2 tool |
| NPR7123 | NPR7123.sysml | NASA NPR 7123.1D systems-engineering vocabulary: the 17 common technical processes, life-cycle reviews with the Appendix G entrance/success criteria, work-product maturity (Table 5-1, Appendix F), TRLs, the active SE requirements and the Appendix H compliance matrix. | Any SysML v2 tool |
| NPR7120 | NPR7120.sysml | NASA NPR 7120.5F space flight program and project management vocabulary (with NID 7120.148): program types and project categories, the four life cycles with their stages and phases, key decision points and life-cycle reviews with the expected maturity states and objectives of Tables 2-3 to 2-6, oversight roles and authority documents, the Table C-1 requirements and the Appendix C compliance matrix. Builds on NPR7123. | Any SysML v2 tool |
| HDBK1009 | HDBK1009.sysml | NASA-HDBK-1009A systems-modeling vocabulary: the Figure 7-1 metamodel across the requirements, behavior, structure and parametric pillars (stakeholders, expectation statements, needs, goals, objectives, MOEs, MOPs, TPMs, technical requirements), the Figure 7-2 verification and validation metamodel, and the generated work products of sections 8 and 9 as queries and documents. | Any SysML v2 tool |
| NPR7120_7 | NPR7120_7.sysml | NASA NPR 7120.7A IT program and project management vocabulary: the IT life cycle and project phases of section 5.4 and Figures 5-1 and 5-2, KDP-Formulation (5.4.1.2) and the SRR (5.4.2.1) with their criteria, the Formulation Authorization Document, decision memoranda, the Appendix C tables C-1, C-4, C-5 and C-9 and their compliance matrix. Builds on NPR7123 and NPR7120. | Any SysML v2 tool |
| NPR8000_4 | NPR8000_4.sysml | NASA NPR 8000.4C risk-management vocabulary: the risk record of the Continuous Risk Management process (section 3.4.2) with condition, departure, asset, consequence, likelihood and consequence severity in the standard RiskMetadata levels, and the Appendix A dispositions (accept, close, elevate, mitigate, research, watch). | Any SysML v2 tool |
| NPR7150 | NPR7150.sysml | NASA NPR 7150.2D software-engineering vocabulary: the software classes A to F (Appendix D), the `[SWE-nnn]` requirements, the Requirements Mapping Matrix (Appendix C, Table 2) with per-class applicability and tailoring authority, the traceability of Table 1, a project's own mapping matrix, and the software assurance and software safety tasks of NASA-STD-8739.8B Table 1 keyed to the same SWE numbers. | Any SysML v2 tool |
| MigrationMetadata | MigrationMetadata.sysml | What a migration from another modelling language had to make up because the source left it unstated. | Any SysML v2 tool |
| OOSEM | OOSEM.sysml | Object-Oriented Systems Engineering Method artefacts, viewpoints and product views. | Any SysML v2 tool |
| OpenSysMLMathFunctions | OpenSysMLMathFunctions.kerml | exp, ln, log, atan2, ceiling and the Integer quotient the Kernel Function Library omits. | Executing engine |
| OpenSysMLRenderings | OpenSysMLRenderings.sysml | Renderings and views for case and mixed diagrams. `CaseView`/`asCaseDiagram` is a shorter way to write a standard `GeneralView` filtered on case-family metaclasses; the standard route is added by [OpenSysML#886](https://github.com/Open-MBEE/OpenSysML/pull/886). `MixedView`/`asMixedDiagram` is extension-only. `ConnectionContext` is opt-in metadata on an interconnection view: the view also draws the connections of what it exposes, their other ends and the elements containing them, optionally limited by connection type and end type; no standard expose or filter reaches an element through a connection. | Any SysML v2 tool |
| QVTSView | QVTSView.sysml | The QVTS view library, the shape of a query result: `QueryResult`, a view that exposes the elements a query selected and states the query, its source, its `Outcome` (established, path error or model error) and its provenance. Its source is [Open-MBEE/qvts](https://github.com/Open-MBEE/qvts) (`sysml/QVTSView.sysml`), which also develops `QVTSTransformation`; that library is not distributed here. This copy is that file at release [v0.2.0](https://github.com/Open-MBEE/qvts/blob/v0.2.0/sysml/QVTSView.sysml) plus the NON-NORMATIVE statement; nothing checks it against later qvts releases, so re-copy it when qvts changes the file. | Any SysML v2 tool |
| RandomFunctions | RandomFunctions.kerml | Seeded random draws: uniform, uniformInteger, triangular, normal. | Executing engine |
| Simulation | Simulation.sysml | How a behavior is meant to be run: run count, draw resolution, clock, Monte Carlo. | Executing engine |
| StateActivity | StateActivity.kerml | `isActive`: a derived Boolean that is true while a state usage is in its state machine's active configuration. | Executing engine |
| StateMachines | StateMachines.sysml | Pseudostates (choice, junction, shallow/deep history) the grammar has no production for. | Executing engine |
| StateSpaceIntegration | StateSpaceIntegration.sysml | Fixed-step (Euler/RK4) running of StateSpaceRepresentation dynamics. | Executing engine |
| Stochastic | Stochastic.sysml | Probability metadata for branches; a tool unaware of it runs the branches as an unweighted choice. | Executing engine |
| SysMLValidation | SysMLValidation.sysml | KerML/SysML abstract-syntax validation constraints over the reflective metamodel. | Executing engine |

Portability "Executing engine" means an executing engine gives the library its
behavior; the libraries still parse and resolve in any tool — only their
behavior needs an engine.

## Layout

The repository is a KerML 10.3 project interchange: `.project.json` at the
root names the project (`OpenSysML Extensions Library`, publisher `Open-MBEE`,
its `version`, and the OMG standard-library archives the units use) and
`.meta.json` indexes the root namespace each unit declares with a SHA-256
checksum per file, both in the OMG format any SysML v2 tool reads. A tagged
commit of the tree *is* the project; the release `.kpar` is the same files
archived. `./scripts/write-project-meta.py --check` fails in CI when either
manifest drifts from the tree.

`libraries/` is flat: one `library package` per file, and the file stem equals
the package name. SysML resolves libraries by package name, not path, so any
tool can load the directory as-is. The folder these files used to live in,
`OpenSysML Libraries/`, was OpenSysML's library-tier folder; the history here
was imported from Open-MBEE/OpenSysML, and old `#N` references in commit
messages point at that repository.

## Using the libraries

### As a package

A project depends on this library by naming the repository and a tag in its
own `.project.json` (KerML 1.0 §10.3, Table 12):

```json
{
  "name": "MyModel",
  "version": "0.1.0",
  "usage": [
    {"resource": "pkg:git/github.com/Open-MBEE/OpenSysML-Extensions-Library", "versionConstraint": "1.0.0"}
  ]
}
```

The IRI is `pkg:git/<host>/<path>`, optionally `@<version>`; a plain clone
URL with `@<version>` is accepted by package managers and normalised to it. A
package manager installs the repository tree at tag `v1.0.0` (or the release's
`.kpar`, which holds the same files) into the project's library directory,
`lib/` beside `.project.json`, and the tool resolves `import DiagramLayout::*`
from there; the tool itself never fetches. The `usage` entries of this library's own
`.project.json` name the OMG archives
(`https://www.omg.org/spec/KerML/20250201/<Library>.kpar`,
`https://www.omg.org/spec/SysML/20250201/<Library>.kpar`) its units import,
so a manager installs the standard library the same way.

### As a Go module

The repository is also a Go module, so a Go program bundles the project by
version instead of copying the files:

```go
import extensionslibrary "github.com/Open-MBEE/OpenSysML-Extensions-Library"

units, err := fs.Glob(extensionslibrary.FS(), "libraries/*")
```

`FS()` holds `libraries/`, `engine-contract.json`, the two manifests and
`LICENSE` as they are at the required version; `go.sum` records its hash. A
test holds the embedded files to `.meta.json`.

The `v1.0.0` tag predates the Go package, so require a later release, or a
commit: `go get github.com/Open-MBEE/OpenSysML-Extensions-Library@<commit>`.

### Per tool

Every tool also needs the OMG standard library (`sysml.library`).

- **OMG pilot batch validator** —
  `validate-sysml-batch --library <sysml.library> libraries <your model dir>`
  (`validate-sysml --library DIR [--root DIR] FILE|DIR...`). The validator in
  this repository (`./scripts/download-pilot-sysml-validator.sh`) builds the
  same program.
- **Pilot Eclipse** — import this repository into the workspace as a project
  alongside `sysml.library`, so the editor indexes it the same way.
- **SysON** — import the `.sysml` files into the project, or into a library
  project it references if your SysON version supports that; see SysON's
  documentation. SysON does not execute behavior, so the portable libraries
  are the ones that matter there.
- **sysml-toolkit** —
  `sysmlv2 check --lib <sysml.library> libraries/*.sysml libraries/*.kerml model.sysml`,
  or pass the release `.kpar` (the CLI expands `.kpar` inputs).
- **OpenSysML** — bundled: it requires this repository as a Go module (see
  [As a Go module](#as-a-go-module)) and embeds the files of the required
  version in its binaries, where they keep the names `OpenSysML Libraries/<file>`.
  It holds no copy of them; `scripts/sync-extension-libraries.sh` there moves
  the required version. Edits land here first. A newer
  revision than the bundled one is read as a project: name the release `.kpar`
  beside the model (`sysml -validate model.sysml opensysml-extensions-library-1.0.0.kpar`),
  or install the tag's tree or the `.kpar` under `lib/` beside the model's
  `.project.json`, which names it as
  `pkg:git/github.com/Open-MBEE/OpenSysML-Extensions-Library` (`sysml -validate <project>`).

## Versioning

Releases are semver tags `vX.Y.Z` on `main`:

- **MAJOR** — removing or renaming a library or a public element, or changing
  its meaning.
- **MINOR** — adding a library or element.
- **PATCH** — documentation and doc-comment changes and fixes that keep names
  and meaning.

The tag equals `.project.json`'s `version`: a release-prep commit bumps the
`version` field (and nothing else need change — `.meta.json` carries no
version), then the maintainer tags `vX.Y.Z` on that commit. The release
workflow refuses a tag that does not equal the committed `version`, re-checks
the manifests against the tree, builds
`opensysml-extensions-library-X.Y.Z.kpar` with `./scripts/build-kpar.py
--version X.Y.Z` and attaches it to the GitHub release. The archive is derived
from the tag's tree and its two manifests, so the tree a package manager
installs from GitHub and the `.kpar` are one project; the build is
byte-deterministic (sorted entries, deflate, 1980-01-01 dates). Consumers pin
a tag through `versionConstraint`.

## Engine contract

`engine-contract.json` lists the qualified names in `libraries/` that
OpenSysML's engine binds to — the functions its runtime registry implements,
the metadata and features it reads, the DocumentQueries elements its document
and query plans compile, and the names the SysML v1 migrator writes into user
models. OpenSysML binds by qualified name, so those names are an API: removing,
renaming or changing an entry is a breaking change and needs `contract`
bumped, a coordinated Open-MBEE/OpenSysML pull request that moves the version
of this module it requires, and a MAJOR release. Additions are MINOR.

`./scripts/check-engine-contract.sh` validates the manifest and resolves every
entry against `libraries/` on the pinned pilot; in pull requests it also diffs
the manifest against the base and fails on unannounced breaking changes.

## Validation

`./scripts/validate-libraries.sh` runs the pinned OMG pilot batch validator
(`scripts/pilot-pin.sh`) over `libraries/` and requires zero errors and zero
warnings. `validation/allowed-warnings.txt` is empty: no warning is
allow-listed, and the ratchet fails on any allow-list entry the validator no
longer emits.

## License

Apache-2.0. Every library was authored in OpenSysML; no OMG material is
redistributed here.
