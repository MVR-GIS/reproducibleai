# Add an optional specification book to an existing scaffold

Creates project-owned presentation files without replacing existing
configured files. Requires a structurally valid agentic-context
scaffold. No requirements are accepted and no document content is
rewritten by setup.

## Usage

``` r
use_spec_book(path = ".", quiet = FALSE, presentation = 1L)
```

## Arguments

- path:

  Repository root.

- quiet:

  Suppress progress messages.

- presentation:

  Presentation version (1, 2 or 3) for new setup. When omitted, preserve
  an existing configured version; new books default to version 1. An
  explicit different version requires reviewed adoption, never
  overwrite.

## Value

A list of created and preserved paths and a pkgdown navigation hint.
