# Documentation Update Handoff: Revise `vignettes/rep-research-ai.Rmd`

## 1. Handoff Purpose & Workflow Directive

This handoff initiates a bounded documentation update to `vignettes/rep-research-ai.Rmd` so that it aligns with the updated `dev/goals/project-purpose.md` and incorporates new operational theses on AI productivity, SME workflows, specialized domain knowledge, and review transparency.

Per `{reproducibleai}`'s standing rules:
1. **Read authoritative context first:** Inspect `AGENTS.md`, `dev/goals/project-purpose.md`, and the current `vignettes/rep-research-ai.Rmd` (plus any related vignettes referenced in `_pkgdown.yml` to preserve cross-links and voice).
2. **Treat `project-purpose.md` as governing authority:** The vignette is derived, user-facing narrative documentation; it must accurately reflect—and not contradict or overclaim beyond—the boundaries and requirements defined in `dev/goals/project-purpose.md`.
3. **Clarify before rewriting (if needed):** If any tension exists between the current vignette's framing and `dev/goals/project-purpose.md`, surface it briefly before modifying the file; otherwise, propose the structural outline or apply the full revision to `vignettes/rep-research-ai.Rmd` for review.

---

## 2. Core Themes to Weave Into `vignettes/rep-research-ai.Rmd`

Preserve the narrative, essay-style voice and successful structural arc of the existing `rep-research-ai.Rmd`, while strengthening it with these concrete conclusions:

1. **AI Productivity Depends on Adapting Tools to SME Workflows (Not Vice Versa):**
   - For AI to deliver genuine economic and institutional value, it must measurably improve worker productivity.
   - Our best analysts and Subject Matter Experts (SMEs) already use time-tested, rigorous reasoning workflows. Productivity gains come from building tooling around how SMEs actually work—identifying their real pain points, the tedious drudgery they avoid, and the missing steps that can be captured—rather than forcing experts to become prompt engineers or contort their work around chat interfaces.

2. **Beyond One-Shot Prompts, "Magic Incantations," and Unguided RAG:**
   - Single-turn prompts are useful for isolated syntax or Q&A tasks, but real scientific and engineering work requires defining, executing, and maintaining a complex, reproducible project over months or years.
   - **The Limits of "Prompt Engineering" in Specialized Domains:** Conventional prompt engineering assumes the LLM already contains all necessary knowledge and merely needs to be coaxed out with the right "magical incantation." While plausible for common knowledge, this fails in highly specialized analysis: internet-trained models have a vanishingly small chance of having encountered—let alone encoded—specialized institutional or domain-specific rules. To achieve predictable outputs, SMEs must explicitly supply the domain requirements and specifications. When the human plays their role as author of intent, the LLM can reliably play its role in execution.
   - **Why RAG Still Needs an SME-Authored Framework:** Retrieval-Augmented Generation (RAG) is often promoted as the fix for domain gaps, yet even with a comprehensive document corpus, an LLM cannot be relied upon to autonomously extract and assemble highly structured, specialized domain rules. However, when an SME supplies the governing requirements and structure first, RAG workflows gain the explicit framework they need to perform complex retrieval and compilation tasks reliably.

3. **Eliminating the Peer-Review "Leap of Faith" (The "Magic Happens Here" Bubble):**
   - Historically, analytical projects suffer from severe process ambiguity—a phenomenon famously caricatured as the **"Magic Happens Here"** workflow bubble, where no one outside the original author really knows what occurs inside the black box, and reviewers are simply expected to *believe*.
   - Core assumptions, domain definitions, boundary conditions, and discarded alternatives go unrecorded; intermediate reasoning steps vanish. Reviewers and decision-makers are left guessing how outputs came into being and are forced to take enormous "leaps of faith" to evaluate the work.

4. **Offloading Documentation Drudgery to Agentic Labor:**
   - Experts omit documentation not from carelessness, but because stopping complex analytical work to manually transcribe and cross-reference every judgment is high-cost clerical drudgery under deadline pressure.
   - Because agentic systems can now absorb that organizational and documentation labor through ordinary engineering conversation, organizations no longer need to tolerate historic process ambiguity.

5. **Alignment with `dev/goals/project-purpose.md`:**
   - **One specification, two audiences:** The same maintained artifact set must support both human comprehension/peer review and reliable agent routing/recoverability.
   - **Natural-language instructions as functional engineering artifacts:** Requirements and routing rules shape system behavior and scientific outcomes; defects in them matter even when R code tests pass.
   - **Explicit reconciliation over post-hoc documentation:** Specifications govern implementation, and changes in intent require reconciling affected artifacts rather than silently rewriting history or tolerating drift.

---

## 3. Initial Session Prompt for Codex

> "Read `AGENTS.md`, `dev/goals/project-purpose.md`, and `vignettes/rep-research-ai.Rmd`. Using the attached **Documentation Update Handoff: Revise `vignettes/rep-research-ai.Rmd`**, compare the current vignette against the updated `project-purpose.md` and the five core themes in the handoff. Either confirm there are no conflicting requirements and draft the complete updated `vignettes/rep-research-ai.Rmd` directly in the working tree for my review, or ask any focused questions if you need clarification on tone, length, or cross-references first."
