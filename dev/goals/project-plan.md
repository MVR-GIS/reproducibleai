# Project plan

Current status consolidated on 2026-12-11. The standing
[project purpose and requirements](project-purpose.md) govern this plan.
This file records priorities, delivery state, and remaining work; feature owners
hold the detailed requirements, designs, and evidence.

## Current objective

Use the completed tooling on real projects before adding more machinery.
“Documentation first” describes the existing iterative Agile approach:
specify/review the next useful increment, build or prototype, verify and learn,
then reconcile. The recent wording clarification introduced no new workflow,
prototype procedure, review gate, or scaffold-generation default.

The SDD/Agile documentation increment is pushed on main at `c6f1737`.
It includes accurate SDD positioning, AGENTS.md-first guidance, explanatory Agile
framing, and refreshed package/specification sites. Version `2026.12.8` is the
current package source version. Commit/site publication and a formal tagged
package release are separate; no matching release tag was found in the
2026-12-09 remote-tag check.

## Current and next increments

1. **Refresh existing project books first — complete and pushed.**
   The maintainer selected RegionalCurve and fgstudio and requested the refresh
   before reviewing their books. Both received the accepted presentation-3
   improvements after checking exact six-file diffs and complete isolated
   previews. RegionalCurve is pushed at `d3accbe`; fgstudio at `ff6af81`.
   The [book owner](../features/specification-book.md#implementation-and-ongoing-use)
   records build/preservation evidence. Generated outputs remain Git-ignored;
   only presentation sources were pushed. Local books show current working
   content, including fgstudio's preserved unfinished work. No hosting/CI
   changes or publication of those unfinished sources were included.
2. **Evaluate through ordinary project use.** The maker reviewed both refreshed
   books and found the format extremely helpful for drilling into existing specs.
   Continue with fgstudio as the active native-project priority.
   Further condensation, deduplication, and presentation work follow concrete
   feedback. Synthetic trials are not a prerequisite.
3. **Lightweight agent-driven drift review — accepted; bespoke machinery stopped.**
   The [owning requirements and prototype findings](../features/requirements-and-domain-context.md#drift-detection-and-resolution)
   focus on meaningful inconsistencies, cited evidence, uncertainty, and decisions
   for the expert. Native agent/human review supplies semantic interpretation;
   existing deterministic tools support it. The unreleased file-change checker
   is retired and preserved outside the package. No new runtime, mandatory
   ledger/report, approval stage, or detector is planned. The prototype identified
   a small read-only migration-planning side effect; its correction and regression
   are verified. Full package checking passes with zero errors, warnings, or notes,
   including 715 expectations, all eight vignettes, and opt-in local Quarto checks
   with no skips. Further feedback comes from ordinary project work.

This sequence does not resume paused scientific/reference work, add a new agent
runtime, enable adapters, or authorize updates to every workspace repository.

### Dedicated drift-review experiment: closed

**Closed by the maintainer, 2026-12-11.** The fgstudio western-junction Hydro
qualification investigated a known scientific input question. Its measurements
are preserved in that project's performance record; the scientific source choice
remains separate and unresolved. This was an indirect test and did not demonstrate
more efficient discovery of specification drift or justify further development
time. No follow-on pilot, additional report, or bespoke drift feature is planned.

Drift checking and prevention remain core goals. Continue the existing consistency
workflow during ordinary development. Revisit guidance or routing only when an
actual missed requirement, contradictory instruction, or unsupported change
demonstrates a specific problem worth correcting. Do not automatically resume the
Hydro investigation or replace this experiment with another contrived trial.

## Delivered capabilities

| Capability | Current state and owner |
| --- | --- |
| Context foundation and legacy migration | Deterministic create-only setup, reviewed legacy migration, and structural validation are implemented. Existing owners are preserved; setup does not accept scientific requirements. [Scaffold contract](../features/agentic-context-standard.md). |
| Conversational requirements and decision consolidation | Local and seeded guidance is usable, with RegionalCurve documentation/pilot feedback, focused questioning, scoped readbacks, and consolidation after decisions. No further synthetic trial is required before ordinary use. [Onboarding](../features/invisible-onboarding.md). |
| Version-aware scaffold updater | Read-only planning and reviewed application preserve customization and expose unknown/deferred comparisons. Initial reproducibleai and fgstudio updates are applied, verified, and pushed. Installing a package does not upgrade repository instructions. [Updater](../features/scaffold-updater.md). |
| Markdown regions | Opt-in body comparisons, protected text, provenance, and reproducibleai enrollment are implemented and verified. Other enrollments require reviewed candidates; the default remains untagged. [Regions](../features/markdown-regions.md). |
| Specification book | Setup/build/check, source snapshots, independent archives, freshness, grouped presentation 3, provenance framing, and pkgdown pairing are implemented. Presentation 3 is adopted in reproducibleai, RegionalCurve, and fgstudio, with positive maker-use feedback on the refreshed project books. [Book](../features/specification-book.md). |
| SDD positioning and platform strategy | Public guidance describes actual capabilities and favors native AGENTS.md support. Automatic adapter generation is deferred. [Interoperability](../features/agentic-context-standard.md#sdd-alignment-and-interoperability). |
| Evidence-link diagnostics and domain conventions | Optional offline checks cover declared links, local source hashes, bounded metadata, and review states. Manual source/module/parent conventions and bibliography interchange have scoped pilot evidence. Further integrations remain paused. [Requirements/domain context](../features/requirements-and-domain-context.md). |
| Lightweight drift review | Existing agents/human reviewers assess accepted requirements against code, tests, and workflows, presenting consequential evidence-backed cases. The prototype found one minor current contract mismatch and confirmed a known historical fix. No general effectiveness claim or dedicated checker. [Owner and limits](../features/requirements-and-domain-context.md#drift-detection-and-resolution). |
| Evaluation facilities | Read-only routing evaluation and deterministic criterion/scoring tools exist. Human comprehension and observed agent behavior remain separate lanes; unassessed results are not passes. [Evaluation](../features/agentic-routing-evaluation.md). |

These increments have completed their accepted software/documentation loops;
ordinary-use effectiveness evidence remains bounded. The book owner records the
release baseline package checks, including the full `2026.12.8` check.
Historical expectation counts and pilot scores belong with that evidence, not
as a competing description of current package readiness.

## Workspace adoption

This is the bounded 2026-12-09 inventory, not an instruction to synchronize all
repositories. Package version, scaffold generation, and book presentation are
different dimensions.

| Repository | Recorded state | Current scope |
| --- | --- | --- |
| reproducibleai | Presentation 3 adopted; file-level updater and region enrollment applied. Lightweight drift-review consolidation and the small migration correction are verified. | Use existing tools and native agent review in ordinary project work. Bespoke drift-checker development is stopped. |
| RegionalCurve | Presentation 3 adopted and pushed; local book is fresh and positively reviewed. Its older scaffold manifest is unchanged; an updater plan has eight manual-review items and one new file, outside this book refresh. | Domain/data gaps remain unchanged. kableExtra is now installed and locally verified; the full legacy pkgdown article build has not been rerun. The package homepage and book are available locally. |
| fgstudio | Presentation 3 adopted and pushed; local book is fresh. The current scaffold updater preserves all 22 paths. All 41 unrelated working changes are preserved. | Review the current local book while continuing active project work. Generated pages are ignored and were not included in the six-file commit. |
| fluvgeo | Existing scaffold, no book in this inventory. | Deferred legacy requirements-population/adoption exercise, distinct from native-project book evaluation. |
| FGDB, FG-architecture, fg-qgis-toolbox, FG-User-Manual, ohwm2 | Existing scaffolds; no books in this inventory. Several contain local work; FG-User-Manual is on to-pdf. | Not selected for this rollout. Inspect their own instructions/state and obtain scoped adoption review before changes. |

Each repository and book must function independently. Cross-repository links
preserve relationships without importing sibling source or adding coordinated
build, freshness, or publication dependencies. Customer deployments are outside
this task.

## Drift review in ordinary development

Keeping accepted requirements and implementation aligned remains a core goal.
Drift prevention and checking are active; the first deterministic file-change
approach was inefficient. Retiring it does not remove the goal or foreclose
better lightweight approaches supported by actual project experience.
The [accepted lightweight approach](../features/requirements-and-domain-context.md#drift-detection-and-resolution)
uses native agent/human review and the existing consistency workflow. Define
authority, evidence, outcomes, and consequential decisions; delegate investigative
methods to the agent. Changed files alone do not justify an expert decision.

Existing scaffold checks, evidence diagnostics, book freshness, Git, and package
tests retain their bounded roles. They do not establish requirements completeness,
source support, semantic consistency, or scientific validity. Interpret findings
in the owning artifacts and verify authorized reconciliation. Bespoke drift
machinery is stopped, not an unfinished implementation increment to resume.

## Evaluation and feedback

- The maintainer-led RegionalCurve documentation session was useful with
  reasonable effort. Early paired questions were the reported friction; stale
  open questions prompted the implemented consolidation improvement. Its
  [assessment](../features/invisible-onboarding.md#maintainer-led-regionalcurve-documentation-pilot)
  records the outcome and limits.
- Human comprehension and observed agent behavior remain separate evidence.
  Neither passing software tests, positive maker feedback, nor an agent's stated
  understanding proves general instruction effectiveness.
- The read-only migration review found an index-cache side effect, confirmed
  the existing fix for a known tracking defect, and dismissed consistent
  documentation/help edits. This supports a small correction, not a claim that
  new machinery or elaborate prompts outperform native review. The maintainer
  accepted simplification and stopped dedicated drift-checker development.
- The maker found the refreshed RegionalCurve and fgstudio books extremely
  helpful for inspecting existing specifications. This is bounded maker-use
  feedback; no additional human or agent trial ran.
- The [synthetic pilot](../features/agentic-routing-evaluation.md#small-pilot-comprehension-and-consolidation-behavior)
  is deferred by maintainer direction. Materials and the byte-verified preserved
  archive remain under workspace `.agents/evaluations/`; no trials ran.
  Resume only on explicit request justified by observed project failures.
- Earlier routing scores are a historical baseline, not evidence about current
  instructions. Optional follow-up belongs to the
  [paused evaluation checkpoint](../checkpoints/current/agentic-routing-evaluation-paused.md);
  no live model runs are authorized by this plan.

## Deferred work and preserved boundaries

| Work | Disposition and resume condition |
| --- | --- |
| Dedicated drift-review experiment | Closed. The western-junction measurements are preserved by fgstudio; no further trial or report is planned. Use actual failures in ordinary development to justify any narrowly scoped instruction improvement. |
| Bespoke drift-checking machinery | Stopped. The unreleased prototype is retired; no active detector, ledger, runtime, or elaborate prompt-framework backlog. Preserve the core alignment goal through lightweight review and ordinary-use feedback. |
| Zotero/source-traceability expansion and organizational ontology alignment | Paused. Resume with a selected source/export or parent-policy snapshot, intended access scope, and responsible review. USACE remains a configurable example. [Checkpoint](../checkpoints/current/context-evidence-paused.md). |
| RegionalCurve feature implementation | Separate project work, not a remaining reproducibleai implementation task. Premature province-curve work is preserved; Bieger unit and drainage-range concerns and draft comparison-plot requirements remain recorded. [Recovery state](../checkpoints/current/onboarding-pilot-recovery.md). |
| Telemetry, route ablation, leakage, and model-sensitivity experiments | Research proposals, not accepted requirements for the current runtime or an AI-service dependency. Reconcile a demonstrated need before proposing implementation; original input is in [the telemetry handoff](../checkpoints/current/telemetry_handoff.md). |
| Automatic platform adapters | Deferred; favor native AGENTS.md convergence. A thin reference for a compatible platform is an exceptional, specifically reviewed integration. |
| Additional book polish, source condensation, and single-file export | Wait for ordinary-use feedback and a concrete need. Do not reopen the delivered book increment or silently alter source requirements. |
| Workspace-wide scaffold updates, region enrollment, or default activation | Individual reviewed plans only; neither package installation nor book refresh authorizes them. |
| SBOM GitHub Action repair | Deferred behind higher-value features. The workflow is paused and retains manual-only triggers. Diagnose/verify the failure before explicitly re-enabling automation; package SBOM functions are preserved. |
| New orchestration, automatic semantic migration/fixes, model-judge scoring, multi-turn SDK execution, and tuning grids | Not accepted implementation scope. Core deterministic package functions must remain usable without an AI service. |

Historical detail remains in owning features, decisions, checkpoints, and Git.
Do not interpret an old “next” or paused handoff as current implementation
authority. Routine work continues under accepted requirements; material new
requirements/designs return for expert review.
