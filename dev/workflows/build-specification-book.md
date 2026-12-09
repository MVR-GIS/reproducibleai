# Build and maintain a project specification book

## Outcome and authority

Use the accepted [book requirements](../features/specification-book.md) to expose
the specification for expert review. The accepted first draft retains detail;
condensation and deduplication are separate source-maintenance work. No source
requirements, scientific data, or implementation choices are changed by rendering.

The [presentation refinement](../features/specification-book.md#proposed-refinement-distinguish-reader-guidance-from-source-content)
has accepted requirements/design and opt-in version-2 support. Existing books
retain their configured layout. Setup without an explicit version preserves
existing presentation; new books default to 1. Use `presentation = 2L` only for
explicit new setup. A version change in a configured book requires its reviewed
configuration/filter/style diff; rerunning setup does not apply it. Reproducibleai's
complete revised preview received maintainer approval and presentation 3 is
adopted locally. The accepted
[navigation/framework-content refinement](../features/specification-book.md#next-refinement-navigation-and-framework-content)
adds opt-in presentation 3, with native website navigation for the HTML output
and conspicuous whole-file/region framework framing. Use `presentation = 3L`
only for explicit new setup. Existing books require a reviewed JSON/configuration/
filter/style adoption diff, including the website-mode change; setup preserves
their configured version. Review a complete isolated preview before actual adoption.
Do not treat a status/date/scope header,
an instruction-like paragraph, or absence from a seed manifest as origin evidence.
Keep declared reading purpose, observed provenance and acceptance status separate.
In schema 3, curate `navigation.path_groups` explicitly; new/unlisted documents
remain Other documents. A locally customized framework file stays mixed, and
comparison with a framework baseline alone does not establish framework origin.
The visible group label is Framework. Each engineering topic's introductory link
is Overview, with its descriptive page title and destination retained. Source
content remains a neutral boundary label because not all source is project-derived.

## Adopt and customize

1. Inspect the exact target, instructions, Git state, and existing documentation.
   Use an existing valid scaffold; do not infer that installing a new R package
   updates that repository's old instructions.
2. Run `use_spec_book(path)`. Unknown pre-existing presentation directories need
   explicit reconciliation. Configured files are preserved; setup adds missing
   assets and the R source-build exclusion. It does not edit pkgdown navigation.
3. Review `spec-book/book.json` and the front matter. Keep reading order and role
   labels project-specific and declarative. Do not execute an R configuration.
   Unknown status remains unknown. Git-ignored files and explicit exclusions
   are accounted for rather than silently published as specification.
4. Add a Specification item pointing to `spec/index.html` in the existing pkgdown
   navbar using a targeted reviewed edit. Preserve other navigation/configuration.
5. For a paired package site, explicitly configure schema-3 `package_site` with
   its same-repository HTML path and optional label, such as `docs/index.html` and
   Package site. Build pkgdown first. The generated relative return link is
   validated against that target, whose hash participates in book freshness.
   Omit the declaration for independent books. Preserve custom text sidebar
   headers; reconcile other header forms explicitly before pairing.

For this package, Articles uses pkgdown's native vignette-title menu, with
`navbar` declarations on the existing article groups. The redundant Documentation
first top-level item is removed; keep the Specification book link. Do not restore
handwritten copies of vignette titles that can drift independently.

## Build, check, and rebuild

```r
pkgdown::build_site(path)             # when updating the main package site
reproducibleai::build_spec_book(path) # then the owned docs/spec subtree
reproducibleai::check_spec_book(path, strict = TRUE)
```

An independent book rebuild does not need to rebuild the entire pkgdown site.
For GitHub Pages publishing from `main:/docs`, keep an empty, tracked
`docs/.nojekyll` file at the publishing-source root. Pkgdown and Quarto already
produce the static site; Pages must serve it without applying Jekyll/Liquid to
the exact Markdown source snapshots. Preserve literal template expressions in
those snapshots. After site rebuilds, confirm the marker is still present and
included in the publishing commit. A marker inside `docs/spec` alone is insufficient.

Quarto and optional rendering packages must be installed through normal local
procedures; the tooling never installs them. Rendering occurs in staging with
owner-code execution disabled and local-link/source checks before promotion.
Pre-existing output without the tool's ownership manifest is not replaceable.
Source directories, site roots, traversal, and escaping paths are rejected.

Use fresh/stale/unassessed findings to identify changed, added, removed, or
missing inputs and altered output. Preserve the cause of a failed render; a
failure must not replace the preceding successful book. Reconcile source
meaning through the normal expert-review loop, then rebuild. Freshness alone
does not close scientific or implementation drift.

## References and publication boundaries

Local code/assets referenced by the included sources are bundled as exact
snapshots with locators retained in provenance. Sibling-project relationships remain unbundled/unassessed reference records and
never require another checkout, book, or build order. Optional `external_references`
records can identify the original locator and what
is not assessed; supply a hosted URL only when verified against that repository.
Do not copy outside the target or invent a URL for an uncommitted-only document.

The local book can be served with the existing package site when its owner
chooses to publish. Building is not remote publication. CI, external hosting,
workspace-wide rollout, and version-aware instruction upgrades require their
own scope and review; no synthetic trial is a prerequisite for useful adoption.
