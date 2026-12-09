# SDD ecosystem research: reconciled assessment

- **Status:** reconciled research input; priorities 1–2 accepted as a documentation increment on 2026-12-09. Other research suggestions confer no implementation authority.
- **Original research:** 2026-12-08, generated in Google Gemini AI Mode with limited repository access, as confirmed by the maintainer.
- **Reconciliation:** 2026-12-09.
- **Authority:** [project purpose](../../goals/project-purpose.md) and existing owning requirements govern. This checkpoint is not an accepted feature specification or an instruction to implement its research suggestions.
- **Owning package requirements:** [SDD alignment and interoperability](../../features/agentic-context-standard.md#sdd-alignment-and-interoperability).

## What the research contributes

The useful observation is overlap with specification-driven development:
maintained intent, project rules, feature requirements, review, implementation,
and verification. The maintainer reports developing reproducibleai independently.
That history does not establish identical architectures, priority over other
projects, universal industry consensus, or an unoccupied market niche.

The package's emphasis remains helping experts write and review the governing
specification, preserving scientific reasoning and institutional knowledge, and
bringing implementation into line when accepted intent changes. SDD terminology
can help colleagues recognize that approach. It does not change package direction
or justify a competing agent runtime.

The original handoff's categorical market comparisons and “adopt”/“immediate
action” wording are superseded by this assessment and the linked owner. Git
retains the original research text. Claims about productivity, universal agent
compliance, or scientific validity require evidence beyond market resemblance.

## Reconciliation with actual package behavior

| Research suggestion or claim | Repository evidence and disposition |
| --- | --- |
| Scientific provenance is the purpose. | Source authority is important, within the broader expert-authored, specification-governed purpose. Source ledgers and citation tools are optional; they are not onboarding prerequisites. |
| Evidence checks link every analytical claim to verified authority. | [Context evidence](../../features/requirements-and-domain-context.md) and [the checker](../../../R/context-evidence.R) cover caller-declared links, local file-change checks, bounded metadata, and review states. They neither discover every claim nor determine whether a source supports it; external sources remain unchecked. |
| The framework forces agents to obey scientific constraints. | Instructions express obligations; they do not enforce them mechanically. [Routing evaluation](../../features/agentic-routing-evaluation.md) offers scoped observations, with human comprehension and agent behavior assessed separately. No universal effectiveness result follows. |
| Everything runs locally with no external requirements. | Core deterministic scaffold/update/validation tools require no AI service. [Package metadata](../../../DESCRIPTION) separately declares optional Quarto/rendering, Git updater-application, and live Codex-evaluation requirements. An authorized AI platform remains necessary for live agent work. Workstation permission and productivity are not guaranteed. |
| A human-readable specification renderer is still in progress. | [Specification-book tooling and local presentation adoption](../../features/specification-book.md) are delivered. Reader navigation, provenance distinctions, framework framing, source snapshots, and pkgdown integration already exist. Maintain those owners rather than opening a second renderer project. |
| An embedded-resource setting creates a single-file book. | The current book is an offline multipage product. Embedding page resources does not merge all chapters, references, and downloads into one artifact. A single-file deliverable needs a demonstrated sharing need and separate requirements. |
| Instructions alone establish conformance. | Instructions express obligations; agent/human review must assess meaning and evidence. The accepted [lightweight drift-review direction](../../features/requirements-and-domain-context.md#drift-detection-and-resolution) preserves the alignment goal while stopping bespoke checker development. Existing deterministic tools supply bounded facts. |
| Two one-line pointer files are a trivial safe extension. | Current scaffold profiles, immutable generations, manifest ownership, and updater path restrictions must be reconciled first. Native tool discovery may make files unnecessary. The draft explains why automation is conditional. |

## Primary-source crosswalk

Checked 2026-12-09. These are conceptual correspondences, not format converters
or verified behavioral compatibility. Vendor documentation can change.

| Layer | reproducibleai | External evidence and implication |
| --- | --- | --- |
| Instruction entry | Root/nested `AGENTS.md`, routing to existing owners. | [AGENTS.md](https://agents.md/) is an open instruction format, not a complete lifecycle or proof of compliance. |
| Requirements before code | Expert-owned purpose/features, accepted design, implementation, verification, and reconciliation. | [GitHub Spec Kit](https://github.com/github/spec-kit) describes specification, plan, tasks, implementation, and stepwise review. Shared goals do not imply identical directories or exclusion of scientific domains. |
| Kiro context | Reuse the same governing documents. | [Kiro steering](https://kiro.dev/docs/steering/) documents native AGENTS support across its surfaces and steering configuration. Discovery/settings still need checking; support is not zero-conflict obedience. |
| Claude Code context | Prefer native discovery where supported; retain one specification. | [Claude memory](https://code.claude.com/docs/en/memory) documents native AGENTS support from v2.1.277, affected by configuration and existing CLAUDE files. Where a fallback is needed, a supported import differs from a plain-language pointer. Creating a CLAUDE file can change discovery; do not add one by default. |
| Copilot context | Check the actual client and feature before choosing an entry file. | [Copilot custom instructions](https://docs.github.com/en/copilot/concepts/prompting-and-context/custom-instructions) documents differing support across surfaces. Repository-wide instructions and agent instructions are distinct mechanisms. An IDE name alone is insufficient evidence of support. |
| Execution | External platforms execute under reviewed requirements. | Native task lists, hooks, skills, and runtime features may be useful to their users. They are not disproven or obsolete because this package uses maintained owners and concise checkpoints. |

OpenSpec, BMAD, Spec Kitty, and the named spec-viewer projects remain research
leads, not assessed package dependencies or verified capability comparisons.
This reconciliation does not establish their release dates, maturity, scientific
suitability, or interoperability. Inspect primary sources if a concrete proposed
change later depends on them; avoid a broad competitor audit without that need.

## Dispositions and order

1. **Accepted:** accurate public SDD positioning and capability boundaries.
2. **Accepted:** AGENTS.md-first interoperability guidance in the existing
   documentation-first article, including a small optional real-project check.
3. **Deferred:** automatic adapter generation. Prefer native support rather than
   adapters for every vendor. An exceptional thin reference for an already
   compatible platform, such as Kiro, requires a demonstrated integration need
   and review; no adapter files or settings changes are applied by this increment.
4. **Current disposition:** preserve the core drift-prevention goal through
   lightweight agent/human review. Bespoke checker development is stopped;
   the owning feature records the accepted simplification and prototype evidence.
5. **Defer:** single-file export, further presentation redesign, parallel change
   directories, or additional task/skill structures until ordinary project use
   demonstrates a requirement. Do not duplicate the current specification or
   adopt a mandatory EARS/Gherkin representation.
6. **Keep outside package scope:** an agent runtime, service integration required
   by core functions, and claims of automatic scientific enforcement.

The [owning requirements](../../features/agentic-context-standard.md#sdd-alignment-and-interoperability)
define accepted scope, affected files, acceptance, and implementation boundaries.
No adapter files, API/default changes, live trials, or automatic ecosystem
monitoring are authorized by this research. Revisit external documentation when
a concrete adoption requires it; no recurring schedule is created.
