# Build and maintain a project specification book

The specification book presents the project’s detailed engineering
record for SMEs, reviewers, maintainers, and future readers. Goals,
requirements, architecture, decisions, contracts, procedures, and
evidence remain the authoritative sources. The book connects and exposes
them without silently condensing, deduplicating, accepting, or
implementing them.

Use it throughout small Agile increments, not as a document to finish
before coding. Review enough intent to govern the next change or
experiment, build and learn, then reconcile the specification and
affected work. Draft future features can remain open. The detailed book
supports that loop rather than measuring progress by document volume.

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
For reviewed instruction updates, use the separate [scaffold update
workflow](https://mvr-gis.github.io/reproducibleai/articles/scaffold-updates.md).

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

New books in all three presentations use the footer “Working
specification; source documents govern; consult each artifact status”.
This wording applies to local previews, published sites, and archives
without implying that every included requirement is accepted. Existing
books retain their project-owned footer. To adopt the new text, review a
targeted edit to `page-footer` in `spec-book/_quarto.yml`, then rebuild
and check the book. Rerunning setup or installing a newer package does
not replace that configuration.

## Read freshness honestly

[`check_spec_book()`](https://mvr-gis.github.io/reproducibleai/reference/check_spec_book.md)
returns **fresh**, **stale**, or **unassessed** and a findings table. It
checks added/removed source files, input and referenced-file hashes,
presentation changes, renderer version, and missing/modified output.
Missing or incompatible metadata is unassessed. A fresh book is not a
scientific validity, acceptance, semantic completeness, or
implementation-conformance certificate.

Each source page retains its checksum and working-tree state. Its
**Build provenance** link opens the shared section on the Artifact
finder page, where the build’s Git revision and rendering context are
recorded. Existing JSON build inputs and the managed manifest retain the
machine-readable provenance. A change only to the build commit does not
need to change every source page.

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

## Opt-in presentation 2

Presentation 2 groups book-added explanations in labeled Book guidance
boxes. The source remains expanded and unchanged. Provenance labels
distinguish current baseline comparisons from recorded dispositions and
requirements acceptance. Recognized enrolled region boundaries can
become labels; unclassified or unsupported provenance remains explicit,
with the full source retained.

``` r

# New setup only, in a project that does not already have a configured book:
reproducibleai::use_spec_book("path/to/project", presentation = 2L)
```

The new-book default remains presentation 1. Repeating setup without an
explicit version preserves an existing configured version, including
version 2. Requesting a different version for an existing book requires
reviewing/adopting an exact configuration/filter/style diff; setup does
not overwrite customized assets. Keep local introductions, reading
parts, roles, exclusions, and external-reference records. Installing a
package does not adopt the new presentation for a project.

Source provenance is assessed read-only against the scaffold manifest
and its recorded hashes. No updater, model, network lookup, or sibling
repository is required. A local variation is an expected state. A
matching hash, declared role, current generation, or technically fresh
book does not accept requirements or establish scientific correctness.
Unknown framing does not hide source content.

## Opt-in presentation 3

Presentation 3 adds Start here, Specification, Reference and Find
navigation, using Quarto’s native website sidebar for the HTML product.
Engineering groups separate declared Project documents, Framework, Mixed
documents and Other documents where present. Edit
`navigation.path_groups` in `book.json` to curate those reading
purposes. New/unlisted paths remain Other documents; status headers,
filenames and seed membership do not infer reading roles. Each topic’s
orientation link is labeled Overview; the page retains its descriptive
title and document lists.

``` r

# New setup only:
reproducibleai::use_spec_book("path/to/project", presentation = 3L)
```

Whole-source framework boxes require recorded framework origin. Modified
seeded files are visibly identified as containing local changes. Valid
enrolled regions take precedence; project and untagged spans remain
outside framework boxes. A retained local file’s comparison with a
framework baseline does not establish its origin. Technical details
remain in Book guidance, and source stays expanded.

An existing book needs its own reviewed adoption diff, including project
type `website`, site configuration, schema-3 navigation declarations,
filter and stylesheet. Versions 1 and 2 retain their layouts; new setup
still defaults to 1. No source enrollment, publication, PDF/EPUB support
or source acceptance is implied.

## Link back to the package site

For a package-centric project, add this optional entry to presentation-3
`spec-book/book.json`:

``` json
"package_site": {"path": "docs/index.html", "label": "Package site"}
```

Build pkgdown first, then rebuild the specification book. A visible
sidebar link returns to that homepage using a relative URL that works
locally and when hosted. The target must be an existing same-repository
HTML file outside the book output; it is validated, not copied into the
book. Its hash participates in freshness, so rebuild the book after the
package homepage changes. Existing text sidebar headers are retained;
reconcile other header structures before pairing. Omit this declaration
for a book without a paired package site.
