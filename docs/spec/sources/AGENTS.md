# Agent instructions

## Identity and scope

`reproducibleai` is the current repository. Treat its code, tests, configuration, and maintained documentation as the authoritative evidence for repository-local behavior.

**Help experts write the spec. Let the spec govern the work.**

This package helps experts author authoritative written specifications for
scientific-grade agentic development. Expert-reviewed specifications govern
design, implementation, tests, verification, and derived documentation. When
intent changes, update and review the specification before implementing the
change. Documentation first describes iterative Agile development: the accepted
spec governs the next useful increment and evolves with feedback, rather than
requiring a complete up-front project design.
An accepted spec change requires affected code and verification to catch
up; keep any remaining mismatch explicit. Before choosing a workflow or changing
behavior, read **Purpose** and **Governing
requirements and design boundaries** in `dev/goals/project-purpose.md`, then the
owning feature/contract. A feature workflow must not weaken those goals.

<!-- reproducibleai:region:start id="base.agent.rules" kind="framework" -->
## Always-applicable rules

- Inspect repository and Git evidence before making consequential changes.
- Keep this file concise; route detailed knowledge into maintained artifacts under `dev/`.
- Preserve unrelated user changes and keep work within the requested repository scope.
- Distinguish verified evidence, reasonable inference, and unknowns.
- Treat requirements, routes, and workflows as functional inputs to the agent loop: review their permitted actions, authority, consistency, and failure cases. Defects can affect scientific outcomes despite passing package tests.
- Use the practitioner's task language; do not require knowledge of the scaffold layout or process terminology to begin useful work.
- Before feature implementation, establish and populate the project documentation, present the governing requirements for human acceptance, and work under those accepted documents. Conversation alone is not a substitute.
- After accepted decisions or discovered inconsistencies, and before handoff/completion, use `dev/workflows/maintain-specification-consistency.md` to update owners, retire resolved questions, and reconcile affected references during the loop.
- Before implementation, read the workflow named by the matching route and use it to choose the change; finding or linking it is not sufficient.

<!-- reproducibleai:region:end id="base.agent.rules" -->
<!-- reproducibleai:region:start id="base.agent.routes" kind="framework" -->
## Conditional context routes

- Requirements elicitation, onboarding/pilots (even with a clear example task), joining existing work, or missing intent: `dev/workflows/conversational-onboarding.md`.
- Governing purpose, scope, and success criteria: `dev/goals/project-purpose.md`; current priorities and progress: `dev/goals/project-plan.md`.
- Architecture, dependencies, or ownership boundaries: `dev/architecture/`
- Consequential and durable choices: `dev/decisions/`
- Governance or artifact lifecycle: `dev/governance/`
- Repeatable development procedures: `dev/workflows/`
- Exact structural contracts: `dev/schemas/`
- Claim/source review and offline evidence checks: `dev/workflows/check-context-evidence.md`, then the linked evidence contract and owning claim artifacts.
- Specification/code/workflow drift review: `dev/features/requirements-and-domain-context.md`, under Drift detection and resolution, and `dev/workflows/maintain-specification-consistency.md`. Use lightweight agent/human review with cited evidence; bespoke drift-checker development is stopped.
- Cohesive user-visible capabilities: `dev/features/`
- Resumable unfinished work: `dev/checkpoints/current/`
- R package code, dependencies, tests, documentation, build/check tooling or development automation: read `dev/workflows/r-package-development.md` before choosing tools or editing; inspect the relevant package sources and metadata.
- Specification-book setup, rendering, freshness, or project adoption: `dev/workflows/build-specification-book.md`, then `dev/features/specification-book.md`.
- Updating existing scaffold generations: `dev/workflows/update-agentic-context.md`, then `dev/features/scaffold-updater.md`.
- Agentic-routing questions, experiments, scoring, or reports: `dev/features/agentic-routing-evaluation.md`, `dev/schemas/project-schemas.md`, and `dev/workflows/agentic-routing-evaluation.md`

Full session transcripts are not normal context sources. Use maintained durable artifacts and concise checkpoints.

<!-- reproducibleai:region:end id="base.agent.routes" -->
<!-- reproducibleai:region:start id="base.agent.completion" kind="framework" -->
## Completion governance

Establish the accepted governing specification before implementation. Before declaring meaningful work complete, update the existing artifact that owns the changed goal, design, contract, workflow or behavior. Keep current instructions there; remove conflicting or superseded guidance. Dated records may retain necessary evidence, but must not be required reading for standing instructions. Check that the task route leads directly to the current procedure. Create a checkpoint only when useful unfinished state remains; do not add a completion report by default.

<!-- reproducibleai:region:end id="base.agent.completion" -->
<!-- reproducibleai:region:start id="base.agent.verification" kind="framework" -->
## Verification and information governance

Run checks proportionate to the change, inspect Git status and diff, and confirm the change boundary. Never record secrets, credentials, PII, restricted data, or unnecessarily large logs in agentic-context artifacts.
<!-- reproducibleai:region:end id="base.agent.verification" -->
