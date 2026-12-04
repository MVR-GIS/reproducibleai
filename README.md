
<!-- README.md is generated from README.Rmd. Please edit that file -->

# reproducibleai

<!-- badges: start -->

[![Codecov test
coverage](https://codecov.io/gh/MVR-GIS/reproducibleai/graph/badge.svg)](https://app.codecov.io/gh/MVR-GIS/reproducibleai)
[![Lifecycle:
experimental](https://img.shields.io/badge/lifecycle-experimental-orange.svg)](https://www.tidyverse.org/lifecycle)
[![License:
CC0](https://img.shields.io/badge/license-CC0-blue.svg)](http://choosealicense.com/licenses/cc0-1.0/)
<!-- badges: end -->

`{reproducibleai}` helps a repository-aware agent turn ordinary
conversations about your work into maintained project knowledge.
Describe the task in your own words; the guidance helps the agent
recover what is known, ask useful questions, and leave context that the
next session can use.

The package creates, migrates, and validates durable repository context
for reproducible AI-assisted development. Instead of copying chat
instructions and preserving transcripts as working context, it creates a
concise root `AGENTS.md` that routes work into maintained artifacts
under `dev/`.

The standard separates standing instructions from goals, architecture,
decisions, governance, workflows, schemas, feature specifications, and
concise checkpoints. Git preserves superseded history. The package can
also measure how effectively Codex follows those routes across repeated
isolated runs.

## Installation

``` r
# install.packages("pak")
pak::pak("MVR-GIS/reproducibleai")
```

The core package is local-first. Scaffolding, migration planning and
application, structural validation, competency-question authoring,
offline scoring, summaries, and report rendering do not require a Codex
installation, cloud SaaS account, or administrator rights.

Live agentic-routing evaluation is an optional connected capability. It
requires:

- a separately installed Codex CLI;
- an authenticated Codex CLI session;
- outbound connectivity to the Codex service; and
- permission under the computer’s application, endpoint, identity, and
  network policies.

On Windows, OpenAI’s standalone installer installs into the user profile
and does not require npm:

``` powershell
powershell -ExecutionPolicy ByPass -c "irm https://chatgpt.com/codex/install.ps1 | iex"
```

Restart the R IDE after installation, then run:

``` r
check_agentic_routing_prerequisites(path = ".")
```

The diagnostic also discovers the standard user-local Windows
installation when an IDE has a stale `PATH`. It does not install
software, authenticate, contact a model, or consume model usage. On
managed or disconnected equipment, live execution may remain prohibited
even when package installation succeeds. `{reproducibleai}` reports that
limitation and retains its offline functionality; it never attempts to
bypass organizational controls.

## Scaffold a new R package

``` r
library(reproducibleai)

use_agentic_context(
  path = ".",
  profiles = c("base", "r-package")
)

validate_agentic_context(".")
```

Scaffolding is deterministic and idempotent. Existing repository-owned
content is never overwritten.

## Start with the work you need to do

After the one-time repository setup, open the project in a
repository-aware agent and describe the task in your own words, for
example:

> I need to compare two surveys and flag the changes that matter.

The seeded guidance asks the agent to read what the project already
knows, ask one or two useful questions where necessary, and maintain the
project context while doing the work. You do not need to choose document
categories, learn requirements jargon, or fill out an intake form.
Consequential assumptions and decisions should remain visible so you can
correct them.

This is conversational guidance, not a background chat service. It
requires repository access and does not guarantee that every agent will
comply. Existing repositories can adopt the conversational workflow and
`AGENTS.md` route through reviewed edits; rerunning setup does not
overwrite owned files.

## Migrate an existing repository

``` r
plan <- plan_agentic_context_migration(".")

# Review the structured operations before changing the repository.
plan$operations

result <- apply_agentic_context_migration(
  plan,
  approved = TRUE
)
```

Planning is read-only: legacy content remains in place. Application
creates and validates replacements before removing superseded files.
Destructive operations are refused when a source is untracked, has
uncommitted changes, or requires manual review. Git eligibility and
source hashes are checked again at application preflight. This is not a
lock against later concurrent edits. A successful application writes the
migration report; a partial failure may leave changes without a
completed report or rollback.

## Offline evidence-link checks

`check_context_evidence()` checks caller-selected claim/source records
separately from scaffold validation. It reports missing local files,
changed recorded MD5 checksums, missing citation metadata, and pending
or disputed human review. External sources remain explicitly unchecked;
the function makes no network calls.

``` r
evidence <- data.frame(
  claim_id = "migration-source-safety",
  claim_path = "dev/features/agentic-context-standard.md",
  source_kind = "local",
  source = "R/agentic-context.R",
  locator = "apply_agentic_context_migration()",
  revision = "reviewed working copy",
  review_status = "reviewed"
)
result <- check_context_evidence(evidence, path = ".")
result$records
result$findings
```

Without a recorded checksum this example checks presence, not byte
changes. Callers can supply a previously reviewed `source_hash` for
comparison; do not silently replace that baseline before checking. A
matching checksum or a declared review status does not establish that a
source supports a claim.

## Profiles

Standard 0.1 includes:

- `base`, which applies to every repository
- `r-package`, which adds routes and workflow guidance for R package
  development

`detect_agentic_context_profiles()` reports evidence for candidate
profiles but does not silently select or apply them.

## Scope

The agentic-routing evaluation API defines private competency questions,
runs fresh read-only `codex exec` sessions, scores evidence routing and
expected answer content, and writes aggregate health reports.

The user workflow is presented as three connected articles:

1.  [Review and freeze the
    benchmark](https://mvr-gis.github.io/reproducibleai/articles/review-agentic-routing-benchmarks.html)
2.  [Run the
    evaluation](https://mvr-gis.github.io/reproducibleai/articles/agentic-routing-evaluation.html)
3.  [Interpret routing
    health](https://mvr-gis.github.io/reproducibleai/articles/interpret-agentic-routing-health.html)

``` r
check_agentic_routing_prerequisites(path = ".")

benchmark <- derive_agentic_routing_questions(".")
print(benchmark) # every generated question begins as pending

review_dir <- file.path(tempdir(), "reproducibleai-routing-review")
write_agentic_routing_review(benchmark, review_dir)

# Edit questions.csv, inspect exclusions.csv, and then:
benchmark <- apply_agentic_routing_review(benchmark, review_dir)
benchmark_path <- file.path(tempdir(), "reproducibleai-benchmark.json")
write_agentic_routing_benchmark(benchmark, benchmark_path)
benchmark <- read_agentic_routing_benchmark(benchmark_path)

evaluation <- run_agentic_routing_evaluation(
  path = ".",
  questions = benchmark,
  repetitions = 5,
  approved = TRUE
)

health <- summarize_agentic_routing(evaluation)
write_agentic_routing_report(
  health,
  "dev/governance/agentic-routing-health.md"
)
```

Keep private fixtures and raw runs outside the evaluated repository.
Freeze reviewed generated benchmarks outside the repository with
`write_agentic_routing_benchmark()` so specification variants use the
same criterion. Model responses remain stochastic; health reports
summarize repeated observations rather than claiming deterministic model
behavior. Live evaluation is intended as an explicitly initiated local
development diagnostic, not as an automatic package-build or CI step. A
committed aggregate report can communicate the observed health of
repository context to maintainers and end-users.

## Bug reports

Please open an issue at
<https://github.com/MVR-GIS/reproducibleai/issues>.
