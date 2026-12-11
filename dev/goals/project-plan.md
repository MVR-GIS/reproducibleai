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

The SDD/Agile guidance, lightweight drift-review consolidation, and adoption
status consolidation are pushed through `12dfade`. The maintainer accepted
release `2026.12.11`, including the publication-neutral footer and intentional
historical-documentation deletions, and authorized the signed commit/tag,
push, and GitHub release publication. This release supersedes the untagged
`2026.12.8` candidate. The release record is
[v2026.12.11](https://github.com/MVR-GIS/reproducibleai/releases/tag/v2026.12.11).

## Current and next increments

1. **Refresh and publish the two selected project books — complete.**
   RegionalCurve and fgstudio received the accepted presentation-3 improvements,
   reviewed scaffold updates, and manual local publishing configuration.
   RegionalCurve is published at `907d364`, with release `2026.12.11`;
   fgstudio is published at `98b5ace`, without a package release.
   The [book owner](../features/specification-book.md#implementation-and-ongoing-use)
   records build and preservation evidence. Both track locally built `docs/`
   with the book under `docs/spec/`, served by GitHub Pages from `main:/docs`.
   fgstudio's public build uses committed application sources plus the approved
   publishing changes; its unrelated unfinished work remains local.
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
4. **Publication-neutral book footer and release `2026.12.11` — accepted and verified.**
   The [accepted requirements and design](../features/specification-book.md#publication-neutral-footer)
   replace the misleading "not published" default in new-book templates and
   explicitly adopt neutral wording in this repository. Existing configured
   projects remain untouched. The `2026.12.11` source archive and release notes
   are accepted; package checking passes with zero errors, warnings, or notes,
   including all eight vignettes. Local site build/link/freshness evidence is
   recorded in the managed book's manifest and external release-review files.
   The maintainer approved tagging/publication and inclusion of the existing
   documentation deletions; no candidate-review decision remains open.
5. **Build-and-publish maintenance — implemented.**
   The [book owner](../features/specification-book.md#checkout-stability-and-documentation-maintenance)
   records the repository-local checkout-byte policy and retired competing recipe.
   Keep general agent-loop instructions unchanged. This is a repository-local
   maintenance correction, with no new audit process or package behavior.
6. **Build metadata review noise — implemented.**
   [Central build provenance](../features/specification-book.md#central-build-provenance-and-stable-artifact-pages)
   keeps revision/rendering context on the existing Artifact finder page with
   links from source pages. Preserve exact snapshots, per-source checksums and
   states, existing JSON provenance, and current general agent-loop instructions.
   This is development work after release `2026.12.11`; no new release is implied.

This sequence does not resume paused scientific/reference work, add a new agent
runtime, enable adapters, or authorize updates to every workspace repository.

## Delivered capabilities

| Capability | Current state and owner |
| --- | --- |
| Context foundation and legacy migration | Deterministic create-only setup, reviewed legacy migration, and structural validation are implemented. Existing owners are preserved; setup does not accept scientific requirements. [Scaffold contract](../features/agentic-context-standard.md). |
| Conversational requirements and decision consolidation | Local and seeded guidance is usable, with RegionalCurve documentation/pilot feedback, focused questioning, scoped readbacks, and consolidation after decisions. No further synthetic trial is required before ordinary use. [Onboarding](../features/invisible-onboarding.md). |
| Version-aware scaffold updater | Read-only planning and reviewed application preserve customization and expose unknown/deferred comparisons. Reviewed reproducibleai, fgstudio, and RegionalCurve updates are applied, verified, and pushed. Installing a package does not upgrade repository instructions. [Updater](../features/scaffold-updater.md). |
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

The two selected adoption records below are current through 2026-12-11; unselected
repositories retain the bounded 2026-12-09 inventory and have not been reassessed.
This is not an instruction to synchronize all repositories. Package version,
scaffold generation, and book presentation are different dimensions.

| Repository | Recorded state | Current scope |
| --- | --- | --- |
| reproducibleai | Presentation 3 adopted; file-level updater and region enrollment applied. Lightweight drift-review consolidation and the small migration correction are verified. | Use existing tools and native agent review in ordinary project work. Bespoke drift-checker development is stopped. |
| RegionalCurve | Reviewed four-file scaffold update applied at `85bbf67`; manual package/book publishing completed at `907d364` and released as `2026.12.11`. Full pkgdown/book builds and package checks passed. | Published package site and nested book are available. Scientific/data gaps remain separate; no regional-curve equations were changed by this maintenance. |
| fgstudio | Reviewed scaffold update and presentation 3 adopted; manual package/book publishing completed at `98b5ace`. All 41 ongoing working changes were preserved outside the publication scope. | Continue active project development. The public book represents the reviewed committed-source build, not the fuller unfinished working tree; assess freshness against the source snapshot actually being reviewed. |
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

- The maintainer accepted the POC-to-maintainable lifecycle assessment:
  retain existing completion review, with no separate mandatory audit stage.
  [ADR-0014](../decisions/adr-0014-retain-existing-completion-review.md) records
  the governing sources, resolved feature-maintenance findings, evidence limits,
  and conditions for reconsideration. General agent-loop instructions remain
  unchanged.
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
| Bespoke drift-checking machinery | Stopped. The unreleased prototype is retired; no active detector, ledger, runtime, or elaborate prompt-framework backlog. Preserve the core alignment goal through lightweight review and ordinary-use feedback. |
| Zotero/source-traceability expansion and organizational ontology alignment | Paused. Resume with a selected source/export or parent-policy snapshot, intended access scope, and responsible review. USACE remains a configurable example. [Checkpoint](../checkpoints/current/context-evidence-paused.md). |
| RegionalCurve feature implementation | Separate project work, not a remaining reproducibleai implementation task. Premature province-curve work is preserved; Bieger unit and drainage-range concerns and draft comparison-plot requirements remain recorded. [Recovery state](../checkpoints/current/onboarding-pilot-recovery.md). |
| Telemetry, route ablation, leakage, and model-sensitivity experiments | Research proposals, not accepted requirements for the current runtime or an AI-service dependency. Reconcile a demonstrated need before proposing implementation; original input is in [the telemetry handoff](../checkpoints/current/telemetry_handoff.md). |
| Automatic platform adapters | Deferred; favor native AGENTS.md convergence. A thin reference for a compatible platform is an exceptional, specifically reviewed integration. |
| Additional book polish, source condensation, and single-file export | Central build provenance is the accepted bounded increment above. Other polish, condensation, and export work remain deferred pending concrete ordinary-use needs; preserve per-source traceability. Do not silently alter source requirements. |
| Reusable publishing defaults | The publication-neutral footer increment is delivered in release `2026.12.11`. Automated Git/Pages setup remains deferred pending a demonstrated need and separate requirements/design. The proven manual procedure remains in the [book workflow](../workflows/build-specification-book.md). |
| Workspace-wide scaffold updates, region enrollment, or default activation | Individual reviewed plans only; neither package installation nor book refresh authorizes them. |
| SBOM GitHub Action repair | Deferred behind higher-value features. The workflow is paused and retains manual-only triggers. Diagnose/verify the failure before explicitly re-enabling automation; package SBOM functions are preserved. |
| New orchestration, automatic semantic migration/fixes, model-judge scoring, multi-turn SDK execution, and tuning grids | Not accepted implementation scope. Core deterministic package functions must remain usable without an AI service. |

Historical detail remains in owning features, decisions, checkpoints, and Git.
Do not interpret an old “next” or paused handoff as current implementation
authority. Routine work continues under accepted requirements; material new
requirements/designs return for expert review.
