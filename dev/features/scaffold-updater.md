# Version-aware scaffold updates

Status: accepted requirements/design; initial tooling implemented and verified.
The maintainer accepted the per-repository planning/review/application approach,
framework/instance refinements, and AI-independent execution. Spec-book visual
improvements are queued separately. Acceptance authorizes tooling implementation,
not an unreviewed update of any project or a workspace-wide rollout.

## Purpose and intended outcome

An owner can bring an existing reproducibleai scaffold's shared instructions
forward while preserving the project's accepted specification and local rules.
The result must help experts write and review the spec, let that spec govern
development, and keep remaining inconsistencies explicit. Installing a newer R
package must never silently replace repository-owned instructions.

This serves the [governing purpose](../goals/project-purpose.md) and extends the
[scaffold contract](agentic-context-standard.md). Legacy-layout migration,
instruction-generation updates, and optional book presentation are distinct
operations. The book's polish remains separate work.

## Grounding and present limits

The [current implementation](../../R/agentic-context.R) establishes these facts:

- `use_agentic_context()` creates absent files and refuses differing owners;
  rerunning it is not an updater.
- `plan_agentic_context_migration()` classifies legacy layouts. Its application
  safeguards do not provide a three-way instruction update or rollback promise.
- Schema 1 records the package version, Standard 0.1, profiles, and MD5 seed
  hashes. It does not retain old seed text or identify an immutable template
  generation. The internal parser exposes only standard, profiles, and hashes.
- Templates have changed within `inst/agentic-context/0.1/` without changing the
  structural standard. A package version or Standard 0.1 alone is insufficient
  evidence of the rendered seed originally received by a project.
- Validation reports selected structural faults and changed seed hashes. It
  does not assess expert acceptance or instruction meaning.

Read-only workspace inspection found nine schema-1/Standard-0.1 manifests. Two
record `development` as their installing package version. For the initial
cohort, reproducibleai records `2026.7.24.9000`; RegionalCurve and fgstudio both
record `2026.9.4`. Raw hash differences are observations, not proof of obsolete
instructions: they can include deliberate customization or line-ending changes.
These are examples, not a package-maintained workspace registry or dependencies.

## Governing requirements

1. **Explicit scope and target.** Operate on one caller-selected repository.
   Preserve its selected profiles by default. Resolve an explicit target seed
   generation from installed assets and freeze that identity in the plan.
   Do not fetch a moving remote "latest", install packages, or discover and
   update sibling repositories automatically.
2. **Separate identities.** Report manifest schema, structural standard, R
   package provenance, seed generation, and local file state separately.
   Unknown provenance stays unknown; a higher package version does not prove a
   repository needs edits. A successfully reviewed local variation is not a fault.
3. **Read-only planning.** Inventory before proposing changes. Return evidence,
   affected paths, old/local/target comparisons, exact candidate contents,
   unresolved choices, and a readable diff. Planning writes no target files,
   including manifests, ignore files, or downloaded baselines.
4. **Repository ownership.** Every seeded file remains project-owned. Preserve
   local purpose, domain meanings, requirements, routes, scientific authorities,
   and additional files. Changes to both a local owner and its upstream seed
   require explicit reconciliation; a clean textual merge is not acceptance.
5. **No invented baseline.** Use verified old seed bytes, a local file that
   demonstrably matches its recorded seed, or explicitly reviewed manual
   reconciliation. Never reconstruct missing text from a hash, package version,
   remembered wording, or an LLM's guess. Missing evidence must block dependent
   writes without preventing a useful inventory and review.
6. **Review before application.** Bind approval to a concrete plan and candidate
   contents. Present semantic changes and affected routes to the owner. Reuse
   accepted requirements for routine decisions, but obtain review for material
   amendments. A Boolean approval flag cannot bypass unresolved conflicts.
7. **Scoped Git and path safety.** Preserve unrelated dirty work. For the first
   increment, application requires Git and clean tracked files for existing
   targets it would change. Existing untracked targets and dirty planned targets
   require reconciliation first. Recheck target bytes, scoped index/tracking
   state, manifest, repository/branch identity, and candidate hashes before writes.
   Reject escaping paths and symlink/junction traversal. Do not stash, reset,
   commit, push, change branches, or edit remotes automatically.
8. **Honest application and recovery.** Preflight and stage the complete write
   set before mutation. Replace files individually through safe staging; write
   updated provenance last, after validation. On failure, restore only this
   operation's writes that still match the tool's written bytes. Preserve later
   edits and report any partial state with recovery instructions and preimage
   Git revisions. Do not claim multi-file atomicity or a lock against other editors.
9. **Truthful provenance and repeatability.** Record which upstream seed was
   considered/adopted for each path, local resolutions, and explicit deferrals.
   Never replace the seed baseline with customized project text merely to silence
   drift warnings. A second run with the same accepted state proposes no edits.
   Deferred or unassessed work must not be described as a fully current scaffold.
10. **Consolidation and independent operation.** Follow
    [specification consistency](../workflows/maintain-specification-consistency.md)
    to retire resolved questions and reconcile affected owners, routes, and
    summaries. Structural checks cannot certify semantic consistency. Each
    repository must update independently using installed tools/assets; no sibling
    checkout, spec book, shared configuration, or publication order is required.
11. **No agent or AI-service dependency.** Inventory, comparison, planning,
    application, and verification must execute through ordinary deterministic
    package functions without model calls, AI credentials, subscriptions, an
    agent runtime, or an AI-service client. A human must be able to inspect the
    same proposals, edit/reconcile candidate text, and approve the resulting plan
    directly. When judgment is missing, return explicit review findings rather
    than calling a model. External agent assistance is optional and outside the
    updater's execution/dependency boundary.

## Assessment: framework rules and evolving project instances

Each adopted repository is an evolving instance of the framework: shared
artifact conventions and routes support project-owned requirements, local
extensions, and review evidence. It is not fully regenerable from template
parameters. New project-authored artifacts are first-class specification owners.
The book is a derived view of that instance, not another authoritative model.

For updates, distinguish artifact origin/lifecycle (seeded, project-authored,
or derived) from ownership: even seeded instructions remain repository-owned.
Files can mix shared guidance and local intent; classification never grants
permission to overwrite a customized file. Per-file comparisons plus reviewed
reconciliation remain the first increment's boundary.

Track presentation role, template provenance/customization state, and project
authority as distinct concepts. The book's
[proposed info-box treatment](specification-book.md#proposed-refinement-distinguish-reader-guidance-from-source-content)
can expose these distinctions, but visual separation is not update evidence.
Use verified generation/baseline records to identify unchanged seeds and local
customization. A file outside the recorded seed set is not thereby proven to
be human-authored, project-original, or semantically independent of the framework.
Keep mixed/unknown provenance explicit.

For future template design, prefer a clear boundary between reusable framework
guidance and project-specific requirements/customization when it earns its
maintenance cost. This can reduce future merge conflicts. Preserve all current
owners and reconcile existing mixed files through review; do not retroactively
split paragraphs, introduce compulsory section markers, or create a second
authority layer as part of the first updater increment. The manifest owns
update provenance and the book consumes it; no separate labeling database is needed.

The present representation is adequate for that increment. The missing pieces
are reliable generation identity, rendering inputs, old baselines, and explicit
update dispositions, specified below. Markdown retains human-readable
authority; typed manifest/plan records supply deterministic comparison and
validation. Stable artifact IDs beyond paths should be introduced only when
concrete move/rename or traceability requirements justify them. A new storage
format would not by itself resolve instruction meaning or improve comprehension.

Established approaches inform the design without being selected dependencies:

- [Copier](https://copier.readthedocs.io/en/stable/updating/) retains generation
  answers and template versions, recreates prior output to compare project
  changes, and exposes update conflicts for review.
- [Cruft](https://cruft.github.io/cruft/) records a template Git revision and
  template variables and supports project/template update comparisons.
- [JSON Schema](https://json-schema.org/understanding-json-schema/reference/object)
  can define structural constraints for metadata and plan records. It does not
  establish the semantic correctness of the owner's natural-language requirements.
- [MOF](https://www.omg.org/spec/MOF/) is a formal modeling specification and
  [ReqIF](https://www.omg.org/spec/ReqIF/) specifies requirements interchange.
  Neither is selected: no demonstrated interchange or formal-model tooling need
  currently justifies changing the package's representation for this updater.

Use the lightweight framework/instance distinction and established template-update
patterns while keeping the bounded R-native, offline-capable design. This does not authorize a
new modeling engine, format migration, Python dependency, or AI dependency.

### Continued exploration: explicit boundaries inside text artifacts

Status: queued separately from the initial updater and its self-adoption.

Explicit framework/instance boundaries can make more future changes mechanical:
prefer separate routed plain-text files for shared guidance and local requirements
where practical. A possible later design uses named Markdown regions with recorded
generation/baseline hashes for mixed files. Region markers alone are insufficient:
edits within a region, missing/duplicate markers, cross-region dependencies, and
changed instruction meaning still need detection and reviewed reconciliation.
All regions remain project-owned. Never guess boundaries in existing prose.

This is a design exploration, not part of the first updater's write scope. The
first increment records explicit per-file baseline and disposition metadata and
provides a safe foundation for later region-level comparison. Adopting a new
authoring convention or migrating existing artifacts requires a separate reviewed
design; it must preserve ordinary text-file editing and independent repositories.

The preferred next authoring design is separate routed Markdown files where
the responsibilities are separable: generic review procedure in one workflow,
project-specific review obligations in another. For inherently mixed artifacts
such as AGENTS, a later opt-in convention could name a framework region using
ordinary Markdown comments and retain its identity/baseline in the manifest.
Project regions remain separately editable text. A recognized unchanged region
can have a mechanical replacement proposal; edits inside it, malformed/duplicate
boundaries, or changed cross-region assumptions require review. The first updater
does not interpret region markers. Review a concrete convention before adopting
it, including how book rendering should present its metadata.

## Accepted implementation design

### A bounded two-step interface

The two public entry points are:

```r
plan <- plan_agentic_context_update(path = ".", target = NULL)
# Review comparisons; resolve candidate text and any substantive requirements.
apply_agentic_context_update(plan, approved = TRUE)
```

Planning includes inventory; a separate wrapper API is unnecessary initially.
`target = NULL` selects the installed package's declared target generation at
planning time, not at application. The plan is versioned and serializable as
ordinary data, with a stable identifier covering its evidence and candidate bytes.
The application rechecks that identifier and every write precondition. Saving a
review bundle is explicit caller work outside the target, not a planning side effect.

An agent can help reconcile candidate text through the existing conversational
workflow. The deterministic functions neither invoke a model nor grant one
authority to approve requirements. Review concerns substance and final diffs,
not a new questionnaire or an approval prompt for every mechanical operation.
The complete human-operated path must use the same reviewable data and safety
checks; neither a chat transcript nor an agent-specific approval mechanism is
required. Deterministic tooling handles safe application and verification as
well as inventory, so manual review does not mean manual file operations.

Manual decisions are supplied by re-planning with named `resolutions`: retain,
defer, or replace with exact reviewed candidate text, each with a reason. Optional
named `baselines` contain explicitly supplied historical text, verified against
legacy hashes. Re-planning computes a fresh identifier; editing a frozen plan
invalidates it. No extra resolver API or agent runtime is needed.

### Three inputs, conservative classification

Let B be the verified old seed, L the current local owner, and N the target seed.
Raw-byte checks protect application preconditions. Separately identified text and
line-ending differences aid review without changing the recorded raw evidence.

| Evidence | Proposed disposition |
| --- | --- |
| L already equals N | Preserve; reconcile provenance only if evidence supports it. |
| L equals B; N differs | Propose N, with the exact diff for approval. |
| N equals B; L differs | Preserve L as local customization; upstream supplies no content change. |
| L and N both differ from B | Manual reconciliation; preserve both inputs and require reviewed candidate text. |
| New target path has no old seed and is absent locally | Propose creation. |
| New target path already contains different local text | Treat as a collision requiring review. |
| A previously seeded path is missing locally | Treat as a possible intentional deletion; never silently recreate it. |
| Upstream removes/renames a path or changes profiles/structure | Report explicit migration/reconciliation work; no automatic deletion or rename initially. |
| Old seed/provenance cannot be verified | Mark the comparison unassessed. Preserve the owner until manually reconciled. |

A local file matching a schema-1 recorded seed can supply B for that file. For a
modified legacy file, historical text is usable only after checking it against
the recorded seed identity, including rendering context. Git history or a
caller-supplied historical bundle can provide evidence; neither is mandatory
for inventory, and neither may be fetched automatically. An unavailable old seed
does not justify replacing a customized AGENTS file with the current template.

### Generation catalog and manifest evolution

Use an immutable catalog of template generations distributed with the
package. Each generation identifies its standard, profiles, rendering rules,
template contents, and SHA-256 content identity. Define a canonical UTF-8/LF
catalog representation for stable generation IDs while retaining raw-byte
evidence for repository preconditions and legacy seed verification.
Retain published generations;
changing template bytes creates a new generation even within Standard 0.1.
The ordinary setup API should record this provenance for new installations.
No server, organization ontology, or machine-specific checkout is required.

Use manifest schema 2, retaining `dev/agentic-context.yml` as the single
repository provenance owner. The new reader must support schema 1 explicitly and refuse unknown
future formats for application. Preserve legacy MD5 evidence as such; do not
relabel it as SHA-256 or assume an older validator understands a new manifest.

The new manifest needs target generation, deterministic rendering inputs
(including the repository name originally rendered), per-file upstream baseline
identity, and disposition: adopted, retained local variation, deferred, or
unassessed. Installation and subsequent update provenance must remain distinct.
Keep the verified upstream baseline separate from the accepted local candidate.
Do not stamp an entire repository as current after updating only some paths.

Catalog and provenance are comparison data, never a parallel specification or
authority over the maintained owner text. Successful generation alignment is
not scientific/code conformance. Future generation changes should explain
instruction changes so the owner can assess meaning as well as text.

### Boundaries and integration

- First delivery covers generation changes within supported Standard 0.1 and
  the existing base/r-package profiles. Unsupported standards, profile changes,
  old layouts, and missing baseline evidence receive useful findings and an
  explicit route to reconciliation; they are not silently converted.
- First delivery proposes safe replacements/creations and permits explicitly
  reviewed resolutions. It does not automatically merge customized prose,
  delete files, normalize a project's goals, or populate missing domain specs.
- Keep `use_agentic_context()` create-only. During implementation, distinguish
  legacy migration from generation updates in its guidance and help. Reuse
  proven inventory/path/hash facilities where their behavior meets this contract;
  do not assume the legacy migration applier supplies the required recovery.
- Keep optional spec-book presentation files, code/data, package dependencies,
  lockfiles, Git configuration, and external repositories outside the write set.
  Report affected derived documentation as needing refresh. Optional book-asset
  upgrades need their own accepted scope and provenance; they are not implied.

## Acceptance evidence and delivery sequence

| Lane | Evidence required |
| --- | --- |
| Deterministic software behavior | Execute planning/application/verification without an AI service, credentials, network access, or Codex CLI; support direct human review of candidate data; read-only planning; every classification above; schema-1 and unknown provenance; LF/CRLF handling; missing/ambiguous historical seed; stable generation IDs; repeatability; unresolved-conflict refusal; scoped dirty/untracked/index changes; stale/tampered plans; path escapes; injected write/validation failures; truthful partial status and provenance. |
| Human comprehension | In ordinary project use, the owner can explain what changes, why, which local rules survive, what remains unknown/deferred, and what approval authorizes. Record feedback separately from software results. |
| Agent behavior | When assessed, an agent follows the accepted scope, preserves local authority, reconciles affected routes/questions, and stops at unresolved meaning. Record observed behavior separately; passing software tests or a readable diff is not this evidence. |

Build and test the bounded planning/application capability
with normal deterministic fixtures. Then use this package's own scaffold for
the first reviewed update and fgstudio for active-project evidence, protecting its
ongoing work. Plan other explicitly selected repositories individually; no
workspace-wide application is preauthorized. A synthetic human/model trial is
not a prerequisite. Broader merge automation or structural migration can follow
only when demonstrated need justifies their additional scope.

Use the complete per-repository flow above, conservative reconciliation of
customized instructions, legacy-manifest support, and immutable provenance.
Further authoring-boundary exploration and book presentation do not block this
accepted implementation or silently expand its scope.

## Implementation and use

The public planning/application API and scoped recovery are in
[agentic-update.R](../../R/agentic-update.R); immutable catalog, UTF-8 hashing,
typed manifest parsing, and explicit provenance are in
[agentic-generations.R](../../R/agentic-generations.R). Setup/validation integrate
schema 2 in [agentic-context.R](../../R/agentic-context.R), retaining schema-1 input.
The [tests](../../tests/testthat/test-agentic-update.R) exercise update decisions,
unknown evidence, no-op repetition, scoped Git safety, and failure recovery.
Follow the [update workflow](../workflows/update-agentic-context.md) and
[user article](../../vignettes/scaffold-updates.Rmd). The exact data contracts
remain in [project schemas](../schemas/project-schemas.md).

New targets use an installed immutable generation catalog. Modified legacy
owners may still lack recoverable old text; caller-supplied verified historical
text or reviewed resolutions are required. The initial catalog does not invent
historical generations. Maintainers explicitly call the internal
`reproducibleai:::agentic_record_generation(path)` after reviewing package template
changes, then retain published snapshots. openssl and yaml are core dependencies
for standard SHA-256 and non-executing typed parsing; no AI client or Python
runtime is introduced.

Verification: the source archive and all eight vignettes build; package checking
finishes with status OK and 439 expectations pass without test warnings/skips.
The added updater cases cover read-only and repeatable plans, local variations,
collisions, missing/retired owners, legacy evidence and line endings, scoped
Git/index changes, altered plans, deferred decisions across generations,
immutable rendering data, staged validation, and injected recovery failures.
These are deterministic software results, not human/agent effectiveness trials.

Initial read-only plans on reproducibleai and fgstudio each inventoried 22
scaffold paths, with 7 and 14 review items respectively. Legacy customization
without verified old text was exposed as missing comparison evidence, not proof
that local instructions were obsolete. Review bundles remain outside the repos.

The maintainer approved reproducibleai's five narrow documentation merges and
schema-2 manifest migration in plan `e8eb0b77502e`. Application wrote exactly
those six approved files; all other pre-existing file bytes and the Git index
were unchanged. Validation passes with seven intentional local-variation
warnings, and re-planning preserves all 22 source paths. The manifest records
15 target-matching files and seven reviewed local variations against the verified
target generation; this establishes future baselines without reconstructing
unknown historical seed text.

fgstudio remains at read-only review, with no scaffold update applied and its
existing working changes untouched. Region-tagging design and spec-book
presentation improvements remain separately queued.
