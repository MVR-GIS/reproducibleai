# Build an owned specification-book output

Stages project-owned presentation and source snapshots, renders with
Quarto code execution disabled, checks local links, then promotes only
managed output. Does not publish to a remote service or build the main
pkgdown site.

## Usage

``` r
build_spec_book(path = ".", output = "docs/spec", quarto = NULL, quiet = FALSE)
```

## Arguments

- path:

  Repository root.

- output:

  Repository-relative output directory, normally `docs/spec`.

- quarto:

  Optional path to the Quarto executable. Otherwise use
  `REPRODUCIBLEAI_QUARTO` or PATH.

- quiet:

  Suppress progress messages.

## Value

A list containing output/index paths, coverage, and technical checks.

## Details

Build pkgdown first, then this book. Existing output must carry this
tool's ownership manifest. Source, site-root, traversing, and escaping
paths are refused. Staging/render failures leave previous output
untouched. Source roles and status remain declared project judgments,
not inferred acceptance. Raw HTML in included owner Markdown is
displayed as code; local code/assets referenced outside the book are
bundled as snapshots. Each repository's book is standalone.
Outside-repository references are recorded without reading sibling
checkouts or requiring their books. Presentation schema 2 adds Book
guidance and read-only source-provenance framing. Schema 1 retains its
prior layout. Rendering an unavailable or malformed provenance record
reports unassessed context, not acceptance. Schema 3 adds grouped native
navigation and whole-file framework framing. Declared navigation groups
do not establish source origin or acceptance. An optional schema-3
`package_site` declaration adds a same-repository package-homepage
backlink. Build that site first; its hash participates in book
freshness. Without this declaration, no package site is required.
