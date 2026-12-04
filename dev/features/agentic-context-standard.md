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

### Existing repository

1. Call `plan_agentic_context_migration()` without changing the repository.
2. Review every create, preserve, move, remove, and manual-review operation.
3. Resolve manual-review items.
4. Apply the reviewed plan with explicit approval.
5. Review the durable migration report and Git diff.

### Continuous validation

Call `validate_agentic_context(strict = TRUE)` in tests or CI. Structural errors
fail validation; repository-owned edits relative to seed hashes remain warnings.

## Behavioral invariants

- Scaffolding never overwrites differing files.
- Profile detection never applies its recommendation.
- Planning never writes.
- Application never removes an untracked or modified source.
- Replacement structure validates before legacy removal starts.
- Destructive source hashes are rechecked immediately before mutation.
- Every applied removal is recorded.
- Package templates stop being authoritative after they are seeded.
- No model or Codex session is invoked by standard 0.1.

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

These are selected software-safety claims, not scientific assertions. The tests
do not establish filesystem transactionality or protection from concurrent edits
during an in-progress migration. No test here certifies semantic completeness of
context. Changed-source cases were previously absent despite the old test title
mentioning them; both cases now have explicit regression coverage.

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
