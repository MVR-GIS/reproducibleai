# Add an optional specification book to an existing scaffold

Creates project-owned presentation files without replacing existing
configured files. Requires a structurally valid agentic-context
scaffold. No requirements are accepted and no document content is
rewritten by setup.

## Usage

``` r
use_spec_book(path = ".", quiet = FALSE)
```

## Arguments

- path:

  Repository root.

- quiet:

  Suppress progress messages.

## Value

A list of created and preserved paths and a pkgdown navigation hint.
