# Human-readable narrative specification book

Status: the maintainer accepted the expanded first draft and authorized completing
opt-in build/maintenance tooling and adopting it in existing scaffolded projects.
The detailed reading approach is the accepted baseline for real-project use.
Preserve source status, drafts, and unresolved work without implying completion.
The maintainer approved the complete revised presentation and its exact adoption
diff for this repository. Adopt presentation 3 with the accepted navigation
polish below; adoption in other repositories still requires their own review.

## Purpose and users

The audience is domain experts, SME colleagues, technical reviewers, and
maintainers willing to examine specification-level detail. The product supports
expressing intent and obtaining substantive feedback from the earliest project
stage, including when most requirements are still draft or incomplete. It should
make the project's purpose, reasoning, requirements, and remaining work accessible
without diluting or hiding their detail. The book is a presentation of the specification that governs development,
not a second specification. It serves the [governing purpose](../goals/project-purpose.md)
and complements the [research rationale](../../vignettes/rep-research-ai.Rmd).

The reader should be able to follow why requirements exist, how design and
decisions relate to them, which work is accepted/draft/implemented/unverified,
and where to inspect the authoritative source and verification evidence.

## Grounding in the existing package

- Authority already lives in `AGENTS.md` and purpose-specific `dev/` owners.
  `dev/` alone is not the entire governing artifact set. Agent routes and
  scientific requirements must remain usable without Quarto or the book.
- `use_agentic_context()` supports `base` and `r-package`, refuses differing
  owned files, and records seeded hashes. Optional presentation must preserve
  those ownership and migration protections; Standard 0.1 need not change.
- `validate_agentic_context()` checks selected structure and seed changes. It
  does not determine whether the book fully or faithfully explains the spec.
- The package already uses `_pkgdown.yml`, R Markdown vignettes, and tracked
  HTML/Markdown site outputs. It has an SBOM workflow, but no pkgdown publishing
  workflow to extend. Site integration therefore needs an explicit build procedure.
- Some narrative and cross-links already exist. The gap is a sustained reading
  path across the artifacts, not a total absence of explanations.

## Requirements

1. **One authority.** Assemble current owner content at render time. Never
   maintain edited duplicate requirements in the book. Each included artifact
   identifies its repository path and source revision. Changes in intent return
   to the owner for expert review before governing implementation.
2. **A readable argument.** Provide short maintained introductions and bridges
   connecting purpose -> requirements -> design/decisions -> working procedures
   -> verification and remaining gaps. Navigation and source appendices supplement
   that story. Organize the book around the engineering purpose of the artifact
   families, not an arbitrary selection of files. Explain requirements (intent
   and obligations), architecture (structure and boundaries), ADRs (rationale
   and alternatives), schemas/contracts (exact meanings and invariants), governance
   (authority and review), workflows (repeatable action), and verification
   (evidence against the spec). Bridges explain relationships; new obligations
   belong in owners.
3. **Visible status.** Include draft and accepted requirements together with
   clear status labels, as selected by the maintainer. Acceptance, implementation,
   and verification remain distinct. Preserve mixed-status sections and known
   drift. Unknown status is visibly unclassified, never inferred as accepted.
4. **Detailed access throughout development.** Render every file in `dev/` plus
   `AGENTS.md`, including non-Markdown contracts, evidence tables, and development
   code as non-executed reference material. Provide a structured reading route,
   linked source chapters with section contents, a topic/artifact finder, and
   review questions grounded in the artifact families. Place historical designs,
   proposals, checkpoints, and templates in labeled reference sections so they
   remain accessible without becoming standing authority. New or unsupported
   artifact types must be accounted for explicitly, never silently omitted.
   Inventory coverage does not prove semantic completeness.
5. **Usable references.** Local cross-artifact links, heading fragments, images,
   and links to code/tests must resolve to the relevant book location or an
   explicitly identified repository-source destination. Preserve external source
   references; offline builds do not claim to resolve or validate them.
6. **Non-destructive local builds.** Reading/scaffolding and ordinary package
   use require no book runtime. Rendering is opt-in, with prerequisites reported
   before writes. Do not install tools, retrieve sources, or execute code found
   inside included documentation automatically. Keep authoritative files unchanged.
7. **Safe site ownership.** pkgdown owns the main site, articles, and reference
   pages. A book may own only its designated subtree, proposed as `docs/spec/`.
   Avoid root/index collisions and unrelated cleanup. Failed rendering leaves
   the previous successful book intact and reports failure, not freshness.
8. **Inspectable freshness.** Record source content hashes, source Git revision,
   relevant dirty state, book configuration/bridge inputs, coverage decisions,
   and rendering-tool versions. Changed or missing inputs make the previous book
   stale/unassessed. A clean render establishes presentation facts, not scientific
   validity, reviewed acceptance, or spec/code conformance.
9. **Organization-neutral reuse.** Keep USACE/RegionalCurve content out of generic
   machinery. Optional reusable setup/build/check helpers preserve repository-owned
   presentation and require no organization-specific configuration.
10. **Standalone products.** Each repository's book must build, check, function,
   and remain usable when archived without sibling repositories or their books.
   Cross-repo relationships preserve source identity and review context; they
   create no content imports, shared configuration, or coordinated build or
   publication requirement. An unavailable external source remains unassessed.

## Accepted presentation and build design

Use a standard Quarto HTML book, with presentation configuration and short
bridge pages in a separate optional `spec-book/` directory. Exclude that directory
from R package source builds. Keep `AGENTS.md` and `dev/` free of mandatory Quarto
frontmatter, book ordering, or rendering-only edits.

Build from temporary, disposable staging containing a snapshot of selected
owners and the presentation layer. Generated staging copies are derivatives,
never maintained sources of truth. Use Quarto's chapter/part navigation and
include facilities before considering custom rendering machinery. The required
book index belongs in the presentation layer, not in `dev/`.
[Quarto book structure](https://quarto.org/docs/books/book-structure.html) documents
the chapter configuration and required index.

**Link handling is an explicit feasibility gate.** Quarto includes resolve
relative references from the containing document, not the original included
file. Blindly including existing Markdown can therefore break this repository's
links. Preserve source-relative path context in staging where possible; transform
presentation links/anchors only where necessary, with a source-to-output map.
Do not rewrite owner links to satisfy a renderer. The exact mechanism is to be
verified by local rendering, not presumed solved by the include shortcode.
[Quarto includes](https://quarto.org/docs/authoring/includes.html) documents this
behavior and metadata effects.

The initial four-document render was a feasibility slice, not an artifact type,
product concept, or lasting content limit. Maintainer feedback accepted the front
matter but rejected the narrow access to the specification. The revised draft
therefore renders the full development artifact set using the following framework:

| Reading part | Engineering purpose and review question | Artifact families |
| --- | --- | --- |
| Intent and requirements | Why undertake the work, for whom, and what must be preserved? | Goals, plan, feature specifications, domain requirements |
| Architecture and contracts | How are responsibilities divided, and what precise meanings/invariants bind them? | Architecture, schemas, manifest |
| Decisions and rationale | Why this choice, which alternatives, and with what consequences/status? | All ADRs, including proposed and superseded records |
| Governance and governed work | Who can decide what, and how does reviewed intent govern action? | AGENTS, lifecycle, collaboration policy, workflows |
| Verification and review evidence | What supports the claims, what was checked, and what remains uncertain? | Claim/source records, pilot evidence, review and migration records |
| Historical and working references | Which experiments, unfinished threads, templates, and tools explain the record? | Historical architecture, checkpoints, templates, developer scripts |

Early-stage review is a primary use case: readers can challenge purpose, assumptions,
scientific meanings, contracts, alternatives, and acceptance examples before code
exists. Clear navigation should support that detailed review, not turn the book
into a general-audience introduction or hide draft work behind raw downloads.

Early review recurs throughout Agile development; it is not a requirement to
finish the whole book or every specification before coding. The book exposes
the evolving record of small reviewed increments, prototypes, working
results, and subsequent amendments. Detail supports decisions and verification;
document volume is not a measure of progress.

The maintainer authorized coverage expansion for the second local draft. Site
integration remains subsequent work: build pkgdown first, render the book into
staging, validate it, then replace only
the owned `docs/spec/` subtree and add navigation. `pkgdown::build_site()` has its
own documented component pipeline; no assumption that every call deletes all
other outputs is needed. A later pkgdown-only build can still leave a book stale.
[pkgdown site building](https://pkgdown.r-lib.org/reference/build_site.html)
describes the existing pipeline.

The reusable increment below is now authorized and implemented through the
three setup/build/check entry points. Preserve repository customization and
Standard 0.1; optional book presentation is not a new mandatory profile. CI
publishing and release synchronization remain separate acceptance steps.

## Acceptance evidence for the first local increment

| Case | Required evidence |
| --- | --- |
| Read the preview as an expert | Maintainer can follow the connected story and find each governing source; clarity feedback remains separate from renderer checks. |
| Present differing source and implementation states | Draft, accepted, proposed, superseded, historical, implemented, and unverified material remains distinguishable. Do not infer acceptance or implementation from inclusion. |
| Follow relative links, fragments, and source/code links | Local link/anchor checks pass or identify an explicit source destination; unsupported mappings block a claim of success. |
| Compare owner files before/after | Bytes are unchanged; no mandatory book metadata is injected. |
| Change an owner or bridge after rendering | The saved build inputs identify the output as stale; matching hashes do not imply semantic correctness. |
| Inventory the development folder | Every dev file and AGENTS has a rendered destination or explicit unsupported-type finding; raw snapshots alone do not count as rendered access. |
| A prerequisite or render fails | A clear error leaves authoritative files and any existing successful output intact. |
| Package/site coexistence | A subsequent approved integration proves independent output ownership and build order; this is not claimed by the initial temporary preview. |

## Review decisions and next action

The maintainer requested this expanded local draft after reviewing the limited
render. Preserve the good front matter, deepen the engineering reading structure,
and expose the detailed source content. A local artifact finder should work without
requiring a server or external service. It can search titles, paths, roles, and
headings without claiming semantic understanding or universal usability.

The maintainer accepted that reading experience as the first draft. Evaluate it
on useful ongoing projects before further redesign. Condensation, deduplication,
and reducing inefficient source documentation are separate ongoing work, not a
prerequisite or an incidental rewrite by this feature. Technical coverage,
freshness, and links remain separate evidence. Quarto 1.11.9 is the
locally verified runtime, not an established supported minimum.

## Accepted next increment: reusable local tooling

**Independent products:** each repository and its book must build, rebuild,
and check freshness from that repository and installed tools alone. Sibling
relationships are external reference records, not imports or runtime/build
dependencies. Never require another checkout, another book, shared configuration,
or a coordinated publication order. Outside-repository locators are retained as
unbundled/unassessed references even when their targets are unavailable. Optional
declared HTTP(S) destinations do not become prerequisites and are not fetched.

The maintainer's instruction to complete tooling authorizes this bounded
implementation under the accepted non-destructive requirements:

- `use_spec_book(path = ".")` installs optional presentation assets and a
  declarative JSON configuration in `spec-book/`, and adds its source-build
  exclusion. Require an existing valid scaffold. Preflight unfamiliar book
  directories; preserve existing configured files, including customization.
  Setup does not accept the target project's scientific requirements.
- `build_spec_book(path = ".", output = "docs/spec", quarto = NULL)` builds
  through temporary staging with code execution disabled. Configuration supplies
  project-neutral reading parts, path overrides, and explicit role labels; do
  not execute a project R configuration. Include local referenced code/assets as
  source snapshots so archived books do not depend on a Git hosting service.
  Capture source inventory, input/reference hashes, and tool versions. Verify
  rendered local references before promotion. Replace only an owned output
  subtree inside the specified repository, with rollback if promotion fails.
  Refuse arbitrary pre-existing directories, source directories, traversal, and
  paths escaping through links. A failed render preserves prior successful output.
- `check_spec_book(path = ".", output = "docs/spec")` separately reports
  fresh, stale, or unassessed state. Detect changed/missing/added source inputs,
  changed presentation configuration/references, and missing/modified output.
  Missing or incompatible metadata must not be a clean result. Freshness does
  not certify semantic correctness, scientific acceptance, or implementation.
- Package ordinary scaffolding must work without Quarto or rendering libraries.
  Optional rendering/check dependencies are checked explicitly. Never install
  dependencies, retrieve sources, or run included owner code automatically.
- Existing pkgdown configuration remains repository-owned. Add navigation through
  reviewed edits during adoption and document the standard order: pkgdown first,
  then the specification book. Neither operation publishes by itself. CI and
  external hosting remain later explicit integrations.
- Adopt first on this package and a selected existing scaffolded project, keeping
  source specifications and scientific implementation unchanged except for the
  owners recording adoption. Review the real results before broader rollout.

## Expanded local draft

The first expanded render has 77 HTML pages and 8,605 checked local references.
Every current file under `dev/`, plus `AGENTS.md`, has a rendered chapter: Markdown
sources, the CSV evidence table, manifest data, and developer R code. Code is
displayed without execution. Part introductions explain the engineering purpose
of the artifact families; the review guide connects intent, contracts, decisions,
and evidence. An offline artifact finder filters titles, paths, roles, parts, and
source headings. Role labels provide reviewed reading context, not automatic
acceptance judgments. Original source status and content remain visible.

The maintainer accepted this detailed reading experience as the first draft.
Earlier local previews remain preserved outside the repository. The tooling now
builds managed local output with pkgdown navigation configured through reviewed
edits. Nothing is published remotely by building. Browser-tool local-file
restrictions remain; technical checks do not claim new visual inspection.

## Implementation and ongoing use

Presentation 3 is adopted in reproducibleai, RegionalCurve, and fgstudio.
The selected two-project rollout is complete through 2026-12-11, including
reviewed scaffold updates and manual publication. Both downstream repositories
track locally built `docs/`, with the book nested under `docs/spec/`, and serve
the static output through GitHub Pages from `main:/docs`. Building and remote
publication remain distinct actions.

| Project | Completed adoption and verification |
| --- | --- |
| RegionalCurve | Four-file scaffold update at `85bbf67`; publication at `907d364` and release `2026.12.11`. Full pkgdown and book builds succeeded after the optional rendering dependency was installed. The book checked 45 HTML pages and 3,734 local references and was fresh at publication. Package checking reported zero errors, warnings, or notes. [Package site](https://fluvialgeomorph.github.io/RegionalCurve/) and [book](https://fluvialgeomorph.github.io/RegionalCurve/spec/). |
| fgstudio | Publication at `98b5ace`, following reviewed scaffold and presentation adoption. The complete public build checked 22 pkgdown articles and 829 local links across 24 site pages; the book checked 111 HTML pages and 19,814 local references and was fresh against its isolated build sources. [Package site](https://fluvialgeomorph.github.io/fgstudio/) and [book](https://fluvialgeomorph.github.io/fgstudio/spec/). No package release was included. |

fgstudio's 41 unrelated ongoing changes were preserved outside publication.
Its public build used committed application sources plus the approved publishing
changes in an isolated checkout. The fuller working-tree preview was retained
locally. A freshness result against that unfinished working tree can differ
from the published snapshot; inspect which source state is being reviewed.
Excluding original files from a publishing commit alone would not protect their
content if a generated book bundled those working sources.

Legacy provenance stays unclassified where its old manifest cannot establish
source origin; reading groups do not invent that evidence. Each project and
book remains independent of sibling checkouts and builds. Earlier preview
counts and local-only publishing boundaries are historical, superseded by the
completed adoption above.

After reviewing both refreshed project books, the maintainer reported that the
format is extremely helpful for drilling into each project's existing
specification. This is positive maker-use feedback for presentation 3, distinct
from human-comprehension results for other readers or observed agent behavior.

The public API and ownership/path/freshness contracts are implemented in
[spec-book.R](../../R/spec-book.R), with source snapshots, native Pandoc reading,
reference records, and HTML checks in [render helpers](../../R/spec-book-render.R).
Versioned generic assets are under `inst/spec-book/1/`, `2/`, and `3/`; project configuration is
declarative JSON, and existing files are preserved on repeated setup. The
[regressions](../../tests/testthat/test-spec-book.R) cover safe setup and output,
freshness/inventory changes, preserved output on failure, artifact-name
collisions, absent sibling sources, and non-execution of owner text.

Follow [the maintained workflow](../workflows/build-specification-book.md).
Continue ordinary use in the active reproducibleai-native `fgstudio` project.
`fluvgeo` remains deliberately later: its legacy requirements-population exercise
differs from native-project adoption. Protect existing working changes and review
each additional repository's adoption scope. Condensation/deduplication remains
separate source maintenance. Instruction upgrades follow the
[scaffold updater](scaffold-updater.md); presentation adoption retains its own
reviewed configuration boundary.

The last full `2026.12.8` package check passed with 715 expectations, all eight
vignettes, and opt-in local Quarto checks, with no skips, errors, warnings, or
notes. The checks include absent sibling sources and inert owner HTML/shortcodes.
This is recorded software/presentation evidence, not a new run at each status
consolidation or a human-comprehension or agent-effectiveness trial. The
maintainer's accepted previews and positive maker-use feedback remain bounded
human evidence. Further refinement follows ordinary project use.

## Proposed refinement: distinguish reader guidance from source content

Status: **implemented and verified; superseded locally by approved presentation-3 adoption**.
The complete isolated previews and reviewed adoption diff established the local
adoption boundary. Other repositories still require their own reviewed adoption.

### Intended outcome and boundaries

An expert should immediately distinguish what the book says about reading the
specification from what the specification actually requires. Within the source,
show framework relationships where the evidence supports them. Keep the full
engineering detail, existing reading parts, and early-stage drafts accessible.

Three different questions must remain separate:

| Question | Presentation meaning | Authority |
| --- | --- | --- |
| Is this book-added guidance or owner source? | Presentation framing versus reproduced specification. Locally customized book introductions are still book guidance. | Owners remain AGENTS/dev; book guidance cannot create or override requirements. |
| What framework relationship is recorded? | A recorded seed baseline, a declared framework/project region, or unclassified provenance. | All source remains project-owned; neither origin nor a matching hash grants overwrite permission. |
| What is accepted, implemented, or verified? | The source's own status and evidence, including mixed states and unresolved drift. | Do not infer acceptance from origin, a configuration role label, successful rendering, or enrollment. |

This increment improves framing, not the source specification. It does not
summarize, deduplicate, rewrite, reorder, selectively hide, or accept source
requirements. It does not redesign the engineering navigation, introduce a new
search engine, classify authorship with a model, or enroll another repository.

### Accepted requirements

| ID | Required behavior |
| --- | --- |
| SBP-01 | Put book-added explanations, reading instructions, introductions, role commentary, and provenance explanations in consistently labeled **Book guidance** info boxes. Retain the useful existing prose. Navigation controls and document titles remain ordinary navigation. |
| SBP-02 | Give reproduced source the main reading area. Keep all source headings, paragraphs, lists, tables, code examples, source callouts, and status wording in order. Keep source content expanded by default; suppress no content based on provenance or acceptance. Exact source downloads remain byte-identical. |
| SBP-03 | Present framework relationships using current source bytes plus validated recorded evidence. Show declared maintenance kind, current baseline comparison, and recorded disposition as separate facts. A stale `adopted` record must not hide a later local edit. |
| SBP-04 | For supported enrolled regions, label framework-derived and explicitly project-specific spans without changing their authority. Untagged spans are protected source with unclassified provenance; absence from a seed manifest does not prove project authorship. |
| SBP-05 | Preserve a clear unknown state. Missing/legacy/unavailable provenance, unsupported metadata, malformed pairs, and uncertain placement never trigger guessed labels or repair. Expose the limitation in Book guidance and retain the full unsegmented source when framing is unavailable. |
| SBP-06 | Keep source paths and exact-source links easy to find. Fold long hashes, generation IDs, and technical comparison details inside the guidance box, with keyboard access and readable text/print fallback. Essential limitations stay visible when details are collapsed. |
| SBP-07 | Use explicit text labels and semantic containers, not color alone. Preserve heading/fragment links, source-relative references, footnotes, copyable code, and offline/archive use. Generated region labels must not become requirements headings or clutter the source table of contents. |
| SBP-08 | Preserve source execution restrictions, safe path/output ownership, staged validation, failure recovery, and standalone books. No model, AI service, network lookup, sibling checkout, or updater application is required to build or read the book. |
| SBP-09 | Make presentation adoption explicit and preserve repository customization. Existing version-1 books retain their layout when rebuilt with newer tooling until a concrete presentation change is reviewed. Setup remains create-only; no scaffold or region enrollment is implied. |
| SBP-10 | Track technical correctness separately from human comprehension and observed agent behavior. A fresh render or DOM assertion cannot establish that readers correctly understand the source or that agents follow it. |

### Accepted chapter layout

Use the existing Quarto callout facility before adding custom styling. One
expanded Book guidance box groups the existing orientation, declared reading
role, source link, and provenance summary. Its technical details may collapse.
Below it, render the source in the normal page flow, with restrained boundary
labels only where supported. Avoid nested decorative cards around every paragraph.

```text
Chapter title

[ Book guidance                                      ]
[ Existing orientation and declared reading role      ]
[ Source: AGENTS.md ÃƒÆ’Ã¢â‚¬Å¡Ãƒâ€šÃ‚Â· exact snapshot link              ]
[ Provenance summary and any unassessed limitation     ]
[ > Source details: revision, hashes, recorded evidence]

Source content
  [Untagged source ÃƒÆ’Ã¢â‚¬Å¡Ãƒâ€šÃ‚Â· provenance unclassified]
  Existing governing purpose and requirements ...

  [Framework-derived source ÃƒÆ’Ã¢â‚¬Å¡Ãƒâ€šÃ‚Â· differs from baseline]
  Existing rules, including their local customization ...
```

The example describes framing, not new source wording. "Source content" and
region labels are presentation boundary labels, not additional source headings.
The current `Role / authority` line becomes **Declared reading role** inside
Book guidance; a configured description is not independent acceptance evidence.

On landing, review, and part pages that contain only presentation prose, label
the whole explanatory section as Book guidance once. Keep chapter lists and
ordinary navigation usable without making every link a separate callout.
Preserve the accepted introductions and engineering tables; rewriting them is
not necessary to establish the distinction.

Keep the source's own callouts and warnings within the source container. A
source-authored note is not relabeled Book guidance just because it resembles
one visually. Use a dedicated generated class/attribute so styling and tests
can distinguish these containers without matching arbitrary words in the source.

### Provenance display rules

Reuse the [updater's evidence rules](scaffold-updater.md) and
[region contract](markdown-regions.md). Do not run the updater to render a book
or create a parallel provenance registry. Use the typed manifest reader, shared
boundary parser, and hash/comparison primitives as read-only facilities.

| Evidence available at build time | Proposed visible description |
| --- | --- |
| Recorded seeded file, current text matches its recorded upstream baseline | Framework seed record; text matches baseline. This does not establish source acceptance. |
| Recorded seeded file, current text differs from that baseline | Framework-linked source; text differs from baseline. Keep the recorded disposition separate; do not call all later edits reviewed. |
| A locally retained collision is recorded as `local_with_framework_baseline` | Source compared with a framework baseline; origin unclassified. Do not relabel the local procedure framework-authored. |
| Valid registered `kind="framework"` region | Declared framework-derived source, plus current body comparison and recorded disposition. Local edits do not remove its identity or make it disposable. |
| Valid registered `kind="project"` region | Declared project-specific source; no invented upstream baseline. |
| Untagged span or artifact not recorded as seeded | Source provenance unclassified. Preserve its text and authority exactly. |
| Missing/unsupported metadata, unavailable comparison evidence, malformed or mismatched registration | Provenance or region framing unassessed, with the reason. Render full source without speculative segmentation. |

Canonical comparisons follow their recorded algorithm and rendering context;
LF/CRLF differences alone must not become semantic drift claims. Unknown old
seed text remains unknown. A current local variation is an expected valid state,
not a red warning that pressures the owner to discard it.

Recognized, registered boundary comments may become view-only structural labels
instead of eight repetitive code boxes in an enrolled AGENTS chapter. Keep the
comments in its exact snapshot. Literal examples in code, unregistered markers,
and other raw HTML retain the current inert treatment. Never strip marker-like
text by global search or execute owner HTML to produce the framing.

A provenance problem may coexist with a technically fresh book. Record its
assessment and reason in derived build evidence and show it to the reader;
do not equate freshness with provenance validity. Ordinary unsafe paths, broken
required local references, render failure, or inability to preserve source
content still follow the existing hard failure/preserve-prior-output contract.

### Implementation and adoption design

Presentation 1 retains the original reading-role line, introduction, provenance
note, and source container. Presentation 2 changes both the
[renderer](../../R/spec-book-render.R) and its versioned project-owned filter:
CSS alone cannot distinguish legitimate registered boundary comments from
literal examples after that context has been lost. Version-1 assets remain
unchanged; version-2 assets are under `inst/spec-book/2/`.

1. **Version the opt-in presentation.** Add book configuration schema 2 and
   matching installed presentation assets. Continue reading/rendering schema 1
   with its existing layout. Older tools already refuse an unsupported book
   schema; do not add ignored fields to schema 1 and claim the new layout applied.
   Retain existing parts, path overrides, roles, exclusions, and external-reference
   configuration. No new parallel content store or public build API is needed.
2. **Keep setup non-destructive.** `use_spec_book(path, presentation = 1L)`
   supports explicit `2L` for new setup. The default for new books remains 1;
   omitting the argument on an existing book preserves that configured version,
   including version 2. An explicit incompatible request returns a review/adoption
   error before writes, not a silent upgrade or pretend success. No bulk asset
   updater is included.
3. **Stage the new framing.** For schema 2, assemble Book guidance from existing
   presentation prose and compute source comparisons read-only. Pass validated
   annotations to the presentation filter before raw-HTML inactivation. Reuse
   the shared region parser; do not invent another interpretation of markers.
   Preserve whole-document parsing, including references/footnotes that cross
   regions, rather than independently parsing body fragments and losing context.
   If safe annotation is unavailable, use unsegmented source and an explicit
   unassessed finding. Exact snapshots remain untouched.
4. **Record reproducible derived evidence.** Include presentation schema,
   classification/assessment reasons, and relevant metadata/assets in existing
   build evidence and freshness inputs. These are derivative records, not source
   authority. Archived HTML and its bundled resources must retain the labels
   without requiring an R installation, repository history, or sibling sources.
5. **Review existing-book adoption.** Changes to project-owned configuration,
   front matter, filters, or styles require an exact diff preserving local
   customization. Initial adoption can use a reviewed manual patch. In particular,
   never replace a locally modified filter with an upstream copy just to obtain
   the new layout. Source/scaffold manifests and region enrollment stay untouched.

The setup argument and schema-2 presentation are implemented. Exact typed
records are documented in [project schemas](../schemas/project-schemas.md#specification-book-presentation-2).
A small stylesheet distinguishes source boundaries; no new JavaScript framework,
service integration, or requirement to edit AGENTS/dev for appearance is introduced.

### Acceptance evidence and delivery sequence

| Lane | Evidence to collect |
| --- | --- |
| Deterministic software | Generated explanatory prose is inside labeled guidance containers; source remains complete/in order; snapshots unchanged; own source callouts distinguished; literal/malformed markers remain inert; every provenance case above is truthful; current edits override stale disposition assumptions; registered marker labels preserve fragments, cross-region references, footnotes, tables, and code. Test legacy/absent metadata, unavailable catalogs, LF/CRLF, schema-1 preservation, explicit schema-2 setup/adoption, input freshness, and failure/output ownership. Reuse normal fixtures and the opt-in local Quarto check. |
| Human comprehension | Review the complete real reproducibleai book, focusing on enrolled AGENTS.md, an unchanged seed/template, and an unrecorded requirements owner. The maintainer can distinguish book guidance, governing source, and provenance without mistaking any label for acceptance or overwrite permission. Record feedback separately; no new synthetic participant trial is required. |
| Agent behavior | If actually assessed, an agent still recovers the owning specification and does not treat guidance, provenance, or a successful build as requirements acceptance. Leave this lane unassessed unless observed; package tests and maintainer visual review are not agent-trial results. |

The maintainer reviewed complete isolated reproducibleai previews and approved
the presentation-3 adoption diff. The previews retain all included real project
sources and remain review evidence. This local authorization does not enroll
another repository or authorize rollout to RegionalCurve/fgstudio.

Read-only assessment and guidance generation are in
[spec-book-presentation.R](../../R/spec-book-presentation.R). The filter parses
the whole owner document once, then frames complete top-level marker blocks
corresponding to validated registered IDs. An exact registered comment at the
trailing edge of a top-level paragraph is lifted into a boundary without
reparsing its text. Code examples are not marker blocks. Nested or otherwise
uncertain placement retains unsegmented source with
a visible reason; no partial segmentation is guessed. The exact snapshot keeps
all comments. Builds with registered regions require a filter assessment and
matching rendered IDs before promotion; a partial filter adoption cannot silently
claim successful framing.

The former freeze on local `spec-book/` assets and `docs/spec/` output ended with
explicit maintainer approval of presentation 3. Maintain the actual book from
current owners; keep the isolated previews intact as review evidence.



Bounded software verification: package version `2026.12.8.9002` builds all eight
vignettes and passes R CMD check with status OK. All 643 expectations pass with
no test warnings or skips; the focused presentation/book suite has 145 passing
expectations, including real Pandoc/Quarto checks. These establish technical
behavior, not human-comprehension or observed-agent performance. The maintainer
feedback below supplies bounded human-comprehension observations; agent behavior
remains unassessed.

The complete isolated preview is built from current nonignored repository source
with a source-origin/hash ledger, using the checked package in a separate review
library. It is an unversioned copy; it does not fabricate repository history.
Its four-file candidate changes configuration schema/reading context, adds the
stylesheet binding, updates the known version-1 filter to the version-2 filter,
and adds the stylesheet. Custom index/review prose, reading parts, exclusions,
external-reference declarations, all owner source, and scaffold provenance are
preserved. The reviewed presentation-3 diff is approved for this project; broader
rollout and layout-default changes remain outside this local adoption.

## Next refinement: navigation and framework content

Status: **approved for local adoption, including the navigation polish below**.
The maintainer wholeheartedly approved the complete revised preview and its
adoption diff. Preserve earlier isolated previews; broader rollout remains
outside this local adoption. This refinement adds navigation and conspicuous
framework framing to the first increment.

### What the first preview established

The maintainer reports a substantial readability improvement and can clearly
distinguish Book guidance from reproduced source. Retain that box and its current
label for this increment; the label can be revisited separately. Navigation still
requires too much reading, and framework material remains difficult to distinguish
from the project's own specification. These are actual maker observations, not
an independent reader study or observed-agent result. Framework/source distinction
was an unmet comprehension outcome of that first preview despite passing
technical checks. The maintainer's subsequent approval of the revised preview
is bounded positive maker feedback, not an independent reader or agent trial.

The implementation explains part of that result: it frames registered regions
but does not conspicuously box whole seeded framework documents. The preview has
22 files with baseline records and 48 without. A baseline record alone is not
necessarily framework origin: some retained local files were merely compared
with a framework baseline. Only four regions in AGENTS.md are enrolled.

### Meaning: document purpose is different from origin

Status/date/decision/scope headers describe a record; they are not an authorship
or framework classifier. They are not present on every project document, and
templates can contain the same fields. Agent instructions can themselves be
project-specific requirements. Do not divide the source into "agent-written"
versus "user-written", or assume everything outside a header is framework text.

Keep three facts independent: the document's declared reading purpose, its
recorded framework relationship and current comparison, and its acceptance or
implementation status. "Project documents" below describes a curated reading
role, not proof of human authorship or a hash-derived origin claim. Framework
material remains project-owned and may contain essential local requirements.

### Accepted navigation

Use four concise top-level destinations, preserving the existing engineering
structure and all included source destinations:

| Destination | Contents |
| --- | --- |
| **Start here** | Existing overview, review instructions, and artifact-framework introduction. |
| **Specification** | Five groups: Purpose & requirements; Architecture & contracts; Decisions & rationale; Governance & workflows; Verification & evidence. |
| **Reference** | Three groups: Historical designs; Work in progress; Templates & tools. Historical and proposed status remains explicit in the source and reading context. |
| **Find** | Direct access to the existing artifact finder; no extra introductory page or click is needed. |

Within each engineering group, collect **Project documents** separately from
**Framework** where both occur. Use **Mixed documents** or
**Other documents** when a reviewed role requires it; never force an unknown
document into a misleading binary. Do not create empty groups or repeat an
artifact in multiple branches. The contextual grouping is a reviewed presentation
choice, not an automatic consequence of its filename or seed membership.
Retain the existing destination identifiers and links; navigation grouping must
not multiply source chapters or add another layer of explanatory chapter pages.
Keep the distinction visible in the part's document list and artifact finder as
well as the sidebar. Collapse navigation for scanning when useful, while leaving
the actual source content expanded.

Use **Overview** for each engineering topic's introductory navigation link,
retaining its descriptive page title, existing destination and document lists.
Do not repeat the enclosing topic name as a child link. This keeps the useful
orientation page without the redundant subsection/chapter labels.

Retain **Source content** as the neutral source-boundary label. It also applies
to framework and unclassified source, so it cannot universally claim
"user-derived specification". Project documents is the declared reading-purpose
label; provenance and acceptance remain separate.

### Accepted source framing

The rendered page should have three readily distinguishable treatments: the
existing Book guidance box, visibly framed framework material, and ordinary
project-document source. Use concise text labels and semantic classes as well
as restrained styling. Framework framing is source content, not another Book
guidance box, a warning, or permission to replace the source.

| Evidence and scope | Proposed treatment |
| --- | --- |
| Known framework-seeded file, current text matches its recorded baseline | Frame the whole source with **Framework content**. Keep exact provenance/comparison details in the existing guidance. |
| Known framework-seeded file with local changes, without usable region boundaries | Frame the whole document with **Framework-derived document · contains local changes**. This is a mixed document boundary, not a claim that every sentence is framework boilerplate. Do not guess which passages were added locally. |
| Valid registered framework region | Frame that region with **Framework content**, retaining the comparison/local-change qualifier. |
| Valid registered project region | Keep it in normal source flow with a project-specific label. Do not enclose it inside an outer framework box. |
| Untagged span in a region-aware document | Keep it in normal source flow with unclassified provenance; do not infer project origin from the absence of a tag. |
| Retained local file with only a framework comparison, or no reliable origin evidence | Keep provenance unclassified. A declared reading role can organize it, but cannot turn it into framework-origin text. |
| Invalid/unavailable region framing | Preserve the full unsegmented source and visible limitation. Do not fall back to a pure-framework whole-file box that conceals a potentially mixed source. |

Validated region boundaries take precedence over whole-file framing. Avoid
wrapping a framed framework region in a second framework box. Whole-file
comparisons cannot locate local edits; finer separation requires independently
reviewed region enrollment, outside this presentation increment. No source
markers, installed manifests, requirements text, or project acceptance states
are rewritten to make the page easier to style.

### Concrete examples for the next full preview

| Source | Reading role and expected distinction |
| --- | --- |
| `dev/goals/project-purpose.md` | Project requirements under Purpose & requirements. Its lack of a standard record header does not make it framework instructions; origin remains unclassified where no evidence exists. |
| `dev/goals/README.md` | Framework/conventions in that same group, visibly marked as framework-derived with local changes. Its local requirements remain intact. |
| `dev/schemas/checkpoint.md` | Installed framework schema under Architecture & contracts, with the whole-source framework frame when the baseline still matches. |
| `dev/features/agentic-routing-evaluation.md` | This package's own feature specification, not an installed scaffold artifact merely because it concerns agents. |
| `dev/workflows/agentic-routing-evaluation.md` | This package's project-specific procedure, illustrating that instructions are not synonymous with framework origin. |
| `AGENTS.md` | A mixed document: framed registered framework regions alongside preserved untagged source. No whole-page pure-framework treatment. |

### Bounded implementation and acceptance design

The implementation uses existing Quarto navigation facilities and project-owned
declarative presentation configuration, plus shared provenance/region readers. Keep
reading-role declarations distinct from computed provenance. Inspect the local
Quarto support for the proposed hierarchy before choosing its exact encoding;
do not add a custom navigation/search application or infer roles from prose.
Preserve version-1 behavior, explicit presentation adoption, local configuration,
source-execution restrictions, staged validation, offline use and independent
repository products. Propose any necessary configuration-contract change
explicitly; do not silently reinterpret existing role descriptions as typed data.

The maintainer accepted this navigation/framing amendment and authorized bounded
implementation/testing followed by another **complete**
isolated reproducibleai preview with its exact adoption diff. Retain the first
preview as review evidence. The maintainer subsequently approved local adoption;
other repositories remain separate owner decisions.

The implementation uses **presentation schema 3**, preserving version-1 and
version-2 assets and layouts. New setup can explicitly select `presentation = 3L`;
the default remains 1 and setup cannot switch an existing configured version.
Schema 3 adds a typed `navigation` declaration with ordered
`specification_parts`, `reference_parts`, and `path_groups`. The part arrays
partition all configured engineering parts exactly once. `path_groups` maps
explicit source paths to `project`, `framework`, `mixed`, or `other`; absent
paths remain `other`. These are declared reading purposes, never inferred
authorship or provenance. The precise contract is in
[project schemas](../schemas/project-schemas.md#specification-book-presentation-3).

The local Quarto render test shows that book mode overwrites `sidebar.contents`
and rejects the required nested part structure. Schema 3 therefore uses native
**website** mode for this HTML specification product: the same source pages,
native sidebar sections, previous/next navigation, and existing artifact finder.
No PDF/EPUB capability is added or claimed. The project-owned `_quarto.yml`
adoption diff explicitly changes the project type and moves site metadata into
`website`; the prior subtitle is retained as the site description. Custom owner
text and orientation remain unchanged. No custom navigation JavaScript or
replacement search engine is introduced. One derived navigation structure drives
sidebar contents, chapter sequencing, part lists and finder group labels.

- **Software lane:** verify the four top-level destinations, complete one-to-one
  coverage with no duplicates, preserved fragment/source links and reading order,
  the declared-role/observed-origin distinction, whole-file and region framing,
  locally modified and collision cases, and safe unknown/failure behavior. Keep
  source bytes, headings, footnotes, tables and execution restrictions unchanged.
- **Human lane:** ask the maintainer to locate a project requirement and its
  framework convention without reading every chapter, and distinguish unchanged
  framework, locally modified/mixed source and unknown provenance in the examples
  above. Record observed successes/confusion separately from technical checks.
- **Agent lane:** remains unassessed unless actual behavior is exercised. Neither
  attractive labels nor a successful sidebar render supplies that evidence.

### Implementation and verification

[Navigation helpers](../../R/spec-book-navigation.R) validate typed declarations
and derive the native hierarchy and sequencing. The
[presentation reader](../../R/spec-book-presentation.R) distinguishes known seed
origin from a local comparison baseline. Versioned assets are under
`inst/spec-book/3/`; versions 1 and 2 remain byte-identical. The renderer checks
framing reports and corresponding HTML for every included schema-3 owner before
promotion, including owners that must have no framework frame. Partial filter
adoption cannot silently claim the new framing.

Package version `2026.12.8.9003` builds all eight vignettes and passes R CMD check
with status OK. All **692 expectations pass**, with no test failures, warnings
or skips. The [navigation/framing regressions](../../tests/testthat/test-spec-book-navigation.R)
exercise native Quarto sidebar output, exact-source preservation, framework and
mixed frames, collision/unknown cases, missing filter assessments, complete unique
destinations, declared reading groups and matching navigation/render order.
These are baseline software results for version 2026.12.8.9003. The maintainer
approved the complete revised preview, with two small navigation amendments:
Overview links and the Framework group label. Apply the four-file adoption diff
and maintain the actual managed book from current source. Earlier previews stay
preserved. Scaffold provenance, region enrollment and other repositories remain
unchanged. Agent behavior remains unassessed; favorable maker review is not
evidence about independent readers or a general effectiveness result.

The navigation polish in version `2026.12.8.9004` passes all 50 focused navigation
expectations, including native Quarto rendering, while retaining the previously
verified framing logic. The actual repository now uses the approved schema-3
presentation; maintain its managed book through the standard build/check workflow.

### Package-site navigation and release integration

The maintainer requests package-centric navigation: remove the redundant
Documentation first top-level pkgdown item and derive Articles labels from the
current vignette titles. Prefer pkgdown's native title-driven menu over a second
manually maintained title list; retain the article groupings and the Specification
book destination. Shortening is optional where a full title remains usable.

For this repository, pair the specification book with the local pkgdown site.
The book must show a visible **Package site** return link that works both from
local files and under the published repository URL. Presentation 3 supports an
optional `package_site` object in book.json: `path` is a repository-relative HTML
index, and optional `label` defaults to Package site. Render the relative return
link in the native sidebar header, preserving an existing text header. Require
explicit reconciliation of other header structures rather than overwriting them.
The configured target must exist inside the same repository, outside the owned
book output. Validate that exact backlink against the real target during staging;
do not permit arbitrary escaping links or copy the package site into the book.
Record its hash as an input so a changed package homepage makes the paired book
stale. Build pkgdown first, then the specification book. Without `package_site`,
the existing independent-book behavior remains unchanged. No sibling repository,
AI service, automatic publication or setup-default change is introduced.

The earlier `2026.12.8` release-candidate check recorded 709 passing expectations,
all eight vignettes, and status OK. This is historical software evidence;
current candidate verification is recorded below. Human feedback remains the
maintainer's bounded preview/adoption review and agent behavior is unassessed.
Release preparation remains separate from pushing, tagging, and publication.

## Publication-neutral footer

Status: **requirements and design accepted by the maintainer, 2026-12-11;
implemented and verified; release `2026.12.11` accepted for publication**.

### Problem and intended outcome

The former footer, "Local specification draft ... not published", became
misleading when the owner published the same static output.
Use wording that remains accurate for local previews, hosted sites, and archives,
while directing readers to the source artifacts and their individual statuses.

### Accepted requirements

| ID | Requirement |
| --- | --- |
| SBF-01 | New books in presentations 1, 2, and 3 use the footer: **Working specification; source documents govern; consult each artifact status**. The footer makes no claim about hosting or blanket acceptance of the included specification. |
| SBF-02 | Existing configured books retain their exact project-owned footer and other assets when setup or build runs. Installing a newer package does not migrate those files. |
| SBF-03 | Adopt the same wording in reproducibleai's own `spec-book/_quarto.yml` through an explicitly reviewed one-line change. Other repositories require their own reviewed adoption. |
| SBF-04 | Retain the existing APIs, presentation schemas, new-book default version, layouts, source authority, and publication boundaries. No hosting detection, network access, automatic publishing, or new dependency is needed. |

### Design and verification

Change only the `page-footer` text in the three installed `_quarto.yml` assets
and this repository's corresponding configuration. Use the ASCII punctuation
shown above, also removing the damaged separator characters in two templates.
The existing create-only setup already copies missing assets and preserves
configured files; no R implementation or migration mechanism is needed.

Update the public book article and maintained build workflow to explain the
new default and explicit adoption for existing projects. Verify new setup for
each presentation and reuse the existing customization/idempotence checks.
Render this repository's actual book, check the visible footer, links, and strict
freshness, and review the source diff for unintended configuration changes.
These checks establish presentation and preservation behavior; they do not
constitute a new human-comprehension or agent-behavior trial.

The maintainer accepted the checked release and authorized its signed commit,
push, tag, and publication. The intentional historical-documentation deletions
are included. Automated Git/Pages setup and broader presentation work remain
outside this increment.

New setup for each of presentations 1, 2, and 3 produces the neutral footer;
repeated setup preserves all configured assets after a custom footer edit.
The focused spec-book checks pass, including opt-in local Quarto checks.
The `2026.12.11` source archive builds all eight vignettes and passes
`R CMD check --no-manual` with zero errors, warnings, or notes. The managed
book's manifest and strict freshness check record derived-output verification
separately. These are software/presentation checks; no new human or agent trial
was conducted.

## Checkout stability and documentation maintenance

Status: **accepted bounded maintenance, implemented 2026-12-11**. General
agent-loop instructions remain unchanged. Checkout verification below is the
completion criterion.

The maintained book must survive a Git checkout with the same source and tool
version without requiring a rebuild solely because Git converted line endings.
Preserve exact source/output hashes rather than normalizing content inside the
checker. This repository uses LF checkout bytes for authored specification and
referenced package-text paths, with binary detection on directory patterns;
all generated `docs/` output retains exact bytes. Align existing authoring files
with that policy before building. Immutable installed scaffold catalogs/templates
are outside this repository-local attribute change.

Verify the actual managed book through temporary Git checkouts with
`core.autocrlf` enabled and disabled. Both must remain fresh; an intentional
requirement edit must still produce a stale input finding. Normalization must
leave instruction wording and package behavior unchanged.

The [build-and-publish workflow](../workflows/build-specification-book.md) owns
the procedure. Retire the competing recipe in `dev/scripts/development.R` and
route its readers to that owner. No new wrapper, audit stage, package API,
dependency, or workspace rollout is introduced.

## Central build provenance and stable artifact pages

Status: **accepted bounded maintenance, implemented and regression-verified in
development version `2026.12.11.9000`, 2026-12-11**.

For presentations 1, 2, and 3, retain the build Git revision and rendering
context in one human-readable **Build provenance** section on the existing
Artifact finder page, with a stable link from each source page. Preserve the
existing JSON build inputs and managed manifest, exact source snapshots,
per-source checksums, working-tree states (including unassessed Git context),
provenance assessments, acceptance wording, and freshness behavior.

When only the build commit changes, unchanged artifact pages must remain
byte-identical. A real source edit or changed source-specific working-tree state
must remain visible. No new page, schema, presentation asset migration, cache,
incremental renderer, or general agent-loop instruction is needed.

Verify staged chapters for all three presentations, native rendered HTML for
an unchanged artifact across two build revisions, retained central provenance,
and genuine source-change visibility. Rebuild and check the actual local book.
The [regressions](../../tests/testthat/test-spec-book-build-provenance.R) cover
those cases, including unversioned context and unchanged sibling chapters after
a source edit. Software checks do not establish human comprehension or agent
behavior; no new participant trial is implied.
