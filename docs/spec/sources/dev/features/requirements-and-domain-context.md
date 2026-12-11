# Requirements and domain context

- Status: requirements development remains core; specialized evidence/reference
  expansion is paused by maintainer on 2026-12-04;
  resume state in `dev/checkpoints/current/context-evidence-paused.md`.
  Completed: local guidance and migration
  verification implemented; regional-curve source example exercised;
  one independent fresh-context recovery review completed; opt-in offline
  evidence-link diagnostic implemented under ADR-0012; lightweight agent-driven
  drift review accepted below; bespoke drift-checker development stopped
- Governing purpose: [project purpose and requirements](../goals/project-purpose.md)
- Governing decision: [ADR-0011](../decisions/adr-0011-requirements-and-source-traceability-pilot.md), within ADR-0006 and ADR-0010 boundaries

Requirements development remains central; the [current plan](../goals/project-plan.md)
records the completed [onboarding](invisible-onboarding.md) improvements and
ordinary-project adoption priorities.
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
| Traceability and drift | Existing agent/human review assesses requirements against implementation and verification. Optional scaffold/evidence/book checks supply bounded structural, source, or freshness facts. | Keep consequential findings and uncertainty inspectable in the existing owners. Bespoke drift-checker development is stopped; semantic agreement and completeness cannot be inferred from hashes or passing tests. |
| Reuse across repositories | Installed templates contain base and R-package profiles. The lean human-collaboration policy and investigation workflow are local maintained guidance, not installed template capabilities. | Prove a local addition before deciding whether to distribute it. Existing owned files must remain protected. |

Implementation evidence: `R/agentic-context.R`,
`R/agentic-routing-derive.R`, `R/agentic-routing-review.R`,
`R/agentic-routing-fixtures.R`, `tests/testthat/test-agentic-context.R`,
`tests/testthat/test-agentic-routing.R`, and
`inst/agentic-routing/1/derivation-rules.json`.

## Drift detection and resolution

**Accepted direction, 2026-12-09: lightweight agent-driven review.** Keeping the
accepted written specification and implementation aligned remains a core goal.
Review is performed by the existing repository-aware agent or a human, using
ordinary repository evidence and existing tools. Bespoke drift-checking machinery
is stopped; there is no active implementation backlog for a separate detector.

Drift checking and prevention remain active core goals. The first whole-file
experiment was an inefficient approach to them; retiring that mechanism does
not retire the goals. The existing consistency loop acts when accepted intent
or implementation changes: recover the governing requirement, assess affected
artifacts, and verify scoped alignment before completion. This preventive
emphasis uses the current workflow and adds no routine gate. Further refinement
should follow useful findings or missed obligations in ordinary project work.

### Required outcomes and boundaries

- Review a bounded feature or question against its accepted requirements,
  implementation, tests, workflows, and relevant authorities. Follow meaning
  and consequence; a changed file alone is not a discrepancy, and unchanged
  files can still contain an existing mismatch. No link ledger is prerequisite.
- Present consequential cases with the governing requirement, observed behavior,
  precise evidence, consequence, uncertainty, recommended disposition, and any
  specific expert decision needed. A compact table is useful when several cases
  need comparison; no mandatory report schema or permanent registry is introduced.
- Distinguish supported discrepancies, unresolved questions, consistent changes,
  and unassessed scope. Summarize routine aligned changes without sending each
  one to the expert for adjudication. Finding no discrepancy is a valid outcome.
- Reconcile under the existing authority and
  [consistency workflow](../workflows/maintain-specification-consistency.md).
  Bring implementation into line with an accepted requirement; obtain expert
  review before materially changing the specification. Preserve open mismatches
  and verify the scoped resolution. A read-only review does not authorize edits.
- Delegate investigative methods to the agent platform. Define outcomes,
  authority, evidence, and stopping boundaries without prescribing its reasoning
  algorithm, creating an orchestration layer, or adding a routine approval gate.
  An agent is useful, not required; core R functions remain AI-service independent.
- Keep review proportional to consequence. Existing Git, package tests, scaffold
  validation, evidence diagnostics, and book freshness checks supply bounded
  facts. They do not establish semantic agreement, scientific validity, or complete
  coverage. Human comprehension and observed agent behavior remain separate
  evidence, and model review remains fallible.

### Prototype findings and disposition

The maintainer accepted the end-to-end read-only review as grounds for simplifying
this approach. It reviewed migration safety against the owning feature, ADR-0006,
schema, code, help, and tests using the existing agent environment.

| Case | Evidence and assessment | Disposition |
| --- | --- | --- |
| Planning can refresh Git's index cache despite the read-only promise. | A timestamp-only fixture preserved source bytes and filenames while planning changed index bytes. The existing filename-inventory test missed the side effect. | Corrected and verified; evidence belongs to the [migration owner](agentic-context-standard.md#migration-safety-claims-and-verification). |
| A destructive source becomes untracked after planning. | Replaying the known historical application function from `4d8c4bb` with current fixture/planning helpers reproduced removal/move; current code refused both and preserved the source. | Already resolved. Keep the existing preflight checks and regressions. The known replay is not independent discovery evidence. |
| Explanatory text changes in the requirement document and function help. | The migration-safety obligation and executable R expressions were unchanged. | Consistent maintenance; no reconciliation or expert decision needed. |

The read-only prototype preserved 567 tracked/untracked repository files, Git
index, refs, branch, and status. Its current feature suite passed 70 expectations.
These are bounded repository-review and software observations, not a demonstration
that new instructions outperform native agent review or guarantee scientific
conformance. Ordinary project use is the appropriate source of further feedback.

### Retired experiment and current capability

The dedicated real-project follow-up is also **closed by the maintainer,
2026-12-11**. The fgstudio western-junction qualification produced useful local
measurements about a known Hydro-source question, but did not demonstrate more
efficient discovery of specification drift. It was an indirect test and did not
justify its development cost. Domain findings remain in fgstudio's own record;
their source-authority decision is separate. No additional report or follow-on
pilot is planned. Ordinary development retains the existing consistency
obligations; a concrete missed requirement or contradictory instruction, rather
than another invented trial, should justify any future guidance correction.

The uncommitted `check_spec_changes()` experiment is retired. Whole-file change
flags added review noise without establishing a meaningful discrepancy; passing
its tests did not justify the review burden. Its source prototype is preserved
outside the package for recovery, not offered as a package API or prerequisite.
Do not continue this machinery or replace it with a new detector, mandatory
ledger, model client, or elaborate prompt framework.

The existing `check_context_evidence()` diagnostic, scaffold updater/validator,
book freshness checks, and routing evaluation retain their original bounded
purposes. They remain useful optional evidence facilities. Native agent/human
review supplies semantic interpretation; it introduces no package AI dependency.
The framework earns its place by preserving expert intent and making substantive
findings reviewable, rather than by duplicating capabilities of the agent platform.

## Accepted requirements and domain-context pilot

The following conventions and evidence describe the earlier accepted pilot.
Specialized expansion remains paused; this is not an instruction to resume trials.
The [current plan](../goals/project-plan.md) owns priorities, and the accepted
lightweight drift-review direction above governs specification consistency work.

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

## Pilot implementation sequence and acceptance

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
- Further promotion of specialized pilot conventions into reusable scaffolding
  requires evidence and review under ADR-0010. No dedicated semantic diagnostic
  is planned; use the accepted lightweight review direction above.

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
