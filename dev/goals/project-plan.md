# Project plan

The standing [project purpose and governing requirements](project-purpose.md)
govern this plan. This file records current priorities and progress, not a
replacement statement of package purpose.

## Current objective

**Spec the plane as you fly it:** this is iterative Agile development with
AI-assisted specification authoring and maintenance. Specify and review the next
useful increment, build/prototype, verify and learn, and reconcile the spec and
affected implementation. A complete project specification or fully populated scaffold
is not a prerequisite for starting code. This is a clarification of the existing
approach for readers, not a new prototype procedure or tooling change. See the
[standing description of iterative practice](project-purpose.md#iterative-specification-within-agile-development).

The [documentation-first conversational workflow](../features/invisible-onboarding.md)
governs all increments. The [file-level scaffold updater](../features/scaffold-updater.md)
is implemented, with individually approved updates applied and verified on this
package and fgstudio. The fgstudio scaffold commit is pushed with all unrelated
work preserved. The accepted [Markdown-region extension](../features/markdown-regions.md)
and the separately approved reproducibleai enrollment are applied and verified.
The region increment is complete for ordinary maintainer use and feedback. Keep
the explicit region target while the installed default remains untagged;
additional repository enrollments require their own reviewed plans. The current
release candidate is `2026.12.8`, following local adoption of the [navigation and framework-content
refinement](../features/specification-book.md#next-refinement-navigation-and-framework-content).
The maintainer wholeheartedly approved the complete revised preview and its
adoption diff, with Overview links and the shortened Framework label. The four
presentation assets are adopted; rebuild and maintain the actual managed book
from current owners. Earlier isolated previews remain review evidence. Other
repositories and default activation remain outside this scope.

Release scope includes title-driven pkgdown Articles navigation, removal of the
redundant Documentation first top-level link, and a same-repository Package site
return link in the specification sidebar. Metadata/news and the source archive
are prepared; full package checking passes. Maintain and verify the local paired
sites with pkgdown first and the specification book second. Release preparation does not
publish, tag, commit or push. The maintainer accepted the documentation-only
[SDD alignment/interoperability increment](../features/agentic-context-standard.md#sdd-alignment-and-interoperability):
accurate public positioning and AGENTS.md-first collaborator guidance. Prefer
native discovery as platforms converge; a reviewed thin reference for an already
compatible platform is an exception for a demonstrated integration need.
Automatic adapter generation, settings changes, and cross-repository adoption
remain deferred. The
[reconciled handoff](../checkpoints/current/spec-driven-dev-sdd-handoff.md)
is research provenance, not standing instructions. The active
[drift-tooling requirement](../features/requirements-and-domain-context.md#drift-detection-and-resolution)
is preserved; its bounded design remains a separate review. The two article
changes are implemented and rendered, with 68 local HTML link/anchor targets
verified and no scaffold-validation errors. Keep the managed book current from
these owners. Cross-platform agent behavior remains unassessed; no live trials,
adapters, or package-code changes are included.

The governing sequence remains: establish the target project's documentation
framework first, elicit durable
design requirements through ordinary conversation, populate the owning artifacts,
and present them for human acceptance before implementation. Accepted documents
must govern subsequent work; agent confidence and passing tests cannot replace
review of design intent.

The first RegionalCurve attempt failed this sequence and its unaccepted candidate
was preserved outside the clean package baseline. A subsequent maintainer-led
chat produced the project specification at RegionalCurve commit `7466915`, with
no package code/data changes. The maintainer reports a useful process with
reasonable time; tedium was confined to early context-building questions, which
stopped after a couple of rounds. Artifact review found strong purpose/domain/
compatibility capture, plus stale open-question text. Maintainer-authorized
consolidation now retires those questions, links current owners, and records the
Bieger unit concern without changing code/data. A shared consistency procedure
strengthens this behavior throughout the local and seeded agent workflows.
The [pilot assessment](../features/invisible-onboarding.md#maintainer-led-regionalcurve-documentation-pilot)
owns the evidence, limits, and remaining proposed improvements. The comparison-plot
spec is still draft and source-backed verification remains scoped future work;
consolidation does not authorize feature implementation.

The [two-audience evaluation protocol](../features/agentic-routing-evaluation.md#draft-extension-evaluate-both-audiences-against-one-specification)
now has accepted consolidation behaviors and implemented offline criteria/scoring,
with separate human-comprehension and observed-agent-behavior results. Broader
human studies and a writable runner remain future work. The package-wide documentation
review is recorded in `../governance/documentation-first-review.md`.

Completed offline validation for the accepted
[bounded consolidation recovery review](../features/agentic-routing-evaluation.md#first-bounded-increment-consolidation-recovery-review)
behaviors. `instruction_test_criteria()` and `score_instruction_trials()` provide
versioned criterion observations, case/trial/lane summaries, explicit unassessed
states, and critical-failure reporting without combining lanes. Controlled
regression observations test scoring integrity, not participant effectiveness.
All 318 package expectations pass, including 58 new scorer expectations; the
source build and package check complete with status OK. Actual human and agent
performance remains unassessed. Further evidence will come from ordinary
project use, with human and agent observations kept separate when useful.
The earlier read-only question review bundle remains in the workspace's
`.agents/evaluations/reproducibleai-consolidation-review-1ddc11d36634/` directory.
Required paths and byte-identical JSON round-trip were verified for that bundle;
it has not been frozen or executed. User acceptance of the three behaviors
authorizes this offline test increment, not a live experiment. The
[small-pilot plan](../features/agentic-routing-evaluation.md#small-pilot-comprehension-and-consolidation-behavior)
is deferred by maintainer direction: preparation cost exceeded its current value.
The package and review materials are preserved in workspace
`.agents/evaluations/reproducibleai-consolidation-pilot-v1/` and a byte-verified
sibling `reproducibleai-consolidation-pilot-v1-preserved.zip`. Final materials
review was not completed; no trials ran and all 50 planned criterion rows remain
unassessed. There is no scheduled restart or synthetic-trial prerequisite for
the next features. Revisit only if observed project failures justify the effort
and the maintainer explicitly requests it.

## Current and next increments

The maintainer accepted the completed vignette revision and deferred the
synthetic trial. These increments do not depend on the paused ontology/reference
work, a general drift engine, or a new agent runner. Queueing is not acceptance
of the proposed implementation architecture.

1. **Research rationale vignette revision (complete and accepted).** The
   revision is maintained in `vignettes/rep-research-ai.Rmd`, with regenerated HTML and Markdown article
   copies. The essay now explains SME-centered workflows, specialized requirements,
   review transparency, agent-assisted documentation, and one specification for
   humans and agents. Productivity and reliability remain goals to evaluate,
   rather than promised outcomes. Article rendering and local link checks pass;
   no human/agent effectiveness trial is claimed. The completed request checkpoint
   is retired; Git retains the original request and its review history.
2. **Specification book tooling and initial adoption (implemented; project feedback next).** The accepted
   [owning specification](../features/specification-book.md) reconciles the request with
   existing profiles, source ownership, rendering/link constraints, and pkgdown.
   The maintainer selected inclusion of drafts with clear status labels and
   accepted the detailed first draft. Setup/build/check tooling now supports
   project-owned configuration, managed local output, freshness and integrity,
   bundled local source evidence, and independent books. Sibling relationships
   are unbundled/unassessed reference records; no other checkout or book is a
   build/check dependency. Initial local adoption covers RegionalCurve and
   `fgstudio` as the pressing active native-project evaluation, preserving its
   existing work. The feature owner records the software/adoption evidence.
   `fluvgeo` stays deferred for the separate legacy requirements
   population test. Evaluate real-project use before further presentation or
   condensation work; remote publishing and CI are not automatically enabled.

3. **Version-aware scaffold updater (implemented; initial reviewed adoptions complete).** The
   [owning specification](../features/scaffold-updater.md) governs a per-repository
   plan/review/apply flow, verified seed comparisons, preserved customization,
   and explicit unknown/deferred states. Initial file-level checking passed 439
   expectations; the region owner records the current extension verification. The maintainer-approved self-update applied five documentation
   merges and the schema-2 manifest, preserving local requirements and existing
   working changes. Validation passes with seven intentional local variations;
   a repeat plan preserves all 22 scaffold files. fgstudio's approved update is
   applied, verified, and pushed, with 14 intentional local variations and all
   41 unrelated working changes preserved. Its repeat plan also preserves all
   22 paths. The feature owner records the scoped evidence. Package versions,
   scaffold standards, and repository-owned guidance are distinct. Book adoption
   does not upgrade AGENTS/workflows. The current migration planner covers legacy
   layouts, not a three-way old-seed/local-owner/new-seed update. Inventory and
   reviewed reconciliation across the workspace follow individual reviewed plans;
   preserve customization and expose conflicts rather than overwrite instructions.

4. **Markdown regions (implemented, verified, and self-enrolled).** The
   [owning specification](../features/markdown-regions.md) defines opt-in paired
   boundaries, protected project/untagged text, verified body comparisons,
   versioned provenance, and extensions to the existing updater. The approved
   two-file enrollment adds eight comments around four existing AGENTS.md
   sections, preserving all original wording/order, and records schema-3
   provenance. Strict validation passes with eight intentional local variations.
   Repeat planning preserves all 22 paths; repeat application writes nothing.
   The prior implementation build/check is OK with 544 passing expectations;
   application changes no package code. Keep whole-file Git safeguards and the
   untagged default. Additional enrollment, template-wide/workspace rollout,
   default activation, synthetic trials, and book styling are not included.

5. **Spec-book presentation (approved and adopted locally).** The
   [owning proposal](../features/specification-book.md#proposed-refinement-distinguish-reader-guidance-from-source-content)
   separates Book guidance from reproduced source, exposes framework/region
   provenance without implying authority, and preserves full specification detail.
   Version-2 setup/rendering is opt-in; version-1 layout and existing project
   customization remain protected. The checked package passes all 643 expectations
   without test warnings/skips and R CMD check is OK. The maintainer reports a
   substantial readability improvement; the next
   [accepted refinement](../features/specification-book.md#next-refinement-navigation-and-framework-content)
   adds four navigation destinations and whole-file/region framework framing.
   Status headers do not classify provenance, and project-specific instructions
   remain project documents. Opt-in schema 3 uses native website navigation for
   the HTML product, preserving layouts 1 and 2. All 692 expectations pass without
   test warnings/skips; R CMD check is OK and all eight vignettes build for that
   baseline. The maintainer approved the full revised preview and four-file
   adoption diff. Local presentation 3 includes Overview navigation links and
   the Framework label; retain neutral Source content wording. Maintain and
   verify the actual book from current owners. Source condensation, default
   activation and cross-repository rollout remain outside scope; agent behavior
   remains unassessed. Positive maker feedback does not establish results for
   independent readers.

## Readiness for ordinary project use

The closeout review covers the accepted requirements/onboarding increment and
its subsequent consolidation and evaluation work, not every candidate in the
original handoffs. The usable increment's design-build-verification loop is
complete enough for maintainer-led use; effectiveness observations remain bounded.

| Capability | Implemented / verified | Remaining boundary |
| --- | --- | --- |
| Documentation-first conversational requirements | Local and seeded routes/workflow, acceptance boundary, and actual RegionalCurve documentation outcome. Question count is now explicitly a ceiling; a linked readiness readback ends the increment. | Ordinary project feedback will test comprehension and behavior; no universal adoption or efficiency claim. |
| Consolidation after decisions | Shared consistency procedure, local/seeded development and governance routes, and applied RegionalCurve consolidation. Stale pilot status and completed approvals are reconciled. | Genuine scientific choices and implementation drift remain open; structural tests cannot judge prose semantics. |
| Scaffold/migration tooling | Create-only setup, legacy migration, reviewed file-level generation updates, and opt-in region planning/application pass package checks. | Every repository owns its instructions. Installing a package does not update or enroll it. Per-repository reviewed candidates are required; region defaults remain untagged. |
| Separate human/agent scoring | Versioned ten-criterion offline scorer and negative regressions are implemented; unassessed and critical-failure states remain distinct. | Synthetic trials are deferred. Planned records are not actual performance evidence. |
| Claim/source and domain-module pilot | Opt-in link/checksum/citation diagnostic and scoped manual module/parent conventions are usable. | Zotero integration, automated ontology alignment, and additional evidence expansion remain paused; they are not setup prerequisites. |
| Drift detection/resolution | Accepted authority, manual impact/consolidation procedure, and selected structural/evidence change signals are implemented. | General semantic spec/code reconciliation tooling remains an active unmet goal with draft design; no current checker certifies conformance. Telemetry/ablation experiments are separate deferred proposals. |

The readiness closeout passes all 318 expectations and source build/check
(`R CMD check --no-manual --no-build-vignettes`: status OK). The active R 4.6.0
library was stale and is now refreshed from this source. All 21 installed
template files match source; installed scorer exports and fresh base/R-package
scaffold validity/repeatability were verified. These are deterministic software
checks, not a renewed human/agent trial. RegionalCurve implementation remains
unchanged, including its explicitly recorded unit concern and preserved candidate.

## Paused evidence/reference work

Context-evidence and reference/ontology integration remain in scope but are
paused by maintainer direction. Resume details, completed checks, the selected
Zotero group, and unresolved inputs are in
`dev/checkpoints/current/context-evidence-paused.md`. The earlier work below is
retained as background rather than the current implementation queue.

Pilot requirements readiness, claim-to-source traceability, and modular domain
context using existing artifacts and workflow, as accepted in ADR-0011 and
maintained in `dev/features/requirements-and-domain-context.md`. Local guidance
and the migration-safety claim/test example are in place. The maintainer-selected
regional-curve example now traces a source equation to coefficients and outputs,
and preserves a source/metadata discrepancy for domain review. One independently
initialized reviewer recovered migration safety through normal routes and exposed
a stale-Git-eligibility bug, now covered by a preflight fix and regressions.
The examples now ground the opt-in `check_context_evidence()` diagnostic under
ADR-0012. It reports missing local references, changed optional checksums, and
unresolved citation metadata without claiming semantic agreement. Selected links
now exercise its local, external-unchecked, and disputed outcomes. Further
adoption is now represented by a maintained selected-link CSV, the ordinary-R
review workflow, and a scoped module with an optional pinned parent binding.
External identifier screening was tightened after follow-up review. Broader
automation still requires a concrete recurring need and the relevant source,
access, and governance inputs.

Bibliographic interoperability has now been exercised with the existing
RegionalCurve BibTeX source, standard CSL JSON conversion, and explicit key
mapping to the two regional claims. The next live/reference-manager increment
needs the intended Zotero group/library or a selected export and its access
scope. An ontology alignment increment instead needs a supplied candidate
parent/policy snapshot and the responsible domain review role.

Organization ontologies and their governance are configurable parent references;
USACE is an example, not a package dependency. Claim-level citations are part of
the current pilot; optional Zotero integration, automated ontology alignment,
and broader diagnostics follow evidence from use.

The earlier FGDB collaboration pilot remains the evidence base for the lean
guidance and its limits; it is not authorization for a new execution framework.

The stabilized policy and workflow are maintained in
`dev/governance/human-agent-decision-governance.md` and
`dev/workflows/investigate-decide-implement.md`. Agentic-routing sensitivity
experiments remain paused as recorded in
`dev/checkpoints/current/agentic-routing-evaluation-paused.md`.

ADR-0010 records the completed pilot result. The policy prevented unsupported
choices but over-investigated a visual GIS judgment, delayed human
consultation, and omitted the reasoning-environment/repository-agent handoff.
The revised manual guidance addresses those gaps without changing Standard
0.1, scaffolding, validation, or the R API.

## Human-agent collaboration acceptance criteria

- Routine implementation under accepted, documented requirements proceeds
  without unnecessary human escalation; this does not bypass requirements review.
- Tacit expertise, intent, and visual or professional judgment trigger early,
  focused consultation rather than substitute investigation.
- Reasoning-environment and repository-agent handoffs state the objective,
  established decisions, scope, open questions, permissions, and completion
  criteria without carrying a transcript.
- Investigations stop when the next action is clear or human judgment is the
  remaining input.
- Consequential scientific or architectural choices still stop before
  unauthorized behavior changes.
- Responses lead with conclusions and decision-relevant evidence; full decision
  packets are reserved for genuinely complex choices.
- Adjudicated outcomes are promoted to existing durable artifact categories.
- Further automation is proposed only for a repeated, stable gap not already
  handled by the agent platform or repository instructions.

## Routing baseline verification record (2026-07-25)

- 155 package expectations pass with no failures, warnings, or skips.
- The package now has five connected vignettes, including a numbered
  review-run-interpret workflow.
- `R CMD check --no-manual --no-build-vignettes` completes with status OK.
- The pkgdown site builds with the new article and API reference pages.
- Self-derivation produces 11 pending candidates across goals, decisions,
  features, workflows, and architecture; five unsupported sections are
  retained as explicit exclusions for human inspection.
- Eleven authenticated pilot sessions completed successfully after a canary.
- The baseline has 100% completion, 100% required-evidence recall, 90.9%
  relevant-evidence precision, 39.4% literal answer score, and an 80.0/100
  weighted health score.
- Mean reported input was 53,106 tokens, of which 36,631 were cached; this is a
  baseline observation rather than a pass/fail threshold.
- The no-usage preflight discovers Codex CLI 0.145.0 from its stable user-local
  Windows installation and confirms saved ChatGPT authentication despite a
  stale IDE `PATH`.
- Two zero-usage launch failures exposed a removed CLI option and an unsupported
  JSON Schema keyword; compatibility preflight, schema tests, and canary
  guidance now guard those boundaries.

## Acceptance criteria

- Gold fixtures and raw runs remain outside the evaluated repository.
- Every repetition starts a fresh ephemeral read-only Codex session.
- Repeated model execution requires explicit approval.
- Package installation and deterministic capabilities do not require Codex,
  cloud authentication, administrator rights, or live network access.
- The package never installs, authenticates, elevates, or bypasses
  organizational endpoint and network controls.
- Final responses conform to a versioned JSON Schema.
- Routing and answer scoring is literal, transparent, and independently
  testable.
- JSONL usage and tool metrics are retained when Codex emits them.
- Failed runs remain observable and receive a zero combined score.
- Health reports summarize repeated runs and omit private or sensitive detail.
- Tests exercise the execution boundary through an injected fake runner.
- Public documentation distinguishes deterministic harness behavior from
  stochastic model behavior.

## Standard 0.1 rollout status

- `{reproducibleai}` self-adoption: complete.
- `{ohwm2}` migration: complete and merged.
- `{fluvgeo}` migration: complete and merged.
- `FG-architecture`: available as the design reference.

These repositories form the initial evaluation cohort. Remaining repositories
are a later adoption and external-validation cohort.

## On-resume evaluation phases

1. Review the two low-precision architecture routes and answer-breadth evidence.
2. Define one routing-specificity hypothesis without changing the benchmark.
3. Compare baseline and variant in fixed worktrees with three to five
   repetitions on selected sentinel questions.
4. Validate the selected formulation on held-out questions or repositories.

## Deferred work

- SBOM GitHub Action repair is deferred behind higher-value features by maintainer
  direction. The repository workflow is disabled in GitHub and retains manual-only
  triggers in `.github/workflows/sbom-r.yml`; its implementation and package SBOM
  functions are preserved. Resume with diagnosis and verification of the failing
  workflow, then explicitly re-enable it and review automatic push/PR triggers.
- comparative experiment orchestration across worktrees
- automated sensitivity grids
- prompt or specification tuning
- semantic or model-judge scoring
- multi-turn SDK execution
- monetary cost estimation
- automatic application of recommendations
- automatic semantic migration
- nested `AGENTS.md` generation
- automatic three-way standard upgrades
