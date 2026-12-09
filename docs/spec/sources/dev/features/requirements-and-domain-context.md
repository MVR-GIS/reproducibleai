# Requirements and domain context

- Status: requirements development remains core; specialized evidence/reference
  expansion is paused by maintainer on 2026-12-04;
  resume state in `dev/checkpoints/current/context-evidence-paused.md`.
  Completed: local guidance and migration
  verification implemented; regional-curve source example exercised;
  one independent fresh-context recovery review completed; opt-in offline
  evidence-link diagnostic implemented under ADR-0012
- Governing purpose: [project purpose and requirements](../goals/project-purpose.md)
- Governing decision: [ADR-0011](../decisions/adr-0011-requirements-and-source-traceability-pilot.md), within ADR-0006 and ADR-0010 boundaries

Current adoption priority is [invisible onboarding](invisible-onboarding.md).
The [governing project requirements](../goals/project-purpose.md#purpose) apply to
both features. Pausing evidence connectors/diagnostics does not pause the core
requirements-development purpose or permit implementation before document review.
The implemented evidence tooling remains available; a Zotero or ontology
integration is not a prerequisite for practitioners to get started.

## User outcome

A practitioner can explain an engineering problem in ordinary language, retain
the consequential expertise in the repository's existing artifacts, and give a
fresh repository-aware agent enough authoritative context to implement a bounded
change and verify its result. Specialized terms, assumptions, missing decisions,
and acceptance evidence are discoverable without replaying the conversation.

This outcome requires access to current repository evidence. A chat that sees
only the published site can contribute intent and alternatives, but cannot
establish the current implementation, unpublished decisions, or working state.

## Reconciliation with the implementation

| Requirement | Existing implementation and authority | Remaining gap / proposed disposition |
| --- | --- | --- |
| Durable institutional knowledge and session recovery | Standard 0.1 already routes `AGENTS.md` into goals, architecture, decisions, governance, workflows, schemas, features, and checkpoints. `use_agentic_context()` seeds these; ADR-0006 rejects transcript-based recovery. | Improve the contents of existing artifacts; do not introduce a second knowledge store. |
| Efficient, human- and machine-readable requirements | Markdown artifacts and conditional routes already implement the shared artifact set. `R/agentic-context.R` renders deterministic templates and preserves differing owned files. | Put task-specific detail behind routes. No fixed token saving or negligible maintenance cost has been demonstrated. |
| Tacit knowledge and natural consultation | ADR-0010, `human-agent-decision-governance.md`, and `investigate-decide-implement.md` already require early human consultation and proportional investigation. ADR-0009 is superseded. | Add a small, example-driven readiness review to that workflow, initially in this repository. The package has no conversation listener or elicitation engine. |
| Preconditions, invariants, and failure behavior | Feature invariants, schema contracts, and package tests already express these, including non-overwrite and migration safety. | Make coverage explicit for each selected change, using the artifact that owns its meaning. Avoid a mandatory parallel requirements registry. |
| Authority and assumptions | Current governance distinguishes verified, inferred, proposed, and unknown claims and preserves accountable human judgment. ADRs record consequential decisions. | Record an assumption's scope, authority or owner, and condition for revisiting it when consequential; do not turn every statement into a classified record. |
| Lightweight domain ontology modules | `dev/schemas/` already owns exact meanings, types, units, and invariants. The scoped manual module/parent convention is now exercised in `dev/schemas/context-evidence.md`; no automatic parent resolver or semantic ontology validator is implemented. | Keep organizational terms repository-owned; actual parent-policy alignment and connectors remain deferred. |
| Executable acceptance examples | `tests/testthat/` already tests behavior. Routing questions, human review, injected execution, scoring, and reports are implemented separately. | Link requirements to representative existing tests and add behavioral tests only for actual new behavior. Routing scores are not scientific correctness or requirement-completeness proofs. |
| Traceability and drift | Seed MD5 hashes yield `repository_owned_change` warnings. Derived routing questions carry source hashes; review import protects locked provenance against the supplied benchmark. | These do not establish code/document consistency or compare a reviewed benchmark with all current sources. Start with explicit links and review; consider narrowly scoped offline checks after a pilot. |
| Reuse across repositories | Installed templates contain base and R-package profiles. The lean human-collaboration policy and investigation workflow are local maintained guidance, not installed template capabilities. | Prove a local addition before deciding whether to distribute it. Existing owned files must remain protected. |

Implementation evidence: `R/agentic-context.R`,
`R/agentic-routing-derive.R`, `R/agentic-routing-review.R`,
`R/agentic-routing-fixtures.R`, `tests/testthat/test-agentic-context.R`,
`tests/testthat/test-agentic-routing.R`, and
`inst/agentic-routing/1/derivation-rules.json`.

## Drift detection and resolution

**Confirmed core requirement, 2026-12-04:** package tooling must help detect and
resolve drift so the accepted written specification continues to govern the
work. This requirement remains active while specialized citation/ontology
integration is paused. It is not satisfied by creating documentation or warning
that a file changed.

### Current capability and gap

- Scaffold validation detects selected structural problems and changes from
  seeded bytes (`repository_owned_change`). A legitimate repository-owned edit
  is not necessarily drift from the project's accepted specification.
- `check_context_evidence()` checks declared links, local checksums, bounded
  citation metadata, and declared review status. Its source explicitly excludes
  prose interpretation, source-support judgments, and undeclared-claim coverage.
  Matching checksums do not establish spec/code agreement.
- Routing derivation/review retains selected source provenance; it does not
  provide continuous conformance review across all current project artifacts.
- There is no implemented general spec-to-code reconciliation capability.
  Existing diagnostic success cannot certify requirements completeness,
  semantic consistency, human acceptance, or resolution of the failed pilot.

### Draft operational requirements for review

These elaborate the confirmed goal; detector scope, representation, API, and
implementation sequence are not yet accepted designs.

1. **Detect in both directions.** Help find affected implementation when an
   accepted requirement changes, and identify potentially unsupported behavior
   when code/data change. Also support review of narrower workflows against
   governing goals; disagreement among written artifacts can cause execution
   drift before code changes. Changed external authority can reopen a claim's
   review, without assuming live reference/ontology connectors.
2. **Make the evidence inspectable.** Relate a finding to the owning written
   requirement and compared revisions, affected artifacts and verification,
   observed change or contradiction, and remaining uncertainty. Distinguish
   confirmed mismatch, a review trigger, and scope not assessed. Missing links
   or baselines must not produce a false clean result.
3. **Support resolution, not just warning counts.** Help the expert/agent locate
   the governing requirement, assess impact, identify needed decisions, and
   establish a scoped reconciliation action with acceptance evidence. Use the
   existing owning artifacts; do not duplicate requirements in a new registry.
4. **Preserve specification authority.** For a valid accepted spec, bring the
   affected code, data, tests, workflows, or derived documentation into line.
   If new evidence shows the spec itself needs correction, obtain expert review
   of that amendment first. Do not change intent, baseline hashes, or acceptance
   criteria merely to clear findings or bless existing code.
5. **Verify closure and preserve unresolved work.** Reassess the affected scope
   against the accepted current spec and its acceptance criteria. Retain the
   reason and verification for resolved discrepancies in the owning artifacts;
   keep outstanding/deferred mismatches explicit. An acknowledged warning or
   successful rerun after refreshing a checksum does not by itself prove closure.
6. **Keep execution delegated and claims bounded.** Deterministic package checks
   can establish structural/change facts; semantic judgments may require the
   existing agent platform and expert review. Tooling must make those limits and
   coverage visible. It must support a useful resolution process without an
   automatic semantic rewrite, new agent runtime, or mandatory live service.

### Draft acceptance scenarios

| Scenario | Required outcome |
| --- | --- |
| An accepted unit requirement changes while the linked formula and tests retain old units. | Identify affected implementation and verification for reconciliation; keep the mismatch open until the revised requirement is met and verified. |
| Code changes while the spec remains unchanged. | Surface the affected requirement and evidence for deciding whether the change conforms; do not automatically rewrite the spec to match code. |
| A workflow permits implementation before documentation review, contrary to the governing purpose. | The review process exposes the conflict with references to both authorities even if Markdown structure validates. An agent/expert semantic review is distinct from deterministic detection. |
| A local source changes only in line endings. | Report the actual change signal without claiming a scientific contradiction; scoped review can establish that no semantic reconciliation is needed. |
| Links or review baselines are absent. | Report the unassessed scope rather than claiming absence of drift. |
| A mismatch is deferred or a checksum refreshed without adjudication. | Preserve unresolved status; do not declare spec conformance. |

The bounded proposal below awaits requirements/design acceptance before any
checker or API implementation. The requirements-first onboarding pilot and
drift tooling remain distinct; this draft does not authorize RegionalCurve edits.

### Draft first tooling increment: linked change review

**Status: requirements and design proposed for maintainer review, 2026-12-09;
not accepted or implemented.** This is an optional diagnostic supporting the
existing reconciliation workflow. It introduces no mandatory agent-loop step,
new approval gate, AI dependency, or automatic fix.

**Outcome.** Given selected links between written requirements/claims and their
local implementation or verification artifacts, show which relationships need
review because either side changed since a caller-selected Git revision. A
changed requirement with unchanged code/tests is a useful review trigger; it
does not by itself prove that the code needs changing. A comment-only code edit
can also trigger review without indicating scientific disagreement.

**Why this adds value.** `check_context_evidence()` checks declared source
checksums and metadata; it does not compare changes in both the owning written
requirement and its linked artifacts. `check_spec_book()` checks derived output
freshness, and the updater compares framework seeds. This increment groups
project-change observations around their declared owners, making impact review
actionable without attempting general semantic conformance or a second registry.

#### Proposed requirements

1. Accept an ordinary data frame using the existing `claim_id`, `claim_path`,
   `source_kind`, and `source` columns. Each row declares one owner/artifact link;
   an artifact can be code, a test, or another contract. Reuse existing selected
   evidence records when useful. No persistent CSV, complete evidence ledger,
   Markdown tags, or reference-manager setup is required. Associations and
   their completeness are caller-declared, not inferred from prose.
2. Require a comparison Git revision and resolve it once to an immutable commit
   ID. Compare the selected baseline files with current on-disk files, including
   selected modified/untracked files. Record the actual comparison scope. The
   revision is a comparison baseline, not proof of human acceptance. The Git
   index is not a separate comparison target in this first increment.
3. For each local link, distinguish unchanged, changed, added, removed/missing,
   and unassessed owner/artifact states. Any observed change or missing declared
   file requires review of that relationship. Both sides changing does not
   establish reconciliation. A declared `reviewed` citation status must not
   clear a new change observation.
4. Return explicit unknown scope: external sources remain unchecked; unsupported
   content and undeclared relationships remain unassessed. Empty input reports
   unknown coverage. An unchanged pair means only no change observed within this
   comparison, never that the requirement is complete or satisfied.
5. Read only. Do not edit requirements, implementation, metadata, baselines,
   manifests, staging, branches, or files; do not run source code, model calls,
   renderers, Git hooks, external diff/text-conversion programs, or network
   requests. Git is a documented optional prerequisite for this diagnostic,
   not a new prerequisite for ordinary package/scaffold/book use.
6. Keep resolution in the existing owning artifacts and
   [consistency workflow](../workflows/maintain-specification-consistency.md).
   Review evidence/meaning, implement under existing authority, and verify the
   scoped outcome. Rerunning the report or choosing a newer baseline does not
   certify closure. No workflow behavior or automatic execution changes here.

#### Proposed interface and comparison design

Illustrative API, subject to this design review:

```r
links <- subset(evidence, claim_id == "migration-source-safety")
check_spec_changes(links, path = ".", baseline = "4b50be4")
```

The first exercise can reuse this repository's existing selected migration links;
the example is not an instruction to create a ledger in every project.
Implementation would live in a focused R module and use existing safe-path and
canonical-text helpers where their contracts fit. No new core dependency is
expected; use the existing Git/JSON/hash facilities as appropriate.

Preflight validates the input, repository, baseline, and root-relative paths.
Reject traversal, escaping links, invalid revisions, and ambiguous/unsafe paths
without reading outside the selected repository. Read baseline objects and
current files without modifying the index or fetching missing objects. Fail with
a clear prerequisite error when Git/repository/baseline evidence is unavailable.

Bound the initial comparison to UTF-8 text, normalizing CRLF/LF consistently
and preserving other text changes. Record this normalization. Binary/non-UTF-8
content is unassessed in this first version. This differs deliberately from the
existing evidence checker's exact-byte MD5 comparison; report which baseline
and comparison rule produced each observation.

Return a list with comparison scope, per-link records, and attributed findings.
Records retain row/claim identity, owner/source paths, both change states, and
`review_required`, `no_change_observed`, or `unassessed` review state. An observed
change can require review while a linked external/binary source stays unassessed.
Findings explain the observed change and remaining uncertainty with direct owner
and artifact paths. Return no aggregate conformance/completeness pass flag and
no automatically generated requirement or implementation recommendation.

#### Acceptance scenarios and delivery boundary

| Case | Required observation/outcome |
| --- | --- |
| Selected owner changes; linked code and tests do not. | Identify the owner change and affected declared links for impact review; do not assert the implementation is wrong. |
| Linked code changes; owner does not. | Attribute the change to its declared owner for conformance/amendment review. |
| Both sides change, or an old record says reviewed. | Keep the changed relationship review-required; do not infer closure. |
| Both sides are unchanged. | Report no change observed for that pair, with semantic and undeclared coverage still unassessed. |
| A local file is added, removed, or missing. | Retain the link and precise presence/change facts; do not silently drop it. |
| Only CRLF/LF differs; or a source is binary/external. | Honor the declared text normalization; preserve unsupported/external assessment limits instead of reporting a contradiction or a pass. |
| Baseline/path is invalid or an input changes during observation. | Fail or report an incomplete/unassessed comparison; preserve all project bytes and Git staging. |

After acceptance, implement only this read-only increment with meaningful
temporary-fixture regressions and one opt-in exercise on the existing local
links. Check read-only behavior and failure cases, and review whether the report
actually helps locate the next decision. That is software and maintainer-use
evidence, not an agent-effectiveness trial. No synthetic human study, live AI run,
semantic judge, call graph, new mandatory artifact, or automatic reconciliation
engine is part of the proposed first delivery.

## Accepted first increment

Use a manual, repository-local pilot to discover the smallest useful convention.
The agent platform conducts the conversation and implementation. The R package
continues to provide deterministic context tooling and optional, separate
routing evaluation.

### Readiness questions

For a bounded change, review the following against existing evidence. Ask only
the one or two missing questions that affect the next action; do not present a
form or require the practitioner to learn process terminology.

- What should happen, for whom, and within which scope?
- Which meanings, units, authorities, and invariants constrain that result?
- What should happen when inputs are missing, invalid, or outside the scope?
- Which concrete example or property would demonstrate an acceptable result?
- Which consequential choice is unresolved, and who can resolve it?

Record the answers in the existing owning feature, schema, decision, or workflow.
Reference shared definitions instead of copying them. Preserve the substantive
meaning and rationale; do not make a transcript the standing specification.

Readiness is scoped human/agent review of a particular change: known constraints,
resolvable implementation choices, and observable acceptance evidence. Unknown
consequential requirements remain explicit. An empty field or an outstanding
decision must never be converted to an assumed scientific rule. Routine
implementation can proceed where accepted, documented contracts already suffice
and the task authorizes implementation. A requirements-development pilot must
first produce and present governing documents; legacy code does not fill that role.

### Domain vocabulary convention to pilot

Use an ordinary Markdown section in an existing schema, or a purpose-named file
under `dev/schemas/` if terms are shared across several features. Route it only
for relevant tasks. Each necessary term should identify:

- the canonical term and its meaning within this repository's scope;
- units, representation, or aliases where relevant;
- an authority/reference or accountable local decision;
- a parent vocabulary identifier and version/reference when actually known;
- important ambiguities or misleading interpretations, when observed.

An unavailable parent definition stays unresolved; the agent must not invent
an organizational identifier or claim equivalence. A local working definition
can be proposed with its owner and scope. No external service or vocabulary
download is needed to read local context. The local pilot convention is maintained
in [context evidence](../schemas/context-evidence.md); it does not add a required
Standard 0.1 schema, profile, directory, or manifest field.

### Traceability and acceptance pilot

Use existing migration safety as a bounded first example, so the review has
real code and tests without introducing new domain assertions:

1. Follow the current route to `agentic-context-standard.md`, relevant schema
   contracts, `apply_agentic_context_migration()`, and its tests.
2. Map the requirement that untracked/modified sources are preserved to the
   implementation and existing tests; record any missing coverage honestly.
3. Capture only terms that cause an actual ambiguity, such as a source hash's
   role in detecting changes rather than establishing scientific authority.
4. Have a fresh session identify the governing constraint, failure behavior,
   verification evidence, and any open decision from repository context.
5. Record missed information and unnecessary consultation in the owning
   artifacts. Keep only conventions that resolve an observed gap.

This example can establish usability of the convention; it cannot validate a
USACE domain ontology. A later domain example needs practitioner-provided terms
and authority. No live evaluation runs are authorized by this proposal.

## Implementation sequence and acceptance

1. **Review this specification (complete for the local pilot).** The maintainer
   accepted the pilot and added organization-neutral ontology alignment and
   authoritative source traceability as explicit goals. ADR-0011 records the
   boundary; it does not approve every later automation candidate.
2. **Pilot in maintained local artifacts.** Extend the existing investigation
   workflow with the bounded readiness review and link the selected feature,
   schema, code, and tests. Acceptance: a fresh session can recover scope,
   authority, failure behavior, and acceptance evidence without the handoff or
   an earlier conversation, and asks only material unresolved questions.
3. **Review the observed gaps.** Decide which conventions earned their cost.
   Acceptance: concrete missed requirements, ambiguities, or broken references
   justify each retained addition; no transcript, duplicated rule set, or new
   execution framework is required.
4. **Focused offline diagnostic implemented.** `check_context_evidence()` checks
   declared local paths and optional MD5 baselines and reports missing metadata
   or unresolved reviews. External sources remain unchecked. The exact optional
   data-frame/output contract is in `dev/schemas/context-evidence.md`; ADR-0012
   records the evidence for this scope. Duplicate ontology-term checks were not
   added because these examples do not justify a term-identifier registry.
5. **Optional package distribution.** Code, standard tests, function help,
   README, and the existing vignette carry the additive API. No dependency,
   scaffold, manifest, or Standard 0.1 change is required. Required scaffold
   changes remain a separate reviewed version/adoption decision.

Do not reuse the seeded-file manifest as a requirements database or change
`validate_agentic_context()` so structural validity implies semantic readiness.
The offline API reuses the level/code/path/message convention with row and claim
attribution, and returns no overall scientific-validity/completeness flag.

## Boundaries and remaining decisions

- A static check can detect a missing declared path or changed recorded hash;
  it cannot infer that arbitrary code fulfills natural-language requirements,
  prove completeness, or certify scientific correctness.
- Existing derivation rules select artifacts by path and heading and do not
  filter feature proposal status. Human review must exclude proposed content
  from questions about implemented behavior. Do not rerun or silently alter a
  frozen baseline to incorporate this proposal.
- The separate telemetry handoff does not define prerequisites for this work.
  Routing experiments remain paused under their existing checkpoint.
- No chat interception, autonomous scientific approval, heavyweight ontology
  framework, model-provider integration, repository synchronization service,
  or additional package dependency is proposed for the first increment.
- Promotion into reusable scaffolding and any semantic diagnostic require
  subsequent evidence and review under ADR-0010. The local pilot is authorized;
  generalization follows observed use.

## Organization ontology alignment

The framework must support repository-curated modular ontologies, with optional
parent vocabularies and policy references configured by each adopting repository.
The local conventions in [context evidence](../schemas/context-evidence.md)
separate reviewed parent snapshots, local mappings, and upstream promotion.
Review cadence/trigger and responsible roles are organization/repository choices.
Neither Git remotes nor mirroring are necessary to establish semantic alignment.

### USACE example: inspected evidence and limits

The workspace includes `usace-ukg-ontologies`, inspected at commit
`94e9ee04c2544b8e9d4a9ef396437cb94de6f38a`; `VERSION` records `2.0.0`.
This pins the local evidence examined, not a claim that it is the latest remote
version or the final organization-wide governance policy.

- [Contribution procedure at the inspected revision](https://github.com/cwbi-apps/usace-ukg-ontologies/blob/94e9ee04c2544b8e9d4a9ef396437cb94de6f38a/CONTRIBUTING.md): validation, conflict checking, metadata, peer review, approved promotion, registration, and versioning provide an example upstream contribution process. Preserve its TopBraid directory structure.
- [Manifest at the inspected revision](https://github.com/cwbi-apps/usace-ukg-ontologies/blob/94e9ee04c2544b8e9d4a9ef396437cb94de6f38a/MANIFEST.md): file, prefix, and namespace inventory provides parent identifiers to review; it does not define a complete module synchronization policy.
- [Governance ontology at the inspected revision](https://github.com/cwbi-apps/usace-ukg-ontologies/blob/94e9ee04c2544b8e9d4a9ef396437cb94de6f38a/TBWorkspace/USACE-KG/domain-specific/ontologies/governance.ttl): `gov:ProvenanceRecord` describes derivation from a source; validity time and recorded time are distinct. Its `owl:versionInfo` is `v0.1`, distinct from the repository's version. Its `owl:versionIRI` repeats the ontology IRI, so the IRI alone does not pin the inspected bytes.
- [Governance shapes at the inspected revision](https://github.com/cwbi-apps/usace-ukg-ontologies/blob/94e9ee04c2544b8e9d4a9ef396437cb94de6f38a/TBWorkspace/USACE-KG/domain-specific/ontologies/governance-shapes.ttl): `ProvenanceRecordShape` requires at least one IRI-valued `prov:entity`. These are data-validation constraints, not the complete organizational approval or synchronization policy.

The pilot can relate a local claim/source relationship to the parent's provenance
concept as a candidate mapping. It does not assert OWL equivalence, export RDF,
modify the parent repository, or claim organizational approval. A concrete USACE
domain module still needs domain-owner review and the applicable emerging policy.
USACE-specific references above are example evidence, not generic scaffold defaults.

## Source traceability priority

Claim-to-source traceability is a core outcome alongside session recovery and
domain context. Establish source identity, precise locator, edition/revision,
applicability, and links to implementation/tests during this pilot. Do not defer
that information model until reference-manager integration exists.

1. **Now:** exercise claim-level sources and a local vocabulary in migration
   safety; retain scientific formula/units/source requirements in the convention.
2. **Domain example exercised:** the maintainer selected a regional-curve
   equation. The [worked example](regional-curve-source-traceability.md) connects
   Robinson2013 to the equation, units, coefficient data, implementation, and
   explicit arithmetic checks. A real Zotero library/export has not been supplied.
   One independent fresh-context recovery review is also complete, as recorded
   below; it is separate from the domain example's source/arithmetic verification.
3. **Focused checks implemented:** exercise the opt-in offline diagnostic with
   selected real claim/source links. Citation presence alone cannot establish
   support for a scientific claim. Do not broaden coverage based on undeclared
   assumptions or turn an existing discrepancy into an automatic correction.
4. **Later:** evaluate optional reference-manager adapters (including Zotero) and
   parent-ontology change comparison. Specify access, format, review, licensing,
   and failure behavior before implementing connectors or periodic automation.

The first file-based bibliography exercise now uses the existing RegionalCurve
BibTeX source, standard Pandoc conversion to CSL JSON, and explicit reference-key
matching with ordinary R. The same record supports two separately reviewed
claims; absent DOI/URL metadata and changed capitalization remain observable.
The existing reviewed DOI is not overwritten. See the
[worked example](regional-curve-source-traceability.md#bibliographic-interchange-exercise).
A live Zotero or true exported-library pilot awaits the selected group/library
or export and its intended access scope. No account or missing organization
policy is inferred merely to continue implementation.

## Repository adoption

This repository maintains a small set of explicit links in
`dev/governance/context-evidence.csv`. The
[review workflow](../workflows/check-context-evidence.md) uses standard CSV and R
facilities, keeps checksum updates deliberate, and distinguishes errors,
review warnings, and external-unchecked information. It adds no wrapper or
automatic CI/live-source execution. The corpus covers selected migration,
diagnostic, regional-curve, and parent-ontology claims, not every claim here.
The maintained ten-link sample yields six matching local checksums and four
externally unchecked sources, with no errors. Its expected review warnings are
one disputed drainage-range claim and one pending parent mapping. The explicit
adoption run verified that neither the sources nor the CSV changed during the
diagnostic. Baseline hashes describe reviewed working-tree bytes, including
line endings, rather than a cross-platform semantic digest.

The local evidence vocabulary is also an explicitly scoped module with an
optional, pinned USACE example parent binding in
[context evidence](../schemas/context-evidence.md#curated-pilot-module-and-optional-parent-profile).
The proposed claim-link/provenance mapping remains pending. No new parent
snapshot, recurring schedule, complete organization policy, or formal semantic
equivalence is assumed.

A bounded follow-up by the authorized reviewer found that external identifier
screening was too weak for its documented syntax-checking claim. Regression
tests reproduced malformed HTTP/DOI/URN acceptance; scheme-specific structural
checks and precise conformance limits now address that finding. The reviewer
inspected the fix and found the reported mismatch addressed, without running
the new tests independently. Source resolution remains explicitly unchecked.

This ordering captures evidence now while allowing more than one citation manager
or organization. It does not make telemetry experiments a prerequisite.

## Local pilot evidence and next review

- The investigation workflow now uses bounded readiness questions and precise
  claim/source links. `dev/schemas/context-evidence.md` owns shared local terms,
  citation conventions, and manual parent-alignment procedure.
- [Migration safety](agentic-context-standard.md#migration-safety-claims-and-verification)
  links five claims to accepted contracts, implementation symbols, and named
  tests. The exercise exposed two missing changed-source regression cases;
  both are now covered without changing production R behavior.
- The pilot distinguishes governing decisions, implemented behavior, tests,
  source hashes, and ontology definitions rather than treating them as equivalent
  kinds of truth. No public API, dependency, template, or structural-validator
  change was needed. A narrowly scoped migration-preflight fix followed the
  independent review's concrete safety finding.
- [Regional-curve source traceability](regional-curve-source-traceability.md)
  exercises the source convention against an actual publication and a pinned
  implementation. Equation coefficients agree; recorded drainage-range metadata
  conflicts with a listed study-site value and remains unresolved. The convention
  now explicitly requires claim-specific review and retention of both sides of
  such discrepancies. No RegionalCurve data or behavior was changed.
- On 2026-12-04 the maintainer explicitly authorized a fresh subagent. With no
  inherited chat history, it started at the workspace/repository `AGENTS.md` for
  "assess migration source-change safety", then followed workflow, feature, ADR,
  schema, implementation, and test routes. It was instructed to exclude
  checkpoints and this pilot specification. It recovered scope, authority,
  failure behavior, verification, and limits without the handoff and observed
  all 50 then-current focused expectations passing.
- Recovery succeeded, but review found a real safety gap: application retained
  planning-time Git eligibility. A failing temporary-fixture regression confirmed
  the issue for both remove and move sources after `git rm --cached`; application
  now refreshes eligibility. An additional regression covers index-only changes
  with unchanged source bytes. The focused suite now passes 70 expectations.
  The same reviewer inspected the corrective diff and found both original
  findings addressed within the clarified preflight/reporting contract, without
  independently rerunning the post-fix tests. The full suite passes 184
  expectations in the implementation session.
- The reviewer also exposed overbroad report wording. Current feature/schema,
  architecture, and README now state that reporting follows successful final
  validation; partial failures need not produce a report or rollback. Concurrent
  edits after preflight remain outside the guarantee.
- This is one qualitative recovery observation plus a targeted safety review,
  not a statistical routing benchmark, blinded experiment, or proof of general
  recovery effectiveness. Existing paused evaluation permissions are unchanged.
- The additive offline diagnostic is implemented with deterministic temporary
  fixtures for missing files/metadata, unchanged/changed source bytes, disputed
  external links, and paths or resolved directory links outside the selected
  root. The selected real pilot links were also exercised with expected
  `present_unhashed`, `external_unchecked`, and `review_disputed` outcomes.
  No source metadata or checksum baseline was silently rewritten. The full
  package suite passes 260 expectations; a source build with vignettes and
  `R CMD check --no-manual --no-build-vignettes` complete with status OK.
