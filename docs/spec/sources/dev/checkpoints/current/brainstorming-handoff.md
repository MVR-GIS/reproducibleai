# Brainstorming Context Handoff: Extending `reproducibleai`

Section 1's durable intent is now maintained in
`dev/goals/project-purpose.md` under Purpose and Governing requirements and design
boundaries. Read that standing owner before feature workflows. This handoff
retains original source intent and historical progress, not the sole route to
the project's primary goals.

Historical framing below must be read through the standing purpose's
iterative-practice requirement: this is an evolution within Agile, combining
reviewable engineering requirements with rapid prototypes and working increments.
It does not revive comprehensive up-front specifications or claim documentation
has no cost. Specify/review the next increment, build and learn, then reconcile.

Current priorities are in `dev/goals/project-plan.md`. Conversational onboarding
is delivered and usable; this handoff does not place it back in development. Evidence/reference work
is paused by maintainer direction and saved in
`dev/checkpoints/current/context-evidence-paused.md`, including the selected
Zotero group. The source-traceability progress below is background, not a request
to keep expanding that feature before improving adoption.

Repository reconciliation and accepted local pilot:
`dev/features/requirements-and-domain-context.md`. That artifact owns the current
specification and implementation sequence; ADR-0011 records the accepted scope.
The workflow, evidence conventions, and migration-safety regression cases are
in place. The maintainer-selected regional-curve/source example is exercised in
`dev/features/regional-curve-source-traceability.md`; a drainage-range discrepancy
remains explicitly unresolved without changing the source repository.
One fresh subagent has recovered migration safety without the handoff and found
a Git-eligibility gap; the preflight fix, regression evidence, and review limits
are maintained in the feature specification. ADR-0012 and
`dev/schemas/context-evidence.md` now define the implemented opt-in offline
diagnostic, now exercised on selected real links. Repository adoption uses
`dev/governance/context-evidence.csv` and
`dev/workflows/check-context-evidence.md`; the module/parent example is scoped
in the evidence contract. Remaining: real reference-manager inputs or a supplied
parent/policy update to justify the next integration. Zotero and automated
ontology alignment are later work.
An offline bibliography bridge has also been exercised with existing BibTeX,
standard CSL JSON conversion, and explicit key matching. It preserves missing
metadata and per-claim review outcomes; it is not a live Zotero/exported-library
validation. The next reference-manager step awaits a selected group/library or
export and the intended access scope.
The original intent below is retained while the pilot remains unfinished;
it is not an accepted R API or an instruction to implement every candidate idea.

## 1. My Core Problem Statement & Goals
The primary intent of `reproducibleai` is to enable any arbitrary AI chat session to pick up seamlessly where a developer left off, turning design-build conversations into:
1. **Durable, authoritative institutional knowledge** written in robust natural language.
2. **Comprehensive, machine-interpretable requirements** that efficiently rehydrate fresh sessions to support autonomous agentic loop development—without heavy computational or token overhead.

### Strategic Justification: Capturing Institutional Knowledge & Inverting Documentation Economics
- **Preserving Expert Institutional Knowledge:** In long-lived scientific and engineering organizations like USACE, critical domain reasoning—why a method was selected, what specialized terms mean, which constraints stem from physical/regulatory authority versus temporary convenience, and what failure modes exist—lives almost entirely in the heads of experienced practitioners. When personnel move or platforms modernize, that reasoning is lost. By embedding lightweight elicitation into routine AI-assisted work, `reproducibleai` captures that tacit expertise as an organic byproduct of problem-solving, turning everyday engineering conversations into durable, transferable institutional memory.
- **Why Classical Rigor Matters Again in the Age of AI:** Historically, systems engineering, software engineering, and verification & validation (V&V) developed a rich toolbox of formal documentation methods. Because writing and maintaining that rigor manually was prohibitively expensive and painful, the industry swung toward lightweight Agile practices and relegated comprehensive upfront specifications to the dustbin of history. AI inverts those economics: the cost of drafting, structuring, and maintaining rigorous documentation is now negligible when the AI carries the clerical burden during design-build chats—and critically, **that very specification base is what autonomous agentic loops require to execute reliably without guessing or drifting.**

### Anti-Overengineering Guardrails (Strict Design Boundaries)
1. **Single Dual-Purpose Artifact Set (Human + Machine Readable):** Currently, `reproducibleai` capitalizes on LLMs' ability to process well-structured natural language. Because natural language is intelligible to humans *and* interpretable by machines, one unified set of artifacts serves both audiences and is far easier to maintain than parallel human prose and heavy formal specs.
2. **No Compliance Overhead or "Old School" Reverence:** Software engineering also invented bloated, unmaintainable documentation standards. We are **not** adopting classical methods for compliance or historical reverence. Every proposed artifact or rule must earn its keep against two guiding principles: **(a) efficient session rehydration** and **(b) capturing durable institutional knowledge**. Finding the sweet spot between human comprehension and machine efficiency is the core design challenge.
3. **Requirements Only — Delegate Execution to Frontier Agentic Platforms:** Do not over-engineer or prescribe the execution skills that frontier agentic loop platforms already possess (and will rapidly improve at). `reproducibleai` should remain firmly focused on **defining authoritative requirements and context**; the agentic platform should be delegated the freedom to figure out *how* to accomplish the task.

### Specific Needs & Constraints I Want to Solve
1. **Value Engineering / Zero Bloat:** I want richer documentation *only* if it remains computationally efficient, keeps the agentic loop lean, and does not collapse under its own ceremony or weight.
2. **Lightweight Domain Ontologies (USACE Focus):** Specialized USACE disciplines have a highly unique lexicon that general LLMs will never understand from base training alone. Machine-readable ontologies are essential for these domain-specific requirements, and USACE is developing an organizational ontology. I want `reproducibleai` to support lightweight, human-readable domain ontology "modules" linked to that parent framework—without the production overhead of heavyweight OWL/RDF.
3. **Invisible Onboarding ("Learn by Doing", Zero Jargon):** Most of my engineering colleagues are unfamiliar with formal Agile or software engineering workflows, and when I try to teach these concepts directly, people tune out. I do not want to teach people how to use this framework. Instead, I want the AI to mimic how good engineering teams already talk through problems in meetings—subtly prompting the practitioner during a chat session (via background gap analysis between what has been said and what constitutes complete requirements) to "cough up" the expert institutional knowledge in their head so clean, rigorous documentation emerges naturally in the background.
4. **Drift & Completeness Awareness:** I want to prevent documentation and code from drifting apart over time and know when requirements are complete enough for autonomous execution.

## 2. Candidate Ideas Explored in Brainstorming (Options, Not Decisions)
Building on the premise that classical systems and software engineering already provide proven patterns we can selectively adapt at low cost with AI—subject strictly to the anti-overengineering guardrails above—we explored the following conceptual directions (none of these are finalized specs; they need to be evaluated against my existing repo):
- **Selective SE / V&V Patterns Worth Adapting (Lightweight, Dual-Purpose Form):**
  - *Operational Boundaries & Invariants (Design by Contract):* Capturing preconditions, postconditions, and hard negative constraints ("what must never happen") alongside desired behavior so autonomous loops don't silently violate domain rules.
  - *Epistemic Status / Assumption Tracking:* Distinguishing authoritative mandates/scientific laws from working assumptions and temporary implementation conveniences.
  - *Ubiquitous Language / Domain Lexicon:* Capturing canonical domain definitions, units, parent ontology references, and cross-system/LLM misconceptions in a lightweight Markdown/YAML format.
  - *Executable Acceptance Oracles:* Capturing concrete input/output scenarios or invariant properties directly from analyst examples so agentic loops have deterministic verification criteria without prescribing implementation steps.
  - *Bidirectional Traceability:* Lightweight links connecting requirements/decisions to code, tests, and external authoritative sources to enable static drift checks.
- **Conversational Gap Analysis Engine:** Having the agent silently extract structured requirements from natural conversation while checking for missing critical details (e.g., authority source, failure/missing-data behavior, edge-case bounds, verification examples) and asking 1–2 plain-language engineering questions at natural pauses without ever using Agile or meta-framework terminology.
- **Offline Diagnostics:** Deterministic R checks (no LLM required) to flag code-vs-documentation drift and audit whether documented requirements have gaps.

## 3. Your Task in This Repository
You have full access to my `reproducibleai` repository (`AGENTS.md`, `dev/`, `inst/`, `R/`, `tests/`, `vignettes/`).
1. Inspect what I have already built and defined—especially `AGENTS.md`, `dev/decisions/` (including `adr-0009` and `adr-0010`), `dev/governance/`, `dev/schemas/`, `dev/workflows/`, `inst/`, and `R/`.
2. Evaluate how my stated goals, strategic justifications, anti-overengineering guardrails, and the candidate ideas above map onto my existing architecture without duplicating patterns or adding bloat.
3. Work with me here—grounded in the actual contents of this repo—to derive a concrete specification and implementation plan.
