# Agentic-context standard

## User outcome

A repository owner can create or adopt a compact, durable context structure that
Codex can discover automatically and that humans can review in ordinary Git
workflows.

## Supported journeys

Each journey supports small Agile increments: review intent for the next useful
change, build and verify, then reconcile findings. Prototypes inform that evolution. Setup
provides the foundation; it does not require a complete up-front project design
or all scaffold artifacts to be populated before code. Reuse accepted context.

### New repository

1. Detect or choose profiles.
2. Call `use_agentic_context()`.
3. Review the created `AGENTS.md`, routed artifacts, and manifest.
4. Run `validate_agentic_context()`.

After setup, populate and review the governing project goals and requirements;
structural validation does not establish requirements readiness or human
acceptance. The base scaffold routes requirements elicitation, onboarding
pilots, and missing intent to `dev/workflows/conversational-onboarding.md`.
Conversation produces reviewable documentation before feature implementation;
evidence-ledger or reference-manager setup is not a prerequisite. See
[invisible onboarding](invisible-onboarding.md).

### Existing repository

1. Call `plan_agentic_context_migration()` without changing the repository.
2. Review every create, preserve, move, remove, and manual-review operation.
3. Resolve manual-review items.
4. Apply the reviewed plan with explicit approval.
5. Review the durable migration report and Git diff.
6. Reconcile migrated requirements with expert intent and obtain acceptance of
   the governing spec before feature implementation. Filesystem migration
   approval does not establish design/scientific acceptance.

### Continuous validation

Call `validate_agentic_context(strict = TRUE)` in tests or CI. Structural errors
fail validation; repository-owned edits relative to seed hashes remain warnings.

## Behavioral invariants

- Scaffolding never overwrites differing files.
- Profile detection never applies its recommendation.
- Planning never writes.
- Application rejects destructive sources found untracked or modified during
  planning or application preflight.
- Replacement structure validates before legacy removal starts.
- Destructive source hashes are rechecked at application preflight, before
  scaffold writes; this is not a lock against concurrent edits later in the run.
- Successfully completed applications record all removals in the migration
  report. A partial failure can leave removals without a completed report.
- Package templates stop being authoritative after they are seeded.
- No model or Codex session is invoked by standard 0.1.

## Repository generations and future upgrades

The R package version, scaffold standard, and repository-owned instructions are
distinct. Installing a newer package does not update an existing repository's
AGENTS/workflows. Standard 0.1 repositories may contain different generations
of seeded guidance and deliberate local customization.

The migration planner handles legacy layouts. The separate
[scaffold updater](scaffold-updater.md) compares verified old seed/current
owner/new seed through `plan_agentic_context_update()` and applies reviewed
candidates through `apply_agentic_context_update()`. It preserves local intent,
exposes uncertain comparisons, and records generation and per-file dispositions.
The maintainer accepted implementation; each real application still needs a
concrete reviewed plan. Follow [the update workflow](../workflows/update-agentic-context.md).
Specification-book adoption works with a valid older scaffold and must not
pretend to upgrade its instructions. Prioritize reproducibleai-native projects
for current book evaluation; legacy requirements population is a different test.

## Migration safety: claims and verification

These local pilot links make the authority and verification of selected claims
explicit without creating a second requirements registry. Shared evidence terms
are defined in [context evidence](../schemas/context-evidence.md).

| Claim | Governing source | Implementation evidence | Acceptance evidence |
| --- | --- | --- | --- |
| Planning must not write to the target repository. | [ADR-0006, Decision](../decisions/adr-0006-agentic-context-standard.md#decision) | `plan_agentic_context_migration()` in [agentic-context.R](../../R/agentic-context.R) | `migration planning is read-only and classifies legacy artifacts` in [test-agentic-context.R](../../tests/testthat/test-agentic-context.R) compares before/after file inventories. It is not a byte-by-byte audit of every file. |
| An untracked destructive source must block application and remain present. | [Migration plan](../schemas/project-schemas.md#migration-plan), which prohibits unresolved `manual_review` operations | `add_legacy_operation()` and `apply_agentic_context_migration()` in [agentic-context.R](../../R/agentic-context.R) | `migration refuses untracked destructive sources` in [test-agentic-context.R](../../tests/testthat/test-agentic-context.R) |
| A tracked source with uncommitted modifications at planning must block application and preserve its new content. | [ADR-0006, Decision](../decisions/adr-0006-agentic-context-standard.md#decision) | `git_inventory()`, `add_legacy_operation()`, and application preflight in [agentic-context.R](../../R/agentic-context.R) | `migration refuses tracked sources modified before planning` in [test-agentic-context.R](../../tests/testthat/test-agentic-context.R) checks refusal, preserved content, and absence of scaffold writes. |
| A source changed after planning must be rejected at application preflight, preserving the changed content. | [Migration ordering](../schemas/project-schemas.md#migration-ordering), step 1 | Source-hash comparison in `apply_agentic_context_migration()` in [agentic-context.R](../../R/agentic-context.R) | `migration rejects source changes after planning before writing` in [test-agentic-context.R](../../tests/testthat/test-agentic-context.R) checks refusal, preserved content, and absence of scaffold/manifest writes. |
| A destructive source must remain tracked and free of uncommitted changes at application preflight, even when its bytes match the reviewed plan. | [ADR-0006, Decision](../decisions/adr-0006-agentic-context-standard.md#decision) | Refreshed `git_inventory()` plus source checks in `apply_agentic_context_migration()` in [agentic-context.R](../../R/agentic-context.R) | `migration rechecks source tracking at application preflight` covers remove and move operations; `migration rejects index-only source changes after planning` covers an unchanged working-file hash with a changed Git index in [test-agentic-context.R](../../tests/testthat/test-agentic-context.R). |

These are selected software-safety claims, not scientific assertions. The tests
do not establish filesystem transactionality or protection from concurrent edits
during an in-progress migration. No test here certifies semantic completeness of
context. Changed-source cases were previously absent despite the old test title
mentioning them; both cases now have explicit regression coverage.
An independent recovery review additionally exposed stale planning-time Git
eligibility. A temporary-fixture reproducer confirmed deletion after
`git rm --cached` for both move and remove operations; refreshed application
preflight and the named regressions now reject that state before scaffold writes.

Read-only planning also preserves Git's index cache. A lightweight drift review
found that ordinary `git status` could refresh it after a timestamp-only change,
while the filename-inventory regression still passed. Git inventory now disables
optional locks/cache writes; a dedicated timestamp-only regression checks source
and index bytes and includes an ordinary-status positive control. The focused
suite passes 76 expectations; the full source-package check passes with zero
errors, warnings, or notes, including 715 expectations, all eight vignettes, and
opt-in local Quarto checks with no skips. Only the two reviewed migration
code/test evidence records received updated hashes and review locators.
The historical tracking defect remains resolved, and consistent
documentation/help edits require no further reconciliation. This small correction
does not introduce a drift-checking subsystem.

## SDD alignment and interoperability

**Status: priorities 1–2 accepted and implemented as documentation, 2026-12-09.**
The maintainer approved accurate positioning and native-first interoperability
guidance, with automatic adapter generation deferred. No API, template,
generation, manifest, or default changes are authorized. The
[reconciled research](../checkpoints/current/spec-driven-dev-sdd-handoff.md)
records provenance and dispositions; this section owns the accepted requirements.
The [project purpose](../goals/project-purpose.md)
continues to govern. Market research with limited repository access is input to
requirements development, not an implementation specification.

### Priority 1: explain the relationship to SDD accurately

**Outcome:** an expert or colleague can understand why this package exists,
where it overlaps with SDD tools, and which capabilities actually exist.

Changes to `vignettes/rep-research-ai.Rmd` and
`vignettes/agentic-context.Rmd` must:

- Introduce SDD as a useful family resemblance: expert-reviewed intent precedes
  design/code, with durable project context. Do not claim identical architectures,
  universal consensus, exclusive scientific capability, or proven productivity.
- Explain this package's emphasis on expert authorship, scientific meanings,
  source authority, and maintained requirements governing subsequent work.
  Keep examples organization-neutral; geospatial science is an example.
- Distinguish deterministic, AI-service-independent core tooling from optional
  live agent evaluation and optional book rendering with external prerequisites.
- Describe declared-link/checksum checks, instruction-behavior observations,
  book freshness, and semantic conformance as different evidence. Route the
  lightweight drift-review requirements and limits to their existing owner.

**Acceptance:** a reader can identify who accepts requirements, what happens
when they change, what works without an AI service, and what current checks
cannot establish. Links lead directly to current guides/owners rather than the
research checkpoint. Existing purpose and scientific review obligations remain
intact; speculative market claims are absent or explicitly qualified and sourced.

### Priority 2: document native instruction discovery before generating adapters

**Outcome:** collaborators can reuse this repository's governing specification
from a named tool/client without creating a competing specification.

Extend the existing `vignettes/agentic-context.Rmd` with a concise interoperability
section; keep the research crosswalk out of the normal startup route. Cover
Kiro, Claude Code, and GitHub Copilot using dated primary documentation. For each,
state the discovery mechanism, version/client/settings caveats, how the user can
inspect loaded instructions, and the distinction between loading and following
them. Do not imply that all products in an IDE use the same mechanism.

The accepted strategy is convergence on `AGENTS.md`, not a growing catalog of
platform adapters. Prefer native support and wait for unsupported platforms to
converge rather than maintaining a parallel requirements format. A thin adapter
for an already compatible platform, such as a Kiro steering reference, is an
exception only when a concrete integration needs it. It must reference existing
owners, preserve local instructions, and receive review of the actual diff.
No adapter or settings change is applied by this increment.
In Claude Code a supported import is different
from a sentence asking the model to open a file; a new `CLAUDE.md` can also change
native discovery. Copilot client support must be checked separately. No generic
one-line pointer guarantees automatic loading, nested-rule preservation, or
compliance. Cite the current [Claude documentation](https://code.claude.com/docs/en/memory),
[Copilot support documentation](https://docs.github.com/en/copilot/concepts/prompting-and-context/custom-instructions),
and [Kiro steering documentation](https://kiro.dev/docs/steering/).

**Acceptance:** the instructions distinguish supported native discovery,
conditional fallback, and untested environments. They preserve the chain
entry point -> `AGENTS.md` -> governing purpose/feature -> expert review before
implementation. No source requirements are copied into tool-specific files.
They include a short check on an existing project: inspect loaded files, ask
the agent to locate the owning requirement and review gate, and request a draft
amendment without implementation. Record any observation with its exact tool,
version, settings, and scope; an unavailable tool is unassessed. This is an
optional real-project check, not a new synthetic trial or a package prerequisite.

Human assessment of clarity and actual observed agent actions stay separate.
Neither documentary review nor an offline test proves cross-platform compliance.
No live trial, account setup, or cross-repository rollout is authorized here.

### Conditional follow-up: automate only a demonstrated entry-point gap

Do not yet add an adapter argument to `use_agentic_context()` or create pointer
files by default. Revisit only when a named collaborator/client needs a repeatable
fallback that cannot be met by native discovery and the documented procedure.

Any future exception must preserve the AGENTS.md-first strategy, not establish
an expectation of adapters for every platform. This is not simply two extra
template files: current profiles/generations and
`agentic_update_relative()` support `AGENTS.md` and `dev/` paths, excluding root
`CLAUDE.md` and `.github/copilot-instructions.md`. A later accepted design must
choose an explicitly opt-in API, exact supported targets, ownership/inventory
and update behavior, and narrowly scoped safe-path handling. It must preserve
custom files, refuse collisions before any write, preserve unchanged reruns,
and never widen path acceptance generally or introduce symlinks, AI calls, or
silent enrollment of existing repositories. Test absent/identical/custom files,
invalid/escaping/linked paths, and preservation of unrelated files. Do not
silently bypass the updater by leaving generated artifacts unmanaged.

### Scope and completion boundaries

These two accepted priorities are a small documentation increment, not new package
capabilities. They do not displace the active
[drift requirement](requirements-and-domain-context.md#drift-detection-and-resolution),
resume paused citation/ontology expansion, or reopen the completed
[specification-book adoption](specification-book.md). Single-file export,
additional presentation work, task/skill architectures, and a new runtime remain
outside this increment. The accepted
[lightweight drift-review direction](requirements-and-domain-context.md#drift-detection-and-resolution)
uses existing agents/human reviewers and supporting tools. Review must expose
evidence and uncertainty; bespoke drift-checker development is stopped.

Edit the named public owners, check local links and vignette
rendering, and refresh affected derived sites using the existing workflows.
Keep documented support and observed behavior distinct. No functional package code changes
or new dependencies are expected. Refresh the local derived sites after
consolidating accepted status; building does not authorize publication.

The two article sources now contain the SDD relationship, current capability
boundaries, AGENTS.md-first strategy, dated client guidance, and optional
real-project check. Both render through pkgdown; the initial SDD increment's 68
local HTML link/anchor targets resolved, and scaffold validation reported no errors. Source/link
and rendering checks do not establish human comprehension or agent adherence.
No live platform trials were run; cross-platform behavioral effectiveness remains
unassessed. The managed book's build manifest/freshness check records derived
output state separately. No adapter files, settings, or package APIs were changed.
The subsequent Agile wording clarification explains the existing approach;
scaffold instructions and generation defaults remain unchanged.

## Related authority

- Architecture: `dev/architecture/design.md`
- Decision: `dev/decisions/adr-0006-agentic-context-standard.md`
- Manual governance extension:
  `dev/governance/human-agent-decision-governance.md`
- Stabilizing decision:
  `dev/decisions/adr-0010-lean-human-agent-collaboration.md`
- Consequential-change workflow:
  `dev/workflows/investigate-decide-implement.md`
- Schemas: `dev/schemas/project-schemas.md`
- User article: `vignettes/agentic-context.Rmd`
