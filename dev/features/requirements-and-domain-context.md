# Requirements and domain context

- Status: accepted for repository-local pilot; local guidance and migration
  verification implemented, independent fresh-session review still pending
- Input: `../checkpoints/current/brainstorming-handoff.md`
- Governing decision: [ADR-0011](../decisions/adr-0011-requirements-and-source-traceability-pilot.md), within ADR-0006 and ADR-0010 boundaries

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

| Handoff concern | Existing implementation and authority | Remaining gap / proposed disposition |
| --- | --- | --- |
| Durable institutional knowledge and session recovery | Standard 0.1 already routes `AGENTS.md` into goals, architecture, decisions, governance, workflows, schemas, features, and checkpoints. `use_agentic_context()` seeds these; ADR-0006 rejects transcript-based recovery. | Improve the contents of existing artifacts; do not introduce a second knowledge store. |
| Efficient, human- and machine-readable requirements | Markdown artifacts and conditional routes already implement the shared artifact set. `R/agentic-context.R` renders deterministic templates and preserves differing owned files. | Put task-specific detail behind routes. No fixed token saving or negligible maintenance cost has been demonstrated. |
| Tacit knowledge and natural consultation | ADR-0010, `human-agent-decision-governance.md`, and `investigate-decide-implement.md` already require early human consultation and proportional investigation. ADR-0009 is superseded. | Add a small, example-driven readiness review to that workflow, initially in this repository. The package has no conversation listener or elicitation engine. |
| Preconditions, invariants, and failure behavior | Feature invariants, schema contracts, and package tests already express these, including non-overwrite and migration safety. | Make coverage explicit for each selected change, using the artifact that owns its meaning. Avoid a mandatory parallel requirements registry. |
| Authority and assumptions | Current governance distinguishes verified, inferred, proposed, and unknown claims and preserves accountable human judgment. ADRs record consequential decisions. | Record an assumption's scope, authority or owner, and condition for revisiting it when consequential; do not turn every statement into a classified record. |
| Lightweight domain ontology modules | `dev/schemas/` already owns exact meanings, types, units, and invariants. There is no implemented vocabulary-module format, parent-ontology resolver, or ontology validator. | Pilot a linked domain-vocabulary section or file under `dev/schemas/`; keep organizational terms repository-owned. |
| Executable acceptance examples | `tests/testthat/` already tests behavior. Routing questions, human review, injected execution, scoring, and reports are implemented separately. | Link requirements to representative existing tests and add behavioral tests only for actual new behavior. Routing scores are not scientific correctness or requirement-completeness proofs. |
| Traceability and drift | Seed MD5 hashes yield `repository_owned_change` warnings. Derived routing questions carry source hashes; review import protects locked provenance against the supplied benchmark. | These do not establish code/document consistency or compare a reviewed benchmark with all current sources. Start with explicit links and review; consider narrowly scoped offline checks after a pilot. |
| Reuse across repositories | Installed templates contain base and R-package profiles. The lean human-collaboration policy and investigation workflow are local maintained guidance, not installed template capabilities. | Prove a local addition before deciding whether to distribute it. Existing owned files must remain protected. |

Implementation evidence: `R/agentic-context.R`,
`R/agentic-routing-derive.R`, `R/agentic-routing-review.R`,
`R/agentic-routing-fixtures.R`, `tests/testthat/test-agentic-context.R`,
`tests/testthat/test-agentic-routing.R`, and
`inst/agentic-routing/1/derivation-rules.json`.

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
implementation can proceed where established contracts already suffice.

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
4. **Specify a narrow offline diagnostic only if justified.** Candidate checks
   are existence of explicitly declared local evidence paths, duplicate term
   identifiers if identifiers prove useful, and changes to explicitly recorded
   evidence hashes. Report a changed source as a review signal. Missing metadata
   is unknown coverage, not success. Acceptance includes deterministic positive
   and negative fixtures and preservation of all input files.
5. **Consider package distribution separately.** Before implementation, settle
   the minimal input/output contract, the limits of any new check, and the
   distribution/versioning decision. Add code, tests, help, and documentation
   together. Required scaffold changes need a reviewed standard-version and
   customization-preserving adoption decision; optional guidance is assessed
   on its actual compatibility impact.

No proposed function name or serialized schema is reserved yet. Do not reuse
the seeded-file manifest as a requirements database or change
`validate_agentic_context()` so structural validity implies semantic readiness.
If a diagnostic is justified, evaluate its own contract while reusing the
existing `level`, `code`, `path`, and `message` finding convention where suitable.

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
2. **Next:** review recovery in a genuinely fresh session and apply the convention
   to a practitioner-selected domain example. Include a real bibliographic item
   or existing Zotero export when provided; do not invent reference records.
3. **Then:** specify only offline checks justified by observed missing references,
   ambiguous mappings, or stale reviewed sources. Citation presence alone cannot
   establish support for a scientific claim.
4. **Later:** evaluate optional reference-manager adapters (including Zotero) and
   parent-ontology change comparison. Specify access, format, review, licensing,
   and failure behavior before implementing connectors or periodic automation.

This ordering captures evidence now while allowing more than one citation manager
or organization. It does not make telemetry experiments a prerequisite.

## Local pilot evidence and next review

- The investigation workflow now uses bounded readiness questions and precise
  claim/source links. `dev/schemas/context-evidence.md` owns shared local terms,
  citation conventions, and manual parent-alignment procedure.
- [Migration safety](agentic-context-standard.md#migration-safety-claims-and-verification)
  links four claims to accepted contracts, implementation symbols, and named
  tests. The exercise exposed two missing changed-source regression cases;
  both are now covered without changing production R behavior.
- The pilot distinguishes governing decisions, implemented behavior, tests,
  source hashes, and ontology definitions rather than treating them as equivalent
  kinds of truth. No API, dependency, template, or structural-validator change
  was needed to capture this evidence.
- A genuinely independent fresh-session recovery exercise has not been run.
  The next reviewer should start at `AGENTS.md` with the task "assess migration
  source-change safety" and recover scope, authority, failure behavior, tests,
  and limitations without this handoff or an earlier chat. This session's
  inspection is not independent evidence. Existing paused model-run permissions
  are unchanged.
