# Scaffold durable agentic context

Creates a versioned repository context structure centered on `AGENTS.md`
and durable artifacts under `dev/`. Existing files are never
overwritten.

## Usage

``` r
use_agentic_context(
  path = ".",
  profiles = c("base", "r-package"),
  quiet = FALSE
)
```

## Arguments

- path:

  Existing repository root.

- profiles:

  Character vector of profiles. `base` is always included.

- quiet:

  Suppress progress messages.

## Value

An object of class `agentic_context_result`.

## Details

This installs a documentation foundation, not a completed or accepted
specification. Next help the project experts populate goals,
requirements, domain meanings, constraints, and acceptance criteria
through the seeded conversational workflow. Present the written spec for
expert review before feature implementation. Code and tests then follow
that accepted spec. Scope this review to the next useful increment, not
all future requirements or every scaffold artifact. This is iterative
Agile practice: requirements evolve through working increments,
prototyping, feedback, and verification. Re-running setup does not
upgrade differing repository-owned instructions; use
plan_agentic_context_update() for an existing scaffold generation and
plan_agentic_context_migration() for a legacy layout.
