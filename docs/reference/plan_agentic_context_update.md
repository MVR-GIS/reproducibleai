# Plan a version-aware scaffold update without changing the repository

Compares verified old seeds, current owners, and an installed target
generation. No AI service, agent runtime, network call, or automatic
merge is used.

## Usage

``` r
plan_agentic_context_update(
  path = ".",
  target = NULL,
  resolutions = list(),
  baselines = list(),
  region_resolutions = list()
)
```

## Arguments

- path:

  Repository root.

- target:

  Installed generation identifier; NULL freezes the current one.

- resolutions:

  Named list by scaffold path. Each entry has action (retain, defer, or
  replace), reason, and content for replace (UTF-8 lines).

- baselines:

  Named list of historical rendered UTF-8 text, checked against recorded
  legacy hashes. Historical content is never guessed or downloaded.

- region_resolutions:

  Optional named lists by enrolled path then framework region ID, each
  using retain/defer/replace, reason, and content for replace.
  Whole-file enrollment uses adopt_regions = TRUE in that path's
  resolution.

## Value

An agentic_context_update_plan with inventory, operations, full
comparisons/diffs, candidate contents, preconditions, problems, and
plan_id.

## Details

Review exact candidates and their meaning before applying. Re-plan with
resolutions rather than editing a frozen plan. Unrelated project files
are outside the write set. Unknown baselines remain explicit review
items.
