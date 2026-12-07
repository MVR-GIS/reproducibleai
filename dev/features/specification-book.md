# Human-readable narrative specification book

Status: requirements and design draft for maintainer review. No book implementation,
new public API, scaffold option, dependency, or publishing workflow is authorized
by this document. The maintainer selected inclusion of drafts with clear status
labels. Other proposed design choices below await acceptance.

## Purpose and users

Help a domain expert, peer reviewer, or incoming maintainer understand the
project's purpose, reasoning, requirements, and remaining work as a coherent
account. The book is a presentation of the specification that governs development,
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
   that story. Bridges explain relationships; new obligations belong in owners.
3. **Visible status.** Include draft and accepted requirements together with
   clear status labels, as selected by the maintainer. Acceptance, implementation,
   and verification remain distinct. Preserve mixed-status sections and known
   drift. Unknown status is visibly unclassified, never inferred as accepted.
4. **Bounded coverage.** Inventory `AGENTS.md` and Markdown artifacts in goals,
   architecture, decisions, governance, workflows, schemas, and features. Every
   discovered artifact is included or explicitly accounted for with an omission
   reason. Checkpoints, templates, and archives are normally outside the reading
   path; list that exclusion. Do not claim semantic completeness from inventory.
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
   machinery. Optional reusable setup/build helpers and scaffold integration are
   later increments justified by the local proof, not prerequisites for it.

## Proposed first design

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
selected by the small local proof, not presumed solved by the include shortcode.
[Quarto includes](https://quarto.org/docs/authoring/includes.html) documents this
behavior and metadata effects.

Start the proof with actual maintained package documents: project purpose,
conversational onboarding, specification consistency, and this draft feature.
Use a short introduction to connect them. This tests a real accepted/draft reading
path and its links before expanding to the full artifact inventory. Any partial
preview must identify its omissions prominently; it is not the completed book.
No new synthetic study, participant recruitment, or agent runner is needed.

Proposed reading structure for the subsequent complete local book:

| Part | Reader's question | Source owners |
| --- | --- | --- |
| Purpose and current scope | What is this for, and what is ready? | Purpose, plan, authority summary linking AGENTS |
| Requirements and domain meaning | What must the system preserve? | Feature and schema owners, with drafts labeled |
| Design and rationale | Why is it organized this way? | Architecture and relevant ADRs, including supersession |
| Working under the spec | How are decisions elicited, accepted, and reconciled? | Governance and workflows |
| Verification and remaining work | What evidence exists, and what remains uncertain? | Owning acceptance/evidence sections and source/test links |

After the local preview is accepted, expand coverage and integrate the site:
build pkgdown first, render the book into staging, validate it, then replace only
the owned `docs/spec/` subtree and add navigation. `pkgdown::build_site()` has its
own documented component pipeline; no assumption that every call deletes all
other outputs is needed. A later pkgdown-only build can still leave a book stale.
[pkgdown site building](https://pkgdown.r-lib.org/reference/build_site.html)
describes the existing pipeline.

Do not add `use_spec_book()`, `build_spec_book()`, a new profile, or automatic
semantic coverage checks in the first proof. If reusable R integration is then
approved, specify its file ownership, idempotence, non-overwrite, prerequisite,
staging/failure, and validation contracts before implementing it. Preserve
existing repository customization. CI publishing and release synchronization
are separate acceptance steps, not implied by a successful local render.

## Acceptance evidence for the first local increment

| Case | Required evidence |
| --- | --- |
| Read the preview as an expert | Maintainer can follow the connected story and find each governing source; clarity feedback remains separate from renderer checks. |
| Include this draft alongside an accepted owner | Both statuses are visible; no draft becomes accepted or implemented through rendering. |
| Follow relative links, fragments, and source/code links | Local link/anchor checks pass or identify an explicit source destination; unsupported mappings block a claim of success. |
| Compare owner files before/after | Bytes are unchanged; no mandatory book metadata is injected. |
| Change an owner or bridge after rendering | The saved build inputs identify the output as stale; matching hashes do not imply semantic correctness. |
| Omit an artifact from the preview | The partial scope and omission are visible; later full-book inventory distinguishes inclusion from explicit exclusion. |
| A prerequisite or render fails | A clear error leaves authoritative files and any existing successful output intact. |
| Package/site coexistence | A subsequent approved integration proves independent output ownership and build order; this is not claimed by the initial temporary preview. |

## Review decisions and next action

Confirmed: include drafts with clear status labels; retain one governing artifact
set; design precedes implementation. Proposed for acceptance: Quarto HTML,
separate `spec-book/` presentation inputs, a four-owner temporary local preview,
then full coverage/site integration, with reusable R helpers and CI deferred.
Review these boundaries before creating book configuration, rendering code,
tests, or publishing changes. Runtime availability observed locally is Quarto
1.11.9; no supported minimum version is established until the proof is reviewed.
