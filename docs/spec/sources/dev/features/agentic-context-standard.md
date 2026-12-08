# Agentic-context standard

## User outcome

A repository owner can create or adopt a compact, durable context structure that
Codex can discover automatically and that humans can review in ordinary Git
workflows.

## Supported journeys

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
