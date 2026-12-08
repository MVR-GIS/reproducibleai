# Human-readable narrative specification book

Status: the maintainer accepted the expanded first draft and authorized completing
opt-in build/maintenance tooling and adopting it in existing scaffolded projects.
The detailed reading approach is the accepted baseline for real-project use.
Preserve source status, drafts, and unresolved work without implying completion.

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

The public API and ownership/path/freshness contracts are implemented in
[spec-book.R](../../R/spec-book.R), with source snapshots, native Pandoc reading,
reference records, and HTML checks in [render helpers](../../R/spec-book-render.R).
Versioned generic assets are under `inst/spec-book/1/`; project configuration is
declarative JSON, and existing files are preserved on repeated setup. The
[regressions](../../tests/testthat/test-spec-book.R) cover safe setup and output,
freshness/inventory changes, preserved output on failure, artifact-name
collisions, absent sibling sources, and non-execution of owner text.

Follow [the maintained workflow](../workflows/build-specification-book.md).
Adoption order is RegionalCurve for a small pkgdown check, then the active
reproducibleai-native `fgstudio` project. `fluvgeo` is deliberately later: its
legacy requirements-population test is different from native-project adoption.
Protect all existing working changes. Condensation/deduplication and a general
version-aware updater for old instructions remain separate work.

Local adoption verifies the same reusable API on RegionalCurve (44 HTML pages)
and fgstudio (109 HTML pages). The latter records 43 outside-repository
relationships without importing sibling content or adding freshness dependencies.
Neither book loads remote scripts or styles. Baseline hashes confirm that
pre-existing project files are unchanged except the intended build exclusion,
pkgdown navigation, and appended maintenance instructions; fgstudio's existing
uncommitted implementation and specification work is preserved.

The package suite passes, including the opt-in local
Quarto/Pandoc check with an absent sibling and inert owner HTML/shortcodes.
The source archive includes all seven vignettes and passes package checking
with no errors, warnings, or notes. These are deterministic software and
presentation checks, not new human-comprehension or agent-effectiveness trials.
The accepted first draft remains the human review evidence; further refinement
comes from ordinary use on these independent project books.

The maintainer reviewed the books in all three repositories and accepted the
initial result as sufficient to move on. They get the job done for the maker;
substantial presentation streamlining and polish are still needed for broader
reviewer usefulness. This feedback does not authorize a new polish increment
or establish comprehension/agent-effectiveness results for other participants.

## Proposed refinement: distinguish reader guidance from source content

Status: accepted direction, queued separately; not implemented in the first draft
or included in the scaffold-updater increment.

Place book-added explanations, reading instructions, chapter introductions,
and provenance/role commentary in consistently labeled info boxes, separate
from the reproduced owner text. Use a label such as "Book guidance" so locally
customized presentation text is not mistaken for generic package authorship.
Keep the source body intact, including any original callouts and status labels.
Do not move actual dev-folder instructions into presentation-only guidance.

Separately show framework provenance where evidence permits: verified unchanged
seed, customized seeded artifact, or local artifact not recorded in the seed
manifest. Unrecorded authorship or mixed content remains unknown/mixed; source
status and project authority remain separate judgments. Do not infer provenance
from prose style, directory, or an agent's guess. An info box or origin badge
cannot establish that text is safe to replace.

The [updater design](scaffold-updater.md#assessment-framework-rules-and-evolving-project-instances)
owns generation, baseline, and update-safety rules. Reuse that evidence for
presentation rather than creating a separate book-owned provenance registry.
This could improve source/presentation clarity and expose the evidence needed
for more mechanical updates without changing the underlying storage format.
