# Apply a reviewed version-aware scaffold update

Applies exact planned candidates, preserves unrelated dirty files, and
writes provenance last. Requires a concrete reviewed plan and explicit
approval.

## Usage

``` r
apply_agentic_context_update(plan, approved = FALSE, quiet = FALSE)
```

## Arguments

- plan:

  A plan from plan_agentic_context_update().

- approved:

  Must be TRUE after reviewing the exact candidates.

- quiet:

  Suppress progress messages.

## Value

A list of written paths, update status, and structural validation.

## Details

Rechecks scoped file/index state and plan integrity before writes.
Failures attempt to restore only this operation's still-matching writes.
Concurrent edits are preserved and partial recovery is reported.
Multi-file atomicity, semantic correctness, and expert acceptance are
not certified.
