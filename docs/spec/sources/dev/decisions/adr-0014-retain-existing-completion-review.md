# ADR-0014: Retain existing completion review after the POC-to-maintainable assessment

- Status: accepted
- Date: 2026-12-11
- Authority: maintainer acceptance of the investigation assessment and request to record its findings
- Related decision: [ADR-0010](adr-0010-lean-human-agent-collaboration.md), retained rather than superseded
- Assessment baseline: `ff8326f5eea571610e862eb92e0b5d7da22c3a75`

## Context

The maintainer questioned whether agent-assisted proof-of-concept (POC) work
could remain unnecessarily complex after functional success, and whether a
formal audit should ensure transition to understandable, maintainable
deliverables. The concern includes avoiding interference with native agent
capabilities or over-engineering the requirements process itself.

The investigation reviewed current goals, requirements/domain context, the
agentic-context standard, artifact lifecycle, human-agent governance,
requirements development, completion/verification procedures, relevant ADRs,
and sampled base/R-package templates. A bounded maintainability review examined
the actual specification-book build-and-publish workflow.

Sources below were standing repository guidance at the assessment baseline,
not evidence that every implementation complies. ADR-0010 is accepted and
supersedes ADR-0009; the corrected [ADR-0013](adr-0013-conversational-onboarding.md)
retains scoped, iterative requirements acceptance. Presence in the specification
book does not establish acceptance, implementation, or verified behavior.

## Assessment of existing guidance

| Question | Authority and expectation | Explicitness, status, and gap assessment |
| --- | --- | --- |
| POCs versus maintainable deliverables | [Purpose: iterative specification](../goals/project-purpose.md#iterative-specification-within-agile-development) and [artifact lifecycle, item 2](../governance/artifact-lifecycle.md) distinguish prototyping and draft/accepted/implemented/verified evidence states. | Explicit current guidance for iteration and evidence states; implementation maturity is indirect. There is no separate POC graduation lifecycle. No material governing gap was demonstrated. |
| Simplicity, readability, architectural appropriateness, maintainability | [Governing requirements](../goals/project-purpose.md#governing-requirements-and-design-boundaries) require human-readable specifications, useful rigor without ceremony, and appropriate ownership boundaries. [R development: standard facility first](../workflows/r-package-development.md#choose-the-standard-facility-first) requires justification for retaining custom wrappers. | Simplicity, architectural constraints, and specification comprehensibility are explicit. General implementation maintainability is indirect, without a universal rubric. Standing expectations exist; consistent application is not established by their presence. |
| Assessment after functional success | [Completion procedure, steps 4 through 7](../workflows/complete-development-task.md#procedure) orders implementation, verification, reconciliation, and final review, including removal of duplicate or superseded machinery. | Explicit current procedure. A post-implementation review already exists; a separately named post-POC audit does not. No material gap was demonstrated. |
| Functional verification versus maintainability | [R development: completion](../workflows/r-package-development.md#completion) distinguishes software checks from instruction effectiveness and separately requires review of duplication, side effects, and obsolete wrappers. | Explicit distinction. Passing tests alone does not establish comprehensibility or sustainable maintenance. No material framework gap was demonstrated. |
| Refactoring and regression verification | [R development: placement and verification](../workflows/r-package-development.md#placement-and-verification) requires standard tests, alignment of implementation/documentation, and proportionate checking; its completion section addresses cleanup. | Cleanup and verification are explicit; behavior-preserving refactoring is indirect. Refactoring every POC is not mandated. No material gap was demonstrated. |
| Human acceptance authority | [Human-agent roles](../governance/human-agent-decision-governance.md#roles-and-routing) reserve consequential decisions for the accountable human. [Conversational procedure, step 4](../workflows/conversational-onboarding.md#procedure) requires acceptance before implementation and review of material amendments. | Explicit current guidance; lean human-agent governance is accepted for manual deployment. An agent judgment or successful test does not replace scoped human acceptance. No material gap was demonstrated. |
| Platform independence | [Governing boundaries](../goals/project-purpose.md#governing-requirements-and-design-boundaries) separate requirements ownership from execution and require core tooling without an AI service. [Standard behavioral invariants](../features/agentic-context-standard.md#behavioral-invariants) exclude model invocation from Standard 0.1. | Explicit design boundary. Actual cross-platform adherence is unverified, and repository generations/customizations differ. No conceptual platform dependency was found. |
| Indirect coverage of the concern | [ADR-0010](adr-0010-lean-human-agent-collaboration.md#decision) favors a lean overlay, proportional investigation, and native safeguards. [Requirements/domain context](../features/requirements-and-domain-context.md#drift-detection-and-resolution) favors lightweight evidence-backed review. | Accepted direction. The exercise found bounded application and verification shortcomings rather than demonstrating that this direction was inadequate. |

A useful interpretation of scoped acceptance is that a POC can be complete for
its accepted experimental purpose without being accepted for routine use. Artifact
status and implementation maturity are different questions. The absence of a
universal maturity rubric is not, by itself, evidence that a new mandatory
framework requirement is needed.

## Observed findings and dispositions

| Finding | Classification | Verification and disposition |
| --- | --- | --- |
| Git conversion could alter hashed inputs without an authored change. | Missing verification case at the feature level. | Corrected in `fc586cd`. The actual managed book remained fresh after Git checkouts with conversion enabled and disabled; genuine requirement edits reported stale. See [checkout stability](../features/specification-book.md#checkout-stability-and-documentation-maintenance). |
| A competing developer recipe stopped after pkgdown and omitted the book rebuild/check. | Existing guidance adequate but insufficiently operationalized. | Corrected in `fc586cd`. The obsolete commands were retired and the entry point routed to the maintained build workflow. This disposition was checked by source inspection. |
| Repeated build revisions created widespread artifact-page diffs. | Local maintainability improvement; no missing governing requirement demonstrated. | Corrected in `ff8326f`. Native rendering verified byte-identical artifact HTML across two build revisions, with central provenance and source-specific checksums/states retained. See [central build provenance](../features/specification-book.md#central-build-provenance-and-stable-artifact-pages) and its linked regressions. |

The resulting spec-book test group passed 261 expectations without failures,
warnings, or skips. Documentation was rebuilt and link/freshness checked.
General agent-loop instructions remained unchanged through these corrections.
These are scoped software/presentation observations, not a general
maintainability certification.

## Decision

Retain the existing general agent-loop requirements and completion workflows.
The accepted intervention is **no general lifecycle change**. Do not introduce
a separate mandatory POC audit, graduation gate, universal refactoring stage,
or new audit machinery on the strength of this exercise.

Existing authority still permits targeted review and scoped correction of
consequential findings. The identified feature-maintenance work is complete;
this record does not create another implementation backlog. It preserves the
rationale for retaining the current approach, without replacing the standing
purpose, requirements, or procedures with this dated assessment.

## Evidence limits and consequences

The exercise demonstrates that a targeted review using existing agent
capabilities can identify useful maintenance work and produce verified
corrections. It does not measure how reliably ordinary completion review
prevents such problems or whether a mandatory audit would improve outcomes.

Maker review of the previews provides bounded human acceptance, not an
independent comprehension or maintenance study. There was no controlled
comparison of lifecycle instructions, broad human-performance assessment, or
cross-platform behavioral evaluation. Software checks do not establish
scientific validity or general agent compliance.

A new mandatory step would add instructions, review effort, and opportunities
for unnecessary refactoring without demonstrated additional benefit. This
decision remains provisional: repeated consequential failures during ordinary
development could justify reconsideration when they demonstrate a specific
shortcoming and a proportionate intervention. No new trial, workflow stage,
R API, schema, template update, or agent dependency is authorized here.
