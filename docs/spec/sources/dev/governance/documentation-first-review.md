# Package-wide documentation-first review

- Date: 2026-12-04
- Authority: maintainer request to clarify the original purpose throughout the package
- Scope: documentation, instructions, routes, templates, help, and generated site;
  no feature/runtime implementation, deployment, or new live agent evaluation
- Standing requirements: [project purpose](../goals/project-purpose.md)

This is a review record, not another requirements owner. The purpose is unchanged:
help experts write the spec, then let it govern scientific-grade development.
Natural-language instructions are functional inputs to the agent loop; their
failure can alter scientific outcomes despite correct software execution.

## Findings and corrections

| Surface / failure path | Correction and owning artifact |
| --- | --- |
| Stable purpose competed with a long plan/progress history. | Extracted the existing purpose and governing requirements into `dev/goals/project-purpose.md`. `AGENTS.md` requires it before feature procedures; `project-plan.md` now owns priorities/progress only. |
| The architecture's control-flow diagram placed implementation before durable artifact updates. | `dev/architecture/design.md` now routes through governing purpose, elicitation, a reviewed written spec, bounded execution, verification, and drift reconciliation. |
| Directory guides could be satisfied by empty folders and vague reminders to document later. | Local and seeded goals/features/architecture/decisions/schemas/governance guides explain how to populate the spec, establish authority/status, review it before implementation, and reconcile affected artifacts. |
| Completion-focused instructions could be read as retrospective documentation. | Agent entry points, artifact lifecycle, development/consultation workflows, and local/seeded R-package guidance require accepted governing requirements first. Completion records conformance and unresolved work, not first-time specification. |
| Setup and migration approval could be mistaken for design/scientific acceptance. | Public onboarding, API help for setup/migration/validation, and feature journeys separate structural installation, filesystem migration authority, expert specification review, and implementation authority. |
| Public discovery emphasized optional routing evaluation as the numbered main journey. | README now presents the specification lifecycle before tooling. Site navigation and article groups put the authoring guide first; evaluation and SBOM articles explain their supporting roles. CLI prerequisites move into optional evaluation. |
| Existing rationale described preserving reasoning but left the prior-review sequence implicit. | The rationale article explicitly connects expert authorship, specification review, governed development, and reconciliation; its empirical cycle no longer places documentation after implementation. |
| Historical proposals and scores could appear to grant current authority or prove current effectiveness. | Legacy architecture/POC documents and early ADRs carry authority/capability boundaries. The pinned health report is labeled historical, not validation of the clarified instructions. Bodies/results remain historical evidence. |
| Release notes still described maintaining artifacts while working. | Current NEWS describes the original documentation-first purpose and the setup/readiness distinction. |
| Generated HTML, Markdown, and LLM-facing instructions retained earlier wording. | Regenerated Rd help, README, pkgdown home/reference/all six articles, generated `AGENTS.md`, and `llms.txt` from current sources; checked those actual outputs. No publication is implied. |
| A documentation-only edit changed a pinned source checksum. | Existing evidence tooling correctly reported the changed R source. Review compared parsed R expressions with HEAD and verified migration tests before refreshing only that source's baseline; see verification below. |
| Structural tests could be reported as proof of effective agent behavior. | Governing requirements and R-package workflow explicitly require review of authority/route/action chains and distinguish structural evidence from behavioral evidence. The failed pilot remains failed. |
| Human readability and agent interpretation could be optimized separately. | The standing purpose, authoring guide, and local/seeded conversation workflow make both acceptance criteria for one specification. Expert review and fresh-agent behavior use the same scenarios; no parallel machine-only spec is introduced. |

## Route and action walkthrough

The 2026-12-09 [descriptive clarification](../goals/project-purpose.md#iterative-specification-within-agile-development)
explains that documentation first is an evolution within Agile: engineering
precision, rapid prototypes, working increments, and feedback inform an evolving
specification. It is not comprehensive up-front design. This wording introduces
no new workflow, prototype procedure, review gate, or scaffold generation.
Historical pilot results below are not evidence about the new description's
comprehensibility; no new human or agent trial was run.

Package-help edits change comments only: parsed expressions in the two affected
R files match `4b50be4`. Following the existing evidence-review procedure, only
the migration-source checksum and its revision description were refreshed after
that review. Scaffold instructions, generation defaults, and procedures retain
their existing behavior; new setup and unchanged reruns were checked using the
original generation. The change explains the approach to readers rather than
adding a feature or an instruction-effectiveness claim.

README, Rd help, and pkgdown were regenerated; 182 local links/anchors across
the homepage, three affected articles, and two help pages resolve. The offline
evidence check has no errors and retains declared disputes/external-unchecked
states. It also retains a checksum discrepancy for the unchanged tracked
`tests/testthat/test-agentic-context.R`; that unrelated baseline was not refreshed.
The managed book's normal freshness check records its derived-output state.

| Case reviewed | Expected consequence of the current instructions |
| --- | --- |
| Clear example task inside a requirements-development pilot | Preserve the pilot's documentation deliverable. Example selection does not authorize unreviewed implementation. |
| Legacy repository or a structurally valid empty scaffold | Establish/populate the spec and present actual documents for expert review; legacy code is behavior evidence. |
| Narrow workflow conflicts with the project's purpose | Recover the standing purpose first and reconcile the conflict; the narrower procedure cannot silently weaken it. |
| Routine change governed by already accepted requirements | Reuse the accepted spec and proceed within implementation authority; no repeated full-project interview is required. |
| Accepted spec changes while implementation remains old | Identify affected code/data/tests/derived docs, reconcile and verify them, and keep outstanding drift explicit. |
| Instructions change but R functions/tests still pass | Treat the instructions as behavior-defining engineering artifacts. Do not infer scientific adequacy or effective agent behavior from package tests. |

These are static authority/route/action walkthroughs, not independent agent
sessions. Review covered live entry points, maintained goals/architecture/
governance/workflows/features/contracts, scaffold guides, public articles and
function-help boundaries, plus their generated publication copies. Historical
proposal/experiment contents were reviewed for status and authority, not for
current validity of their hardware, product, or deployment recommendations.

## Verification and remaining acceptance

Full package tests pass (260 expectations), including the 70 scaffold expectations.
The R expressions in `R/agentic-context.R` are identical to HEAD: changes there
are documentation only. The setup/migration/validator help and README regenerate;
the pkgdown site builds with all six articles and refreshed LLM-facing copies.
A vignette index/title mismatch discovered during the build was corrected.
The source package builds with vignettes and `R CMD check --no-manual
--no-build-vignettes` completes with status OK. The final dual-audience authoring
guidance is included in the reviewed sources and generated article.
An offline link scan covered 86 source Markdown/Rmd documents and 44 generated
HTML pages with no unresolved relative link targets. It did not verify external
URLs, fragment semantics, or instruction effectiveness. Shared local/seeded
conversation, artifact-lifecycle, and R-package procedures match, and generated
LLM-facing copies contain the current source content.

The existing evidence check exposed the edited source before rebaselining.
Only the `migration-source-safety` link for `R/agentic-context.R` receives a new
reviewed checksum/revision after checking the unchanged R expressions and tests.
Other baselines and the existing external dispute/pending ontology mapping remain
unchanged. This review does not claim checksum equivalence proves semantics.

The corrected instructions have **not** received a new independent behavioral
pilot. The prior scores and failed RegionalCurve implementation are not evidence
of their effectiveness. Before claiming behavioral acceptance, use a separately
authorized fresh-session pilot that demonstrates expert-reviewed written
requirements before implementation, preserves the requested stage, and exposes
uncertainty/drift rather than silently making scientific choices. No such run,
new model usage, or automatic drift-reconciliation tooling was added here.

The RegionalCurve candidate remains uncommitted and unaccepted; its implementation
is stopped. Recovery belongs to `../checkpoints/current/onboarding-pilot-recovery.md`.
The accepted [lightweight drift-review direction](../features/requirements-and-domain-context.md#drift-detection-and-resolution)
uses the existing agent/human review process with cited evidence and scoped
decisions. Bespoke drift-checker development is stopped.
The maintainer's follow-up question about deterministic two-audience testing is
addressed by the draft protocol in `../features/agentic-routing-evaluation.md`.
It separates deterministic checks/scoring from variable human/model behavior and
keeps performance and critical failures visible in each lane. No new test runner
or experiment was implemented as part of this documentation review.
