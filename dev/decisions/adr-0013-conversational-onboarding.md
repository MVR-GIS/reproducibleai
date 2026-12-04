# ADR-0013: Prioritize conversational onboarding for adoption

- Status: accepted for an initial guidance implementation
- Date: 2026-12-04
- Authority: maintainer reprioritization from context evidence to invisible onboarding

## Context

The evidence pilot is useful but specialized. Practitioners first need to start
useful work without learning the scaffold's categories, file structure, or
requirements terminology. Local lean-consultation guidance already exists, but
new scaffolds do not carry a focused conversational-onboarding procedure.

## Decision

Make natural task conversation the first adoption improvement. Provide one
concise workflow, route to it from local and newly seeded `AGENTS.md`, and connect
it to the normal development workflow. The agent reads existing evidence, asks
one or two material questions, proceeds when authorized behavior is clear, and
maintains existing artifacts as part of the work. Consequential assumptions
remain visible and accountable human judgment remains necessary.

Distribute this as additive guidance for new scaffolds. It adds no public R API,
profile, manifest field, validation rule, or new required structural category.
Existing Standard 0.1 repositories continue to validate against their own
manifests; rerunning setup still cannot overwrite their owned guidance. Adoption
there requires reviewed edits, not an automatic upgrade. Standard 0.1's
structural/version contract is unchanged.

## Consequences

Practitioners need not complete forms or decide where to file knowledge before
work starts. The platform's existing conversation/file capabilities perform the
work; no interception engine, transcript store, readiness score, or mandatory
evidence CSV is introduced. Template structure and non-overwrite behavior can be
checked deterministically; naturalness and actual adoption benefit still need
practitioner feedback. This implementation does not claim a new live benchmark.

Context evidence and Zotero/ontology integration are preserved under their paused
checkpoint. The selected Zotero group is recorded without inspecting or modifying
its contents. Current conversational guidance is maintained in
`dev/workflows/conversational-onboarding.md`, not in this historical decision.
