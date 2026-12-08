# Build and maintain a project specification book

The specification book presents the project’s detailed engineering
record for SMEs, reviewers, maintainers, and future readers. Goals,
requirements, architecture, decisions, contracts, procedures, and
evidence remain the authoritative sources. The book connects and exposes
them without silently condensing, deduplicating, accepting, or
implementing them.

## Add it to an existing scaffold

``` r

library(reproducibleai)
use_spec_book("path/to/project")
```

Setup requires a structurally valid scaffold and preserves existing
configured presentation files. It creates optional `spec-book/` assets
and appends the R source-build exclusion. An unfamiliar pre-existing
presentation directory requires review rather than an overwrite. The
project owns its introductions, reading parts, path overrides, role
labels, and exclusions in `book.json`. Configuration is declarative; the
builder does not source a project R script.

This does not upgrade the repository’s AGENTS/workflows or accept its
requirements. Package versions and scaffold generations are distinct.
Legacy-layout migration exists separately; a general version-aware
instruction updater is future work.

## Build and rebuild

``` r

build_spec_book("path/to/project")
check_spec_book("path/to/project", strict = TRUE)
```

Rendering requires Quarto and the optional R packages openssl, xml2, and
yaml. Pass `quarto = "path/to/quarto"` or set `REPRODUCIBLEAI_QUARTO`
when needed. The package reports missing prerequisites and never
installs them for you.

The default output is `docs/spec/`. Rendering and checks occur in
staging with included code execution disabled. Only successfully checked
output is promoted. A managed output carries an ownership/provenance
manifest; an arbitrary existing directory cannot be replaced. Source
paths, site roots, traversal, and escaping links are refused. Keep the
previous successful output when a render fails.

## Keep pkgdown and the book together

Add a Specification navbar item pointing to `spec/index.html` through a
reviewed edit to the existing `_pkgdown.yml`; setup does not rewrite
that file. When both sites need rebuilding, use their normal facilities
in this order:

``` r

pkgdown::build_site("path/to/project")
build_spec_book("path/to/project")
```

An independent book rebuild does not require rebuilding every package
article. These operations create local files. Remote publication and CI
scheduling are separate choices using the project’s existing deployment
process.

## Read freshness honestly

[`check_spec_book()`](https://mvr-gis.github.io/reproducibleai/reference/check_spec_book.md)
returns **fresh**, **stale**, or **unassessed** and a findings table. It
checks added/removed source files, input and referenced-file hashes,
presentation changes, renderer version, and missing/modified output.
Missing or incompatible metadata is unassessed. A fresh book is not a
scientific validity, acceptance, semantic completeness, or
implementation-conformance certificate.

Git-ignored material and explicit exclusions are accounted for. Unknown
source status stays unknown; the owner text and reviewed role labels
remain visible. Raw HTML in owner Markdown is displayed as source rather
than executed.

## Preserve reference context

Each repository’s specification book is a standalone product, including
when archived. Cross-repository relationships never require sibling
checkouts, shared configuration, another book, or a coordinated
publication order.

Local code and assets referenced outside the rendered chapters are
bundled as exact source snapshots, with locators retained in provenance.
External links are not fetched or validated. Sibling-project references
are recorded without traversing their paths or requiring another
checkout/book. Optional `external_references` entries in the project’s
book configuration identify the original locator, what is unassessed,
and optionally a verified hosted URL. The book shows these as external
reference records; it does not import files outside the repository or
invent hosted destinations for uncommitted work.

Use real project feedback to refine accessibility and source
maintenance. Changes to scientific meaning still belong in the owning
specification and normal expert-review loop.
