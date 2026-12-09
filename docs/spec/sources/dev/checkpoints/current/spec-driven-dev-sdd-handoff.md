# Handoff: Spec-Driven Development (SDD) Ecosystem Landscape, Interoperability, and Roadmap Decisions

- **Status:** Proposed Strategic Assessment & Design Input
- **Date:** 2026-12-08
- **Purpose:** Preserve external SDD ecosystem findings, establish conceptual crosswalks (AWS Kiro, GitHub Spec Kit, OpenSpec), and define concrete, zero-bloat roadmap boundaries for `reproducibleai` so future agentic sessions build on these decisions without re-litigating the landscape.

## 1. Historical Context & Independent Convergence

### Why `reproducibleai` and the SDD Ecosystem Converged Independently
When development on `reproducibleai` began, no standardized Spec-Driven Development (SDD) tooling ecosystem existed. Between mid-2025 and late 2026, a wave of commercial and open-source SDD tools (GitHub Spec Kit, AWS Kiro, OpenSpec, BMAD Method, Spec Kitty) crystallized alongside the Linux Foundation's `AGENTS.md` standard. 

Although `reproducibleai` was designed independently without prior awareness of those tools, it arrived at the exact same core document architecture:
1. A concise root `AGENTS.md` acting as a conditional router rather than a bloated monolithic prompt.
2. Separation of standing project governance/architecture from bounded feature specifications in modular, Git-tracked Markdown files.
3. A mandatory human review gate establishing written requirements *before* agentic code execution.

### Shared Root Cause: Failure of One-Shot Prompts & "Prompt Engineering"
This convergence was driven by identical engineering constraints encountered across practitioners attempting to move LLMs from toy demos to sustained, project-scale work:
- **Collapse of One-Shot Prompting:** Asking an agent to build or modify complex systems in a single conversational turn produces "Magic Happens Here" black-box ambiguity, silent assumption drift, and unverified architectural guesses.
- **Inadequacy of "Prompt Engineering" & Chat Transcripts:** Treating clever wording or copied chat logs as durable project state fails across stateless sessions. LLM context windows, attention decay, and multi-session handoffs impose structural limits that cannot be solved by better phrasing alone.
- **Natural Engineering Solution:** Across both software engineering and scientific computing, practitioners independently discovered that durable, modular, human-reviewed written artifacts stored in Git—combined with deterministic routing at session startup—are required to bound agent autonomy and preserve human intent.

### Why This Context Matters for `reproducibleai`'s Differentiation
Understanding this shared origin clarifies why `reproducibleai` overlaps structurally with commercial SDD tools while diverging sharply in purpose:
- **Industry SDD tools** solved the prompt-engineering failure for *cloud/web software engineers* using agile user stories, Node/Python CLIs, and proprietary IDE state machines.
- **`reproducibleai`** solved the exact same failure for *scientific and domain Subject Matter Experts (SMEs)* in locked-down R environments—where the missing ingredient is not agile task queues, but **scientific provenance** (domain meanings, physical units, analytical assumptions, applicability limits, checksummed source authority, and empirical routing verification).

### Positioning Within the Broader Movement: Translating Technical Necessity for Non-Technical Leadership

#### Why Explaining This Tooling to Senior Leadership Is Difficult
Senior leaders across large operational agencies are under intense pressure to demonstrate efficiency gains from AI adoption, yet institutional decision-making often treats AI as a magic chat box ("just ask the AI to write the script or summarize the report"). When leadership views AI through the lens of ad-hoc chat prompts, foundational infrastructure like `reproducibleai` can appear abstract or overly technical.

Framing `reproducibleai` within the industry-wide **Spec-Driven Development (SDD)** movement bridges that communication gap. It demonstrates that moving away from ad-hoc chat prompts toward human-reviewed written specifications is not a bespoke preference—it is the **established industry consensus** (shared by Microsoft/GitHub, Amazon/AWS, and the Linux Foundation) for turning generative AI from an unreliable novelty into dependable, auditable production capability.

#### Why Commercial SDD Tools Leave Our Operational Niche Unfilled
While major technology vendors have validated the SDD model, their tools were engineered for commercial software startups building web applications—not for public-sector geospatial science, mission-critical spatial analytics, or enterprise GIS service stewardship. Commercial SDD tools leave three critical operational gaps unfilled:

1. **Protecting Institutional Domain Authority Over Black-Box Automation:**
   In geospatial analysis and enterprise spatial data services, subtle errors in coordinate reference systems, vertical datums, hydrographic topology, or regulatory thresholds invalidate downstream decisions. Commercial SDD tools optimize for *code generation speed* around generic software user stories. `reproducibleai` optimizes for **Subject Matter Expert (SME) governance**—forcing AI agents to elicit, document, and obey explicit physical units, analytical assumptions, spatial applicability limits, and authoritative data sources *before* executing analysis.
2. **Auditability and Defensibility Without "Leap of Faith" Reviews:**
   In public-sector and scientific workflows, senior leaders and external reviewers cannot sign off on black-box AI outputs. `reproducibleai` replaces opaque chat transcripts with a transparent, self-contained specification record—linking every analytical claim to checksummed authoritative sources (`check_context_evidence()`) and empirically testing whether AI agents actually follow those rules (`run_agentic_routing_evaluation()`).
3. **Zero-Friction Deployment in Restricted Computing Environments:**
   Commercial SDD platforms require external cloud SaaS accounts, Node/Python package managers, or custom IDE installations that stall in enterprise security reviews or disconnected environments. `reproducibleai` runs 100% locally inside standard R workflows with zero external runtimes, admin rights, or cloud dependencies—delivering immediate AI productivity gains on existing authorized workstations.

#### Executive Justification for Continued Development
Continued investment in `reproducibleai` directly delivers the measurable efficiency senior leaders are seeking, without sacrificing scientific rigor or enterprise reliability:
- **Scales Scarce SME Expertise:** Captures the institutional knowledge of senior geographers and data scientists in durable, machine-readable specifications so AI agents—and junior analysts—execute complex spatial workflows accurately without repeating costly discovery interviews.
- **Eliminates Rework and Review Bottlenecks:** Offloads documentation drudgery to AI agents while giving technical leads and peer reviewers a clear, auditable specification to approve *as* code is written—preventing silent analytical errors in production geospatial web services.
- **Future-Proofs Agency Workflows:** By adhering to open standards (`AGENTS.md`), `reproducibleai` ensures our analytical specifications remain portable across current and future AI platforms (Codex, Copilot, AWS Kiro, Positron) without vendor lock-in.
---

## 2. Core Conclusion: Strategic Position of `reproducibleai`

A broad Spec-Driven Development (SDD) ecosystem has crystallized across commercial and open-source tools (GitHub Spec Kit, AWS Kiro, OpenSpec, BMAD Method, Spec Kitty) alongside the Linux Foundation's `AGENTS.md` standard. 

**Strategic Verdict:** `reproducibleai` should **not** be abandoned, nor should it chase feature parity with proprietary IDEs or heavy Node/Python CLI orchestrators. While the broader ecosystem converged independently on the same core pattern—a concise root `AGENTS.md` routing into modular Markdown specifications with a human review gate before code execution—**none of the major tools address `reproducibleai`'s core niche:**

1. **Zero-Friction, Local-First R Integration:** Pure R package (`pak::pak("MVR-GIS/reproducibleai")`) requiring no Node (`npm`), Python (`uv`), cloud SaaS accounts, or administrator privileges on locked-down enterprise/federal workstations.
2. **Scientific & SME Epistemology:** Treats specifications as scientific provenance (preserving domain meanings, physical units, analytical assumptions, applicability limits, and source authority) rather than agile software user stories.
3. **Checksummed Evidence Auditing:** `check_context_evidence()` verifies local file presence, MD5 checksums, locators, and human review status against declared claims offline.
4. **Empirical Routing Evaluation:** `derive_agentic_routing_questions()` and `run_agentic_routing_evaluation()` treat natural-language routing as testable engineering behavior across repeated isolated runs.

---

## 3. Ecosystem Crosswalk: `reproducibleai` <-> AWS Kiro <-> GitHub Spec Kit

Collaborators are likely to increasingly use **AWS Kiro** (notably USGS colleagues) or maybe **GitHub Spec Kit**. Because Kiro natively discovers and loads root and nested `AGENTS.md` files across its IDE, CLI, and Web surfaces, `reproducibleai` repositories are already structurally compatible with Kiro without duplicating files.

| Conceptual Layer | `reproducibleai` | AWS Kiro | GitHub Spec Kit | Interoperability & Alignment Notes |
| :--- | :--- | :--- | :--- | :--- |
| **Root Routing & Invariants** | `AGENTS.md` (concise router into `dev/`) | `AGENTS.md` (natively supported) + `.kiro/steering/` (`product.md`, `tech.md`, `structure.md`) | `AGENTS.md` / tool adapters + `.specify/memory/constitution.md` | **Zero-conflict compatibility:** Kiro natively obeys `AGENTS.md` and supports `#[[file:<path>]]` live file inclusion inside `.kiro/steering/` if a team needs a thin pointer. |
| **Standing Purpose & Rules** | `dev/` (`goals`, `governance`, `architecture`) | `.kiro/steering/product.md`, `tech.md`, `structure.md` | `.specify/memory/constitution.md` | Both separate standing repository invariants from individual feature changes. |
| **Feature Intent & Acceptance** | `dev/features/<feature>.md` (natural-language domain meanings, units, acceptance criteria) | `.kiro/specs/<feature>/requirements.md` (User stories + EARS `WHEN... THE SYSTEM SHALL...` syntax) | `.specify/specs/<id>/spec.md` (`Given/When/Then` scenarios) | `reproducibleai` intentionally retains plain natural language rather than mandatory EARS/Gherkin syntax to keep specs accessible to non-coding SMEs. |
| **Technical Design & Decisions** | `dev/decisions/` & `dev/schemas/` | `.kiro/specs/<feature>/design.md` | `.specify/specs/<id>/plan.md` & `data-model.md` | `reproducibleai` isolates cross-cutting architectural decisions and schemas rather than burying them inside per-feature design docs. |
| **Execution Plan** | Concise checkpoints & living doc updates | `.kiro/specs/<feature>/tasks.md` (checkboxes for parallel waves) | `.specify/specs/<id>/tasks.md` | Separate `tasks.md` files are unnecessary for frontier Codex sessions that rehydrate cleanly from living docs. |
| **Lifecycle Enforcement** | Conversational stop-gate in `AGENTS.md` | IDE UI stage gates + event-driven Agent Hooks | Slash commands (`/specify`, `/plan`, `/tasks`, `/implement`) | Runtime UI hooks and parallel subagents belong to the agent harness, not the R package. |
| **Empirical & Scientific Audit** | `check_context_evidence()` + `run_agentic_routing_evaluation()` | *No direct equivalent* | *No direct equivalent* | Unique differentiator for scientific peer review and federal reproducibility. |

---

## 4. Concrete Decisions: What to Adopt vs. What to Skip

### A. Adopt: Thin Multi-Agent Entry-Point Adapters (High Priority, Low Effort)
- **Decision:** Enhance `use_agentic_context()` to optionally (or by default when non-conflicting) generate minimal 1-line pointer files for non-Codex tools—specifically `CLAUDE.md` and `.github/copilot-instructions.md` containing `Read and follow AGENTS.md.`
- **Rationale:** Ensures collaborators opening a `reproducibleai` repository in Positron/RStudio with Claude Code or GitHub Copilot automatically follow the `AGENTS.md` -> `dev/` routing without duplicating instructions.

### B. Adopt (In Progress): Human-Readable Narrative Rendering of `dev/`
- **Decision:** Continue building the standalone/Quarto human-readable narrative view of `dev/` into an isolated output path (e.g., `docs/spec/`) without duplicating source Markdown files or clobbering `pkgdown`.
- **UI/UX Patterns Borrowed from `specview` (`artemsky/speckit-specview`) & `spec-visualizer` (`josephleee/spec-visualizer`):**
  - *Note on maturity:* Both tools (released Nov 2026) are early-stage; no standardized UI convention has gelled yet, so borrow layout concepts rather than dependencies.
  - **Reader-Journey Organization:** Assemble content by reviewer intent rather than raw directory trees: *Purpose & Governance* -> *Architecture & Data Schemas* -> *Decisions (with Rejected Alternatives)* -> *Feature Requirements & Evidence Status*.
  - **Top Provenance / Review Strip:** Surface review status, verified commit/checksum status (`check_context_evidence()`), and unresolved open questions visually at the top of sections.
  - **Explicit "What/Why" vs. "How" Separation & Trade-off Tables:** Borrow Spec Kit's pattern of keeping domain intent free of R implementation plumbing and rendering chosen decisions alongside rejected alternatives (`Principle/Constraint | Why Needed | Simpler Alternative Rejected Because`).
  - **Zero-Dependency Standalone HTML Export:** Support a single self-contained HTML snapshot (e.g., `embed-resources: true`) for attaching frozen spec packages to peer reviews or emailing non-coding SMEs.
### C. Adopt: Lightweight Kiro & Ecosystem Interoperability Documentation
- **Decision:** Add a concise crosswalk/interoperability guide in package documentation explaining:
  1. How USGS/Kiro users can work natively in `reproducibleai` repos via `AGENTS.md` (and optional `#[[file:dev/...]]` steering references).
  2. How `reproducibleai` complements rather than replaces Kiro's cloud/MCP execution environment by providing the scientific governance and empirical verification layer.

### D. Deliberately Skip (Out of Scope / Outdated Overhead for Frontier Models)
1. **Formal `.agents/skills/` (`SKILL.md`) Trees & Rigid `WHEN/THEN` Syntax:** Frontier models (Codex, Claude 4+, Positron Assistant) reliably follow natural-language routing in `AGENTS.md` and `dev/`. Revisit lightweight skills *only* if empirical testing shows non-coding SMEs consistently bypass the spec review gate.
2. **Dedicated `tasks.md` Checklists:** Outdated workaround for earlier models with severe context decay and parallel task-queue runners; `reproducibleai`'s living documentation and concise checkpoints already handle cross-session rehydration cleanly.
3. **Inner-Loop Git-Diff Drift Linters:** Unnecessary noise during active `reproducibleai` sessions because standing instructions already update documentation and handoff artifacts continuously.
4. **OpenSpec-Style Multi-Member `dev/changes/` Delta Folders:** Useful concept for multi-developer PR isolation (`ADDED`/`MODIFIED`/`REMOVED` diffs archived post-merge), deferred until multi-member concurrent spec collisions become an active requirement.
5. **IDE Runtime Plumbing & Virtual Agile Personas:** Slash-command state machines, file-save hooks, and BMAD-style roleplay personas belong to external agent harnesses or add unnecessary ceremony.

---

## 5. Ongoing Ecosystem Monitoring Protocol
- **North Star Filter:** Only adopt an external pattern if it helps a domain expert write, review, or audit scientific intent in a local R repository without adding heavy runtime dependencies.
- **Low-Friction Watchlist:**
  - *Linux Foundation `AGENTS.md`:* Monitor changes to root routing discovery conventions.
  - *GitHub Spec Kit (`newsletters/` & `extensions/catalog.community.json`):* Skim monthly digests for human review UX, drift-auditing, and provenance receipt patterns.
  - *AWS Kiro (`kiro.dev/changelog`):* Monitor only `AGENTS.md` and `#[[file:...]]` steering compatibility changes affecting USGS collaborators.

---

## 6. Immediate Action Items for Next Agentic Session
1. **Multi-Agent Adapters:** Update `use_agentic_context()` (and `validate_agentic_context()` / migration helpers as appropriate) to support thin `CLAUDE.md` and `.github/copilot-instructions.md` pointer files referencing `AGENTS.md`.
2. **Human-Readable Narrative Renderer:** Consider incorporating emerging patterns from GitHub Spec Kit and Kiros: the the reader-journey layout, top review/evidence provenance strip, rejected-alternatives decision table pattern, and standalone self-contained HTML export into the `dev/` narrative rendering feature.
