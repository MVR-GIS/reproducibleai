# Update an existing scaffold while preserving local intent

Installing a newer reproducibleai package does not update the
instructions in an existing repository. That repository owns its
specification and customized rules. Generation updates compare a
verified old seed, the current owner, and the selected installed target;
they preserve uncertainty and local work.

## Inspect and plan

``` r

library(reproducibleai)
plan <- plan_agentic_context_update("path/to/project")
plan
plan$inventory
plan$operations
plan$comparisons[["AGENTS.md"]]
```

The default target is frozen from the installed generation catalog.
Planning does not modify the target or fetch newer templates. It returns
exact source comparisons, proposed contents, diffs, readiness, and
preconditions. A newly introduced absent file can be proposed for
creation. A missing previously seeded file may represent an intentional
deletion and needs review. Old package version strings alone cannot
reconstruct an unknown seed.

New scaffolds record schema-2 generation provenance. Schema-1 manifests
remain readable with their historical MD5 values. Changed legacy owners
with unknown baselines need explicit reconciliation; they are never
replaced by assumption. An explicitly supplied historical baseline must
match the recorded seed hash.

## Resolve meaning and review the exact result

A human can inspect and edit candidate text directly. An external agent
may help, but no model, AI account, service client, or agent runtime is
required. Project authority and expert acceptance remain separate from
template origin.

Re-plan with named decisions when required:

``` r

decisions <- list(
  "AGENTS.md" = list(
    action = "retain",
    reason = "The reviewed local instructions deliberately retain project policy."
  )
)
plan <- plan_agentic_context_update("path/to/project", resolutions = decisions)

# For a reviewed replacement, use action = "replace" and supply content as
# UTF-8 character lines, for example readLines("reviewed-candidate.md").
# Use action = "defer" with a reason when review must remain pending.
```

These examples are decisions to adapt, not approvals for a particular
project. Inspect every unresolved row and the final candidates. Do not
edit a frozen plan: its identifier covers the evidence and contents.
Re-planning produces a new reviewable plan. Save it with
[`saveRDS()`](https://rdrr.io/r/base/readRDS.html) outside the target if
useful.

## Apply and verify

``` r

# After the owner has reviewed and accepted the exact scoped changes:
result <- apply_agentic_context_update(plan, approved = TRUE)
result$files_written
result$status
result$validation
```

Application requires a committed Git baseline. Existing files selected
for replacement and the manifest must be tracked and clean; unrelated
dirty work can remain. Changed scoped bytes, index state, branch, or
candidate contents require a fresh plan. Candidates validate in staging
before owner writes; provenance is installed last. A repeated
application to the same accepted state proposes no further changes.
Deferrals remain visible as partial alignment.

Failures attempt to restore only the operation’s still-matching writes.
Later edits are retained and partial recovery is reported with Git
preimage evidence. Inspect the reported diff/state; there is no
multi-file transaction or lock against other editors. The functions
never stash, reset, commit, push, delete retired owners, or update
sibling repositories automatically.

Review affected routes and requirements, consolidate resolved questions,
and refresh derived documentation where needed. A structural pass does
not prove instruction effectiveness, accepted scientific meaning, or
code conformance. Book presentation refinements remain separate work.
Existing plain-text owners and project-specific artifacts remain
authoritative and independently usable.

## Opt-in boundaries within a mixed file

Named Markdown comment pairs can identify framework-derived bodies while
keeping project-specific and untagged content protected. Prefer separate
files where practical. Every region remains project-owned; a framework
label never grants overwrite authority. The installed default remains
untagged.

Initial enrollment requires an exact full-file candidate and an explicit
installed region-capable generation supplied with the review proposal:

``` r

enrollment <- list("AGENTS.md" = list(
  action = "replace", adopt_regions = TRUE,
  reason = "The owner reviewed boundaries and preservation of local requirements.",
  content = readLines("reviewed-AGENTS.md", encoding = "UTF-8")
))
plan <- plan_agentic_context_update(path, target = region_target,
                                    resolutions = enrollment)
# Inspect plan$comparisons and plan$manifest_candidate before approval.
```

Enrollment records schema-3 provenance; older tools reject that format
rather than silently treating the enrolled file as replaceable.
Schema-1/2 repositories remain supported. Keep passing the explicit
region target until an appropriate region-capable default is
deliberately adopted; selecting an unmarked generation for an enrolled
file requires structural review.

After enrollment, body-specific reconciliation uses the same plan/apply
APIs:

``` r

bodies <- list("AGENTS.md" = list("base.agent.rules" = list(
  action = "retain", reason = "Reviewed local requirements remain applicable."
)))
plan <- plan_agentic_context_update(path, target = region_target,
                                    region_resolutions = bodies)
plan$regions[["AGENTS.md"]]   # Bodies, baseline assessments, protected hashes.
plan$comparisons[["AGENTS.md"]] # Complete file candidate and diff.
```

The first increment proposes replacements only for existing framework
bodies. Adding/removing/moving boundaries requires explicit structural
reconciliation. Unresolved meaning and malformed markers block dependent
writes. Existing write targets must be clean in Git even when edits are
outside the changed body. Protected spans and complete file hashes are
rechecked; no agent or AI service is needed. Structural checks cannot
establish that new shared guidance agrees with untouched local
requirements: review the full file and affected routes.
