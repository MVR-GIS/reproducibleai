# Project purpose and governing requirements

This is the standing specification for package purpose and design boundaries.
Feature workflows and current plans must conform to it.

## Purpose

**Help experts write the spec. Let the spec govern the work.**

`reproducibleai` exists to help domain experts turn their knowledge, reasoning,
and authoritative sources into durable written specifications that govern
scientific-grade agentic development. The expert owns the intent and accepts
the specification; the tooling helps elicit, organize, question, and faithfully
document it. Agentic documentation extraction enables expert authorship, and
the accepted written specification drives subsequent work.

### Iterative specification within Agile development

**Spec the plane as you fly it.** Documentation first means reviewed intent for
the next useful increment, not a complete specification of the whole system
before coding starts. This is an evolution within the Agile tradition: combine
explicit, reviewable engineering requirements with rapid prototyping, frequent
working increments, expert feedback, and adaptation. AI helps draft, organize,
and maintain that rigor during short development loops; it does not make document
volume a measure of progress or eliminate the cost of review.

The specification evolves alongside working software. Stable purpose and known
constraints provide continuity while detailed requirements develop through
prototypes, useful increments, and expert feedback. The existing workflow scopes
acceptance to the requested change and reuses accepted requirements; it does not
call for filling every artifact or settling all future features before coding.
AI-assisted authorship brings engineering precision into that ongoing work.

The recurring loop is: specify the next increment -> review -> build or prototype
-> verify and learn -> reconcile the spec and implementation -> choose the next
increment. Requirements may evolve throughout development. Adaptation preserves
expert authority and known constraints; neither a large up-front requirements
phase nor retrospective justification of unreviewed implementation satisfies
this approach. This clarifies how to describe the existing approach; it adds no
new review gate, prototype procedure, or tooling behavior.

### Natural-language instructions are functional engineering artifacts

Requirements, authority rules, routing, and workflows are operational inputs to
the agent loop. Their clarity, consistency, completeness, and discoverability
affect which scientific meanings an agent preserves, which decisions it makes,
what it implements, and how it verifies outcomes. Instruction defects can
therefore propagate into scientific results even when the R code and package
tests pass. Review changes to these artifacts as changes to system behavior,
not merely editorial changes.

Assess the resulting permitted actions and failure cases: can an agent recover
the governing requirement, distinguish evidence from intent, stop at unresolved
expert choices, implement within accepted scope, and expose drift? Structural
checks support this review but do not demonstrate behavioral effectiveness.
Claims of instruction effectiveness require appropriately scoped behavioral
evidence; do not substitute a keyword match or an appealing mission statement.

### One specification, two audiences

Human comprehension and reliable agent interpretation are both acceptance
criteria for the same artifact set. Experts must be able to judge intent,
rationale, terminology, sources, examples, and unresolved choices. Agents must
be able to recover authority, scope, triggers, required actions, boundaries,
outputs, and completion evidence without inventing missing decisions.

Use ordinary language with explicit obligations, consistent terms, stable
references, and concrete positive/failure examples. Separate requirements from
rationale, proposals, and observations; use predictable headings rather than
parallel prose and machine specifications. Include detail where it changes
meaning or action, not ceremony for every sentence.

Evaluate both audiences against the same scenarios: expert review checks fidelity
to intent and practical comprehensibility; fresh-agent trials check actual
decisions, stopping behavior, outputs, and recovery. Neither substitutes for the
other. Agent-readable natural language does not make arbitrary prose a formal,
deterministic contract; package tools can validate only the structures and facts
their documented checks cover.

### The written specification is the governing source

The specification is the maintained set of goals, requirements, domain meanings,
constraints, decisions, and acceptance criteria in the project's existing owning
artifacts. It is one human- and machine-readable body of knowledge, not a new
parallel document store or necessarily one large file.

Design, implementation, tests, verification, and derived documentation must flow
from that specification. Tests demonstrate the accepted requirements; they do
not define success merely by agreeing with code the agent happened to write.
Agents choose implementation methods within the specification's boundaries.
When user intent changes or investigation exposes a gap, revise the owning
specification and obtain review before implementing that change. Existing code
and model inference are evidence to reconcile, not substitutes for expert intent.

An accepted specification change creates an obligation to bring affected design,
code, data, tests, and derived documentation into conformance. Identify that
impact and keep any remaining mismatch explicit in the owning feature or useful
checkpoint. Until reconciliation and verification are complete, do not report
the affected implementation as complete or compliant with the current spec.
Do not silently rewrite the specification to bless existing behavior. Required
follow-up remains subject to the agreed implementation scope and authority.

Package tooling must help detect and resolve drift, not merely provide a place
to document it. This is a core requirement of specification-governed development.
It must help identify affected requirements/artifacts, expose evidence and gaps,
support expert-reviewed reconciliation, and verify that affected work catches
up. Known mismatches, suspected drift, and unassessed scope must remain distinct.
Use lightweight review by the existing repository-aware agent or a human to
assess meaning and consequence. Existing deterministic tools supply supporting
facts; core package functions require no AI service. Delegate investigative
methods to the agent platform and keep instructions focused on authority,
evidence, outcomes, and consequential expert decisions. Bespoke drift-checker
development is stopped; no new mandatory review stage or registry is required.
The accepted direction, bounded prototype evidence, and review limits are
in [requirements and domain context](../features/requirements-and-domain-context.md#drift-detection-and-resolution).

The causal sequence is: expert knowledge and sources -> elicitation and written
specification -> expert review and acceptance -> governed agentic development
-> verification against the specification and its authorities. Findings feed
back into reviewed specification amendments and preserved institutional knowledge.

### What scientific-grade means here

The specification must make the relevant scientific reasoning inspectable:
source authority and applicability; canonical terms, units, assumptions and
invariants; uncertainty, missing-data behavior and failure limits; and concrete
acceptance evidence linking requirements to implementation and verification.
Human judgment remains accountable. Scientific grade is a design and review
standard, not a status conferred by scaffolding or passing software tests.

### Why this package exists

Expert reasoning is easily lost between people, tools, and sessions. Rigorous
specifications are costly when experts must also perform all drafting and
maintenance. AI should carry that clerical and organizational burden so experts
can express and review the substance in ordinary engineering conversation.
Preserving the resulting specification lets fresh agents recover intent and
work autonomously within explicit boundaries, without guessing or replaying
transcripts. Efficient recovery and durable institutional knowledge determine
which documentation earns its cost. Scaffolding, routing, and diagnostics serve
this purpose; execution remains the agent platform's responsibility.

## Governing requirements and design boundaries

These requirements define the package's intended outcomes and constraints.
They do not claim that all capabilities are proven or implemented. Current
feature priorities do not supersede these goals.

| Requirement | Consequence for design and review |
| --- | --- |
| Preserve institutional knowledge, not just task results. | Capture why methods were chosen, domain meanings, authority, constraints, alternatives, and failure modes. Distinguish physical/regulatory requirements from assumptions and temporary conveniences. |
| Rehydrate fresh sessions efficiently. | Current authoritative goals, requirements, decisions, and unfinished state must be discoverable without transcript recovery or dependence on the author's memory. Task-specific detail belongs behind direct routes; no token-saving guarantee is claimed. |
| Use one human- and machine-readable artifact set. | Maintain robust structured natural language in the owning project artifacts. Do not duplicate it in a parallel formal specification, hidden profile, or transcript store. |
| Document first; let accepted documentation govern implementation. | Establish the framework, elicit and populate scoped requirements, and present them for human acceptance before feature implementation. Autonomous loops execute within reviewed intent. A scaffold, legacy API, plausible result, or passing tests cannot substitute for reviewed requirements. Reuse accepted requirements for routine work; review material amendments before acting. This is a recurring Agile increment, not a project-wide up-front requirements phase. |
| Elicit expertise through ordinary engineering conversation. | The agent carries organization and drafting work while asking focused questions that close substantive gaps. Success is rigorous, reviewable requirements and recovered reasoning, not minimum question counts or immediate code delivery. |
| Recover useful engineering rigor without ceremony. | Record operational boundaries, invariants, authority, unresolved decisions, and concrete acceptance examples when they constrain the work. Every artifact or rule must earn its maintenance/context cost through session recovery or institutional-knowledge preservation. |
| Keep requirements ownership separate from execution capability. | Define authoritative outcomes, constraints, and context. Delegate implementation methods to capable agent platforms within those boundaries; do not build a competing orchestration/runtime system or prescribe their execution skills without a demonstrated requirement. |
| Keep core tooling usable without an agent or AI service. | Scaffolding, migration/update planning and application, validation, and book maintenance must work without model calls, AI credentials, subscriptions, or AI-service clients. Humans can review proposals and resolve choices directly; external agents can optionally assist. Do not introduce AI-service integration to implement these workflows. Existing explicitly requested model evaluations remain separate optional capabilities, never prerequisites for core tooling. |
| Support modular, organization-neutral domain context. | Curate lightweight meanings, units, and authority links with configurable parent ontologies and reviewed periodic alignment. USACE is an example, not a package dependency. Do not assume organizational policy, automatic synchronization, or a heavyweight OWL/RDF requirement. |
| Expose completeness gaps and documentation/implementation drift. | Review readiness for a bounded change, keep consequential unknowns explicit, and connect accepted requirements to observable verification. Structural validity, technical correctness, source presence, and human acceptance are distinct evidence. |
| Preserve claim-to-source traceability where substantive claims need authority. | Keep source identity and precise locators with the owning claim. Optional bibliography adapters and evidence diagnostics support this; no connector or evidence ledger is required to start documenting requirements. |

### How these requirements govern work

Read this purpose and these boundaries before selecting a feature workflow.
Then read the owning requirements and use the relevant procedure. A narrower
workflow may elaborate these requirements, but must not silently weaken them;
resolve any conflict in documentation and with the accountable human before
implementation. Observed legacy behavior is evidence, not automatically design
authority. An implementation task and a requirements-development pilot have
different authorized deliverables even when their example domain is identical.

For requirements-development features, acceptance must demonstrate that the
conversation produces reviewable governing documents before implementation,
including in a repository that lacks the framework. A correct downstream
calculation alone does not demonstrate that outcome. Optional evaluation tools
do not make the package an automatic enforcement mechanism.

An accepted decision must be consolidated into its owning requirement, with
resolved questions retired and affected references reconciled during the loop.
Use [specification consistency](../workflows/maintain-specification-consistency.md)
after material decisions or discovered conflicts and before handoff/completion.
Preserve genuine unknowns and implementation drift; a later approval paragraph
does not make stale standing guidance harmless.

For every proposed feature or workflow, ask: does it help experts express and
review the specification, preserve its authority and recoverability, or verify
work against it? An optimization that makes feature execution faster by bypassing
the specification contradicts the project's purpose.

