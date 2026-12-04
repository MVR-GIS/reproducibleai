# Invisible onboarding through ordinary engineering conversation

- Status: selected next implementation increment
- Priority: adoption first, by maintainer direction on 2026-12-04
- Existing authority: ADR-0010's lean consultation and ordinary repository ownership

## User outcome

A practitioner can describe the work they want in ordinary language and start
making progress without learning the scaffold layout, requirements jargon, or
software-process vocabulary. The repository-aware agent reads what is already
known, asks only material missing questions, and maintains durable context as a
byproduct of the work. Consequential assumptions and decisions remain visible
to the practitioner.

## First implementation

Provide a concise conversational workflow and a discoverable route in this
repository and the templates used for new scaffolds. Use the existing agent's
conversation and file-editing capabilities. No conversation listener, hidden
profile, new runtime engine, readiness score, or new R function is needed.

The workflow must cover a first task, joining existing work, routine work whose
requirements are already sufficient, a consequential missing detail, and a task
that can be advanced while a focused question is pending. Documentation belongs
in the existing owning artifacts; the practitioner need not choose a filename
or approve every clerical edit.

## Acceptance

- Read existing evidence before asking the user to repeat it.
- Use the practitioner's task and vocabulary, with one or two material questions
  at a time; do not expose internal checklists or require process training.
- Proceed when the next action is clear. Keep optional/unrelated gaps from
  delaying ordinary work.
- State consequential assumptions for correction; ask the accountable human
  before inventing scientific meanings, thresholds, or requirements.
- Capture established intent, constraints, examples, and decisions in the
  existing owning files and briefly explain meaningful updates.
- Avoid a transcript archive, parallel requirements catalog, automatic library
  setup, or mandatory evidence CSV as an onboarding prerequisite.
- Newly scaffolded repositories receive the guidance through normal installation;
  existing owned files remain preserved and upgrades remain reviewed edits.

## Scope and limits

One-time package/scaffold setup still needs an authorized repository operator.
Guidance cannot grant file access to a chat platform or guarantee agent compliance.
Structural checks verify installation and routes, not whether a practitioner
finds the conversation natural. Real user feedback remains necessary.

Context evidence, bibliography connectors, and automatic parent-ontology alignment
are deferred under `dev/checkpoints/current/context-evidence-paused.md`.
