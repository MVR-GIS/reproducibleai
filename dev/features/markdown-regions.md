# Markdown regions for scaffold updates

Status: **implemented, verified, and self-enrolled through the approved plan**.
Every further repository enrollment requires its own exact reviewed diff before
application. Spec-book presentation improvements remain separate.

## Purpose and scope

Make framework-derived guidance distinguishable from project-specific content
inside an ordinary Markdown file, so more scaffold update proposals can be
computed deterministically without losing local requirements. This extends the
[file-level updater](scaffold-updater.md) under the
[governing project purpose](../goals/project-purpose.md).

Prefer separate routed files when their responsibilities are separable. Use
regions for genuinely mixed artifacts, such as concise framework guidance and
local compatibility rules in AGENTS.md. Do not tag every paragraph, restructure
every dev artifact, or create another requirements store. The text remains the
specification; metadata records boundaries and comparison evidence.

**Every region remains project-owned.** A framework label describes its intended
maintenance role and comparison source. It confers neither greater authority
nor overwrite permission. A local requirement can constrain how shared guidance
applies. A hash match cannot establish that changed instructions are appropriate.

## Accepted requirements

| ID | Requirement and acceptance boundary |
| --- | --- |
| MR-01 | Preserve ordinary text editing and standalone repositories. No editor extension, model, AI service, remote lookup, sibling checkout, or agent is required. Humans can inspect and approve the same plans directly. |
| MR-02 | Enrollment is explicit, per file, and reviewable. Do not infer boundaries from headings, wording, authorship, old hashes, or an agent's interpretation. Existing untagged repositories retain file-level support. |
| MR-03 | Use stable named boundaries with a versioned grammar. Validate identities, pairing, uniqueness, declared kinds, and recorded generation evidence before proposing dependent writes. |
| MR-04 | Preserve project regions, untagged spans, and their ordering byte-for-byte during a region update. Untagged text has unknown maintenance provenance and is protected, not assumed to be framework content or human-authored. |
| MR-05 | Compare verified old upstream body B, current local body L, and target upstream body N for each enrolled framework region. Keep the upstream baseline separate from any accepted local variation. Missing historical evidence remains explicit. |
| MR-06 | A matching unchanged region permits a mechanical proposal, never unreviewed application. Local/upstream concurrent changes require reconciliation. Review the full file and affected routes for changed assumptions across boundaries. |
| MR-07 | Missing, renamed, duplicated, moved, nested, malformed, or unrecognized boundaries must not trigger whole-file replacement or guessed repair. Return actionable findings and block dependent writes. |
| MR-08 | Keep the existing scoped Git/path safeguards, concrete plan approval, full-file raw preconditions, staged validation, provenance-last writes, and conservative recovery. A dirty existing write target remains ineligible even when its edits are outside the proposed region. |
| MR-09 | Record contract, generation, rendering inputs, per-region upstream baseline and dispositions in the existing manifest. Deferred/unassessed region work prevents a fully current update status. Project-specific content is not graded for upstream conformity. |
| MR-10 | Re-planning an accepted state proposes no writes. Inventory, comparison, and ordinary R execution remain deterministic and independent of an agent. Structural success does not establish instruction effectiveness or scientific validity. |

## Authoring contract, version 1

Use paired, standalone HTML-comment lines at column zero. Keep meaningful
headings and readable prose inside the boundaries; people should not need the
metadata to understand their obligations. Illustrative syntax:

```markdown
<!-- reproducibleai:region:start id="base.specification-first" kind="framework" -->
## Specification before implementation

Help experts write and review material requirements before implementing them.
Reuse accepted requirements for routine work.
<!-- reproducibleai:region:end id="base.specification-first" -->

## Local compatibility requirements

Preserve legacy output names, fields, types, and units.
```

The local paragraph could optionally have its own `kind="project"` pair when
that helps readers. Leaving it untagged gives it the same preservation guarantee.
Neither kind changes the governing authority of its requirements.

- Start syntax and attribute order are exactly as illustrated; end contains
  only the matching `id`. Attributes use double quotes. No extra attributes,
  indentation, inline markers, or trailing text; LF and CRLF are supported.
- IDs match `[a-z][a-z0-9]*(?:[.-][a-z0-9]+)*`, are case-sensitive, and are
  unique across enrolled files in a repository. Framework IDs are assigned in
  the generation catalog; choose a `project.` prefix for optional local IDs.
  A heading edit does not change the ID. Identity is recorded with its path;
  detecting a move is not permission to perform one.
- Kinds are `framework` and `project`. A locally edited framework-derived region
  retains its ID and kind; its disposition becomes `local_variation`. Do not
  relabel it as project content merely to hide comparison work.
- Region bodies are the exact bytes between the opening line's newline and the
  first byte of its closing marker line. Regions cannot overlap or nest.
  Adjacent pairs are allowed. Empty bodies are valid; deletion of a pair is a
  separate structural change requiring review.
- Examples inside fenced code are literal. The boundary reader must exclude
  backtick and tilde fenced blocks, including fences containing shorter fence
  strings. Marker-like text in ambiguous/unsupported Markdown block contexts,
  unclosed fences, or unknown reserved `reproducibleai:region:` syntax produces
  findings rather than a best-effort write. The implementation must document
  its supported Markdown contexts and demonstrate the exclusions in tests.
- Only valid UTF-8 files, with an optional preserved BOM, are eligible initially.
  Normalized comparison changes CRLF to LF only: it does not trim whitespace,
  reorder paragraphs, or equate text with different punctuation. Installation
  preserves the file's uniform LF/CRLF convention. Mixed line endings or an
  unsupported encoding require review; no automatic normalization is implied.

Markers are locators, not a second instruction layer. Do not embed hashes,
approval dates, mutable statuses, executable configuration, or authoritative
requirements inside comments. Those belong in provenance or visible owner text.

## Accepted comparison and application design

### Enrollment and metadata

Keep `dev/agentic-context.yml` as the sole provenance owner. The enrolled format
is manifest schema **3**, retaining readable schema-1/2 histories. Existing tools
must reject schema 3 rather than silently apply file-level logic to region-enrolled
files. Standard 0.1's directory layout need not change; marker contract version,
manifest schema, generation identity, and R package version remain distinct.

For an enrolled path, add a `regions` object to its file state and record the
marker contract version. Each ID records kind and declared path. Each framework
ID additionally records verified upstream baseline generation, rendering context,
canonical body SHA-256, considered generation, disposition, and reason. Use
`adopted`, `local_variation`, `deferred`, and `unassessed` with their existing
meanings. A project region needs boundary metadata, not a fake upstream baseline.
Keep whole-file seed history and current raw hashes as separate evidence.

An installed immutable catalog must bind the region declarations and marked
template text into the generation identity. Use catalog schema 2 and update
plan schema 2, with explicit readers for prior versions. Retain old generation
snapshots; do not edit a published catalog or advance the installed default just
to enroll a pilot. The exact typed fields are maintained in the
[schema owner](../schemas/project-schemas.md#markdown-regions-and-enrolled-manifests).

Existing mixed files require an exact full-file enrollment candidate reviewed
for boundaries, preserved requirements, and meaning. Enrollment uses
`adopt_regions = TRUE` on a path's existing `resolutions` entry, alongside
`action = "replace"`, `reason`, and exact `content`. This is opt-in enrollment,
not a new requirement for ordinary file-level updates. Validate framework IDs
against the selected region-capable catalog and check optional project IDs for
validity/uniqueness before writing schema 3.

When old text has no verified region baseline, enrollment is manual
reconciliation against the selected target. Record that historical comparison
was unavailable. The target establishes a future upstream baseline; the accepted
local body can remain a local variation. Never claim to have recovered the old
body or silently use accepted local prose as the upstream seed.

### Classification

For structurally valid, registered framework regions:

| Evidence | Proposed action |
| --- | --- |
| L equals N | Preserve body; reconcile provenance only when supported. |
| L equals verified B; N differs | Propose replacing only this body with N. |
| N equals verified B; L differs | Preserve the local variation. |
| L and N both differ from B | Require an exact reviewed replacement or explicit retain/defer decision. No automatic textual merge. |
| B cannot be verified | Report unassessed comparison; require manual reconciliation or deferral. |
| A target adds, removes, relocates, renames, or changes the kind of a region | Structural review, with no automatic insertion, deletion, move, or relabeling in the first increment. |
| An expected local pair is missing or malformed | Block file/provenance writes that depend on it; repair through a separately reviewed candidate. Never fall back to a whole-file overwrite. |

Recognized marker syntax in an unenrolled file is not trusted registration.
Inventory it as an enrollment/reconciliation question. Unregistered marker
pairs or catalog/manifest mismatches inside an enrolled file require review.
An explicit deferral preserves all affected bytes and records partial alignment;
it cannot disguise a broken parser contract as successful region validation.
Malformed enrolled boundaries block application of the plan until repaired;
valid files remain available for read-only inventory and review. Deferral is
usable for unresolved comparisons only when the candidate scaffold is valid.

### One plan, whole-file writes

Extend `plan_agentic_context_update()` and `apply_agentic_context_update()`;
avoid a parallel region updater. Add per-region comparisons/classifications and
named optional `region_resolutions` keyed by path then ID, using the existing
retain/defer/replace vocabulary. Reject overlapping whole-file and region
resolutions for the same path. The enrollment flag and resolution
shape are part of this bounded extension; neither is an approval by itself.

Build one exact full-file candidate from the current local bytes. Splice only
eligible body spans; preserve marker lines, project regions, untagged bytes,
relative ordering, and final-newline state outside the replaced bodies. If a
marker itself must change, use reviewed structural enrollment/reconciliation.
Validate the assembled file before freezing the plan.

Include body diffs, the complete file diff, protected-span hashes, source and
target identities, unresolved findings, and cross-boundary review notes. A
framework routing change may conflict with untouched local obligations; surface
that review task rather than invent a deterministic semantic dependency check.
Mechanical describes how candidate bytes are calculated, not who accepts intent.

The existing file remains the write and recovery unit. Recheck its complete raw
hash, tracking/index/branch state, and manifest before application, even if only
one body would change. Keep all existing dirty-target restrictions; unrelated
dirty files may remain. Do not relax this to concurrent edits in other regions
in the first increment. Stage/validate all candidates, write provenance last,
and restore only this operation's still-matching writes on failure. Preserve
later edits and report partial recovery without claiming a filesystem lock.

Aggregate region dispositions into file and scaffold status without suppressing
local variation. A current framework generation means all applicable framework
comparisons have a reviewed disposition, not that project text, code, or science
conforms. Deferred/unassessed applicable work keeps the scaffold partial.

## Delivery and acceptance evidence

The accepted bounded design covers the parser, versioned metadata/catalog
support, and extensions to the existing plan/apply flow, retaining the untagged
default and ordinary file-level behavior. Reproducibleai's initial enrollment
followed separate review of the exact AGENTS.md and manifest candidates. Future
enrollment also needs an explicit installed target and exact reviewed plan.
No automatic fgstudio/workspace rollout, template-wide tagging, region move/delete
automation, editor integration, or book styling is included.

| Lane | Evidence required |
| --- | --- |
| Deterministic software | Read-only planning; valid/adjacent/empty regions; duplicate IDs within/across files; missing/mismatched/nested/unknown markers; literal code examples and unclosed fences; UTF-8/BOM/LF/CRLF/mixed endings; every B/L/N case; unknown baselines; opt-in enrollment; protected bytes/order unchanged; unsupported versions; stale/tampered plans; scoped Git/index/path failures; dirty edits outside a body still block the file; injected write/validation failures and later-edit recovery; provenance truthful and a second plan writes nothing. Existing file-level tests continue to pass without an AI service or network. |
| Human comprehension | During ordinary project use, the maintainer can identify shared guidance, local requirements, untouched text, proposed changes, and remaining uncertainty. Confirm the labels do not imply framework authority over local intent. Keep feedback separate from software results. |
| Agent behavior | When actually observed, an agent recovers the governing spec, treats both kinds as project-owned, preserves protected content, reviews changed cross-boundary assumptions, and stops at unresolved intent. Code tests and marker recognition do not count as agent-effectiveness evidence. |

No new synthetic participant trial is required. Use normal deterministic
regression fixtures for software safety and ordinary project work for feedback.
The deterministic suite passes all 544 expectations with no test warnings or
skips, and the source archive passes R CMD check with status OK, including all
eight vignettes. This includes 105 new region expectations. Human comprehension
and observed-agent effectiveness were not trialed in this increment.

## Implementation and enrollment boundary

The boundary reader and body planner are in [agentic-regions.R](../../R/agentic-regions.R).
The existing [updater](../../R/agentic-update.R) remains the single plan/apply
interface and full-file write/recovery mechanism. [Generation and manifest
support](../../R/agentic-generations.R) retains the untagged default and prior
catalogs. Structural validation checks enrolled boundaries; it cannot judge
scientific meaning or instruction effectiveness. The [regressions](../../tests/testthat/test-agentic-regions.R)
link cases to MR requirements and exercise byte preservation and refusal/recovery.

An opt-in catalog wraps four generic AGENTS.md sections; its default pointer is
unchanged. Until a region-capable generation becomes the installed default,
callers must keep supplying the explicit region target for both initial
planning and repeat updates. Selecting an unmarked target for an enrolled file
returns structural review, never an automatic downgrade.

Supported boundary contexts are column-zero paired comments in ordinary Markdown,
outside fenced code, front matter, and HTML blocks. Up to three leading spaces
on a code fence are recognized; backtick/tilde fence type and minimum closing
length are preserved. Unsupported marker contexts produce findings. Registered
path or region-order changes require structural review. Moving a boundary among
otherwise untagged paragraphs cannot be distinguished universally from editing
those paragraphs; full-file comparison and review remain necessary. The planner
preserves the current protected spans instead of trying to reconstruct intent.

Implementation acceptance alone is not repository enrollment. Each repository
needs separate acceptance of its concrete candidates. The initial self-enrollment
below is approved and applied. No fgstudio/other-repository enrollment,
default-generation activation, or spec-book presentation change is authorized.


The installed local package is `2026.12.8.9001`. The opt-in generation is
`sha256-201a564b061a9ec82d7c1610a6d33f45b54770a6c5c26227b07335f0bf4a6195`;
the untagged default remains unchanged. The approved two-file self-enrollment
adds exactly eight comments around the existing Always-applicable rules,
Conditional context routes, Completion governance, and Verification and
information governance sections. Removing those comments reproduces every
original AGENTS.md byte; no wording or ordering changes. Rules/routes remain
local variations, while completion/verification match the target bodies.

The applied schema-3 manifest preserves installation history, records those
region baselines, and recognizes the locally extended update workflow as a
variation without rewriting that workflow. It reports 14 target-matching files
and eight local variations, with no deferred/unassessed paths. Strict validation
passes; repeat planning preserves all 22 scaffold paths and repeat application
writes zero files. Application wrote only the approved AGENTS.md and manifest;
all other pre-existing file bytes, the Git index, and HEAD were unchanged.
Related adoption-status owners and the derived specification book are maintained
separately from those two application writes. These checks establish scoped
structural and preservation results, not semantic or scientific conformance.
