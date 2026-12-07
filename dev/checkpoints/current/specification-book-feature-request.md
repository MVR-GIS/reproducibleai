# Feature Design Handoff: Human-Readable Narrative Specification Book (`spec-book`)

Status: requirements/design draft ready for review in the
[owning feature](../../features/specification-book.md). The maintainer selected
inclusion of drafts with clear status labels. The original request below is
background; current design choices and remaining review live in that owner.
The synthetic trial is deferred and is not a prerequisite. See the
[current queue](../../goals/project-plan.md#current-and-next-increments).
The proposed architecture and API names below are candidates, not accepted
requirements. Begin with a bounded local assembly proof after design acceptance;
reusable scaffolding, validation, and CI are later scope. Preserve the existing
authority of `AGENTS.md` and owning `dev/` artifacts. Assess actual reading gaps
and build behavior rather than assuming all existing connective narrative is
absent or every pkgdown build deletes other outputs.

## 1. Handoff Purpose & Workflow Directive

This document initiates a new feature design cycle inside `{reproducibleai}`. 

Per `{reproducibleai}`'s standing documentation-first workflow:
1. **Do not jump directly to implementation.**
2. Inspect the existing repository (`AGENTS.md`, `dev/`, `R/`, `_pkgdown.yml`, and `.github/workflows/`) to ground this proposal in the current `0.1` standard, naming conventions, and profile architecture.
3. Elicit any remaining design decisions from the maintainer, draft the formal feature specification under `dev/features/` (and any related ADRs under `dev/decisions/`), and pause for human review and acceptance before writing implementation code or tests.

---

## 2. Strategic Context & Underlying Philosophy

`{reproducibleai}` operationalizes a broader operational thesis: **for AI to deliver genuine economic and institutional value, it must measurably improve worker productivity by adapting to proven Subject Matter Expert (SME) workflows—not forcing experts to abandon how they actually work.**

- **Beyond One-Shot Prompts:** Single-turn AI prompts help answer isolated questions, but real analytical and scientific work requires defining, executing, and maintaining a complex, reproducible project over time.
- **Eliminating the Review "Leap of Faith":** Historically, analytical projects suffer from severe process ambiguity. Core assumptions, constraints, and decision rationales go unrecorded; intermediate steps vanish; and reviewers are left guessing how outputs came into being, forced to take enormous leaps of faith to evaluate the work.
- **Automating Documentation Drudgery:** Top analysts and SMEs already perform rigorous reasoning, but writing and maintaining comprehensive documentation is tedious drudgery they understandably avoid under deadline pressure. Because agentic systems can now absorb the labor of eliciting, structuring, and maintaining documentation, organizations no longer need to tolerate historic process ambiguity.
- **Communicating the Process:** Capturing requirements and decisions in machine-readable Markdown solves half the problem—it governs the agent and preserves institutional memory. However, to close the review gap, that same living specification must also be effortlessly communicable to human peers, technical reviewers, and decision-makers in a coherent, readable form.

---

## 3. Problem Statement

`{reproducibleai}` currently creates a single, authoritative documentation set (`AGENTS.md` + `dev/`) that governs both human intent and agentic execution. However, two usability gaps prevent casual users, external reviewers, and stakeholders from understanding and adopting the system:

1. **Fragmented Human Reading Experience:** The artifacts in `dev/` (goals, architecture, decisions, governance, workflows, schemas, feature specs) are deliberately modular and atomic to optimize sparse agent routing and prevent context bloat. Currently, they contain no connective narrative or cross-artifact synthesis. A human reviewer reading raw Markdown files in `dev/` lacks the overarching engineering and analytical narrative explaining *why* the pieces fit together.
2. **Unsafe Naive Rendering:** Treating `dev/` directly as a Quarto book root and rendering straight into `docs/` breaks standard R package workflows:
   - `pkgdown::build_site()` wipes and regenerates `docs/`, clobbering standalone Quarto outputs or causing `index.html` collisions.
   - Enforcing Quarto book requirements (such as a root `index.qmd` or linear chapter frontmatter) directly inside `dev/` pollutes the pure, token-efficient Markdown artifacts that agent routing benchmarks depend on.

---

## 4. Purpose & Goals

### Purpose
Provide a polished, cohesive, Quarto-book-style HTML presentation of the `dev/` specification suite that weaves modular artifacts into a human-readable narrative—eliminating the reviewer's leap of faith without duplicating authoritative content or degrading machine interpretability.

### Goals
1. **Single Source of Truth (Zero Duplication):** `dev/` remains the sole authoritative, pure-Markdown specification. The human-readable book must dynamically assemble or include `dev/` artifacts at render time rather than copying or diverging from them.
2. **Narrative Synthesis & Cross-Linking:** Support lightweight narrative wrapper/bridge pages (introducing the methodology, architectural context, and visual relationship maps) that weave tightly interrelated `dev/` artifacts into a logical story with working cross-references.
3. **Clean `pkgdown` Coexistence:** Render the specification book into an isolated subdirectory of the package documentation site (e.g., `docs/spec/`) and integrate it seamlessly into `_pkgdown.yml` navigation without `pkgdown` overwriting it or interfering with standard vignettes/reference pages.
4. **Reusable R Package Scaffolding:** Make this capability an optional, deterministic feature that `{reproducibleai}` can scaffold and build both for itself (dogfooding) and for downstream R packages using the `r-package` profile.
5. **Consistency & Drift Verification:** Ensure the rendered book stays synchronized with `dev/` so human reviewers never view an incomplete or stale subset of accepted specifications.

---

## 5. Proposed Architectural Approach

Separate **Authoritative Specification (`dev/`)** from **Narrative Presentation (Quarto Book Assembly Layer)**:

### A. Non-Destructive Assembly via Quarto Includes
- Keep `dev/` files untouched (no mandatory Quarto YAML frontmatter or linear `index.qmd` injected into `dev/`).
- Use a dedicated Quarto book configuration and thin narrative bridge pages (either maintained in a lightweight presentation folder or generated in a staging directory during build) that pull in the exact `dev/` Markdown files via Quarto's `{{< include >}}` shortcode.
- Use narrative bridge pages to explain the methodology and engineering theory, group artifacts logically (e.g., *Foundations & Goals -> Architecture & Decisions -> Feature Specifications -> Governance & Verification*), and render visual dependency/routing diagrams (e.g., Mermaid).

### B. Isolated Output & `pkgdown` Modular Integration
- Configure the Quarto book to output to a dedicated subdirectory inside `docs/` (such as `docs/spec/`), leaving `docs/index.html`, `docs/reference/`, and `docs/articles/` completely owned by `pkgdown`.
- Optionally wire a top-level navigation item in `_pkgdown.yml` pointing to `spec/index.html`.
- Establish a deterministic build order (both locally via an R helper function and in GitHub Actions CI/CD): build `pkgdown` first, then render the Quarto specification book into `docs/spec/`.

### C. Package API & Scaffold Integration (To Be Defined in Spec)
Explore and specify how this integrates cleanly with existing `{reproducibleai}` idioms:
- **Scaffolding / Opt-in:** Whether this is enabled via a profile option, a dedicated setup helper (e.g., `use_spec_book()`), or scaffolded templates.
- **Rendering:** A local-first R function (e.g., `build_spec_book()`) that validates prerequisites (Quarto CLI availability), stages/renders the book cleanly, and leaves no stray temporary files in the working tree.
- **Validation:** Integration with `validate_agentic_context()` (or companion checks) to flag orphaned `dev/` specs missing from the narrative book or broken cross-artifact links.

---

## 6. Initial Session Prompt for Codex

> "Read `AGENTS.md` and the current repository structure under `dev/`, `R/`, `_pkgdown.yml`, and `.github/workflows/`. Using the attached **Feature Design Handoff: Human-Readable Narrative Specification Book (`spec-book`)**, inspect how `{reproducibleai}` currently structures profiles, scaffolding, validation, and `pkgdown` documentation. Then ask me focused design questions to resolve open architectural choices before drafting the formal feature specification in `dev/features/` for my review."
