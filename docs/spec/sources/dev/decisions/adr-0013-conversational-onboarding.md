# ADR-0013: Prioritize conversational onboarding for adoption

- Status: corrected by explicit maintainer clarification on 2026-12-04; initial implementation failed the intended documentation-first sequence
- Date: 2026-12-04
- Authority: maintainer reprioritization from context evidence to invisible onboarding

## Clarified intent

The documentation-first sequence clarifies the handoff's original purpose; it
is not a change in package direction. The rejected procedure was an incorrect
translation of that purpose. The standing owner is
`dev/goals/project-purpose.md`; this record is not a second purpose specification.

The standing purpose also clarifies the increment boundary: review the next
useful change, then build, verify, learn, and reconcile.
This is iterative Agile practice, not complete up-front project documentation.
This describes the existing workflow rather than introducing a new prototype
procedure or review gate.

## Context

The evidence pilot is useful but specialized. Practitioners first need to start
useful work without learning the scaffold's categories, file structure, or
requirements terminology. Local lean-consultation guidance already exists, but
new scaffolds do not carry a focused conversational-onboarding procedure.

## Decision

Make natural task conversation the first adoption improvement. Provide one
concise workflow, route to it from local and newly seeded `AGENTS.md`, and connect
it to the normal development workflow. The agent establishes the documentation framework first, reads existing
evidence, elicits requirements through focused questions, and populates the
owning project artifacts. It presents those documents for human acceptance
before feature implementation. Accepted documentation governs subsequent work;
new design gaps return to documentation and review. The initial implementation
incorrectly treated documentation as a byproduct and was rejected in the pilot.

Distribute this as additive guidance for new scaffolds. It adds no public R API,
profile, manifest field, validation rule, or new required structural category.
Existing Standard 0.1 repositories continue to validate against their own
manifests; rerunning setup still cannot overwrite their owned guidance. Adoption
there requires reviewed edits, not an automatic upgrade. Standard 0.1's
structural/version contract is unchanged.

## Consequences

Practitioners express and review requirements in ordinary language while the
agent organizes them in the framework. Human review of durable documentation
precedes feature implementation. The platform's conversation/file capabilities
support this work; no interception engine, transcript store, readiness score, or mandatory
evidence CSV is introduced. Template structure and non-overwrite behavior can be
checked deterministically; naturalness and actual adoption benefit still need
practitioner feedback. This implementation does not claim a new live benchmark.

Context evidence and Zotero/ontology integration are preserved under their paused
checkpoint. The selected Zotero group is recorded without inspecting or modifying
its contents. Current conversational guidance is maintained in
`dev/workflows/conversational-onboarding.md`, not in this historical decision.
