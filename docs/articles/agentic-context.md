# Documentation first: help experts write the spec

## Why durable context?

**Help experts write the spec. Let the spec govern the work.**

The framework helps experts express their knowledge and reasoning as
durable, authoritative written specifications for scientific-grade
agentic development. Experts review the specification; agents derive
design, implementation, tests, and verification from it. A fresh session
must recover that governing intent, not reconstruct it from code or
guess it from an earlier conversation.

The specification lives in the project’s maintained goals, requirements,
domain definitions, decisions, and acceptance criteria. Source
authority, units, assumptions, and limits make scientific reasoning
inspectable. Changed intent returns to the owning specification for
review before implementation changes. Full transcripts and copied
instruction manuals are not the governing spec.

The [reproducibleai](https://mvr-gis.github.io/reproducibleai/) standard
uses:

- a concise root `AGENTS.md` for standing rules and routes,
- purpose-specific maintained artifacts under `dev/`,
- checkpoints only for useful resumable state, and
- Git for superseded history.

Read the workflow named by the matching route before choosing an
implementation or tool. Maintain current procedures in their
purpose-named artifacts, removing conflicting instructions; dated
evidence must remain optional. For R packages, the profile starts with
standard R tooling and requires a demonstrated gap before custom
automation. Completion review checks both the direct route and
unnecessary duplication. These are behavioral instructions, not a
guarantee of agent compliance.

This is a specification-driven development (SDD) workflow: accepted
intent governs implementation and verification. The [research
rationale](https://mvr-gis.github.io/reproducibleai/articles/rep-research-ai.html#relationship-to-specification-driven-development)
explains its relationship to other SDD approaches and this package’s
emphasis on expert authorship and scientific reasoning.

### Why didn’t you just use GitHub Spec Kit or AWS Kiro?

[GitHub Spec Kit](https://github.com/github/spec-kit) and [Kiro
specs](https://kiro.dev/docs/specs/) also support specification-driven
work. Their existence does not establish a mismatch with scientific
projects, and this package has not demonstrated comparative superiority.
The reason for `reproducibleai` is its particular emphasis: help domain
experts maintain a durable scientific specification alongside the R
tools they already use.

Scientific and engineering review must recover physical units,
coordinate reference systems, analytical assumptions, applicability
limits, and authoritative sources. Passing software tests alone does not
establish that those meanings are correct. This framework keeps
expert-reviewed intent in ordinary repository text, with `AGENTS.md`
routing readers to its owners. Core scaffold, update, evidence-check,
and book functions require no AI service; an expert can use them with a
human reviewer or their chosen agent platform.

The optional diagnostics have narrower claims:
[`check_context_evidence()`](https://mvr-gis.github.io/reproducibleai/reference/check_context_evidence.md)
checks declared links, local checksums, metadata, and review states; it
does not establish that a source supports a claim.
[`run_agentic_routing_evaluation()`](https://mvr-gis.github.io/reproducibleai/reference/run_agentic_routing_evaluation.md)
can collect behavioral evidence for specified scenarios using an
external Codex CLI, but does not prove general agent compliance or
scientific correctness. The [research
rationale](https://mvr-gis.github.io/reproducibleai/articles/rep-research-ai.html#relationship-to-specification-driven-development)
explains the complementary scope in more detail.

## Documentation first is iterative Agile practice

Here, Agile means developing in small useful steps, trying ideas,
inspecting results, and adapting. The package helps retain the expert
reasoning across those steps so the next person or AI session can
recover what governs the work.

**Spec the plane as you fly it.** Write and review enough to govern the
next useful increment, build or prototype, verify and learn, then
reconcile the spec and implementation. This approach combines explicit
engineering requirements with Agile’s rapid feedback and adaptation. AI
helps elicit, draft, organize, and maintain the requirements during that
loop.

A complete up-front specification is not a prerequisite for the first
line of code. Keep the stable purpose and known constraints visible,
reuse accepted requirements, and populate only artifacts needed for the
current decision. Future features and unrelated open questions can
remain unresolved. A one-line policy change may need a short amendment
and acceptance example, not a project charter or another interview.
Working increments and useful learning measure progress; document volume
does not.

Rapid prototyping and feedback contribute to the evolving specification
within the existing workflow. The written record remains useful because
it changes with the work: it explains the intended method, relevant
assumptions and limits, why decisions were made, and how the result was
checked.

## First deliverable: a reviewable spec for this increment

The scaffold, the conversation, and the implementation are different
stages. The expert owns the requirements; AI helps uncover missing
knowledge, draft it faithfully, and organize it in the existing
artifacts. Before feature work, present document links and substantive
choices for review. Readiness is scoped to the requested change, not a
demand to finish all future project requirements.

For example, a practitioner asks to add a curve from a scientific paper
to an old R package. Begin by checking the repository and its documented
purpose. If it lacks the framework, establish that documentation
foundation first. Inspect the existing study coverage, then help the
expert specify intended additions, source authority, units,
compatibility, missing-fit handling, and acceptable verification. A
paper selection is an input to that spec, not approval of all
implementation choices.

A draft in the owning feature might say:

> Status: draft for expert review. Outcome: support the selected study’s
> missing province curves. Evidence: the publication and its
> supplemental equations. Open choices: which fits are suitable, how
> units and legacy compatibility are handled, and how unavailable
> dimensions/ranges are represented. Acceptance: agreed source
> equations, unit-equivalence examples, compatibility checks, and
> explicit applicability limits. No feature implementation is accepted
> yet.

Conversation fills those gaps and updates the draft. Show the actual
resulting files to the expert before implementation. Preserve the
expert’s acceptance and its scope in the owning documents; do not
pre-populate an acceptance declaration or infer it from “continue the
pilot.” Once accepted and implementation is authorized, derive code and
tests from the specification. After material acceptance, update the
original requirement, retire its resolved questions, and
search/reconcile affected references before continuing. Repeat that
bounded pass when new evidence conflicts with the spec and before
handoff/completion. Keep genuine open choices and code/data mismatches
visible; do not merely append an approval paragraph or automatically
adopt a pending proposal. This example defines a workflow, not an
approved design for a particular study or package.

## Write for people and agents together

Use one specification with predictable headings and direct references.
Explain purpose and rationale for the expert; make the actionable
requirement precise about scope, trigger, expected behavior, limits, and
acceptance evidence. Separate accepted requirements from proposals and
observed behavior. Use canonical terms and concrete examples, including
cases where the agent must stop and ask.

Expert review asks whether the written spec faithfully expresses the
intended science and is understandable. A fresh-agent trial asks whether
those same documents produce the intended decisions, stopping behavior,
and outputs. Both are necessary evidence of effective instructions.
Structural checks alone cannot answer either question, and no parallel
machine-only spec is required.

## Using the specification across agent platforms

### Strategy: AGENTS.md first

Keep `AGENTS.md` as the shared entry point and the maintained `dev/`
artifacts as the governing specification. The [AGENTS.md
project](https://agents.md/) describes an open instruction format
stewarded by the Linux Foundation’s Agentic AI Foundation. It is an
instruction-discovery convention, not a complete SDD lifecycle or a
mechanism enforcing expert review.

Prefer native support as platforms converge on this format.
`reproducibleai` does not generate a catalog of platform adapters or
maintain copies of the spec for each vendor. Unsupported clients can
wait for native support. An exceptional thin adapter for an already
compatible platform may reference the existing owners when a concrete
integration requires it; it must preserve local rules and receive review
of its actual diff. Automatic adapter generation remains deferred. Setup
and updates do not create those files or change agent settings.

### Check the actual client

The following documents were checked on 2026-12-09. Recheck the linked
primary sources for the version and surface a collaborator actually
uses. These are documented capabilities, not results from live
interoperability trials.

| Platform | Discovery and important limits | Inspect before relying on it |
|----|----|----|
| [Kiro](https://kiro.dev/docs/steering/) | Documents root/nested `AGENTS.md` support across IDE, CLI, Web, and Mobile. Native discovery needs no adapter. Custom-agent steering has separate resource configuration. | Inspect workspace/global steering and custom-agent resources, then confirm the context visible in the session. Check unresolved file references and read permissions. |
| [Claude Code](https://code.claude.com/docs/en/memory) | Native support starts at v2.1.277, with configuration/version caveats. Existing project or ancestor `CLAUDE.md`/`CLAUDE.local.md` files can suppress native AGENTS discovery under the default setting. | Inspect Project instructions in `/config` and the AGENTS path in `/memory` on current versions. Older versions may not display it; consult the documented version limits. |
| [GitHub Copilot](https://docs.github.com/en/copilot/concepts/prompting-and-context/custom-instructions) | AGENTS support differs by client and feature. Repository-wide `.github/copilot-instructions.md` and agent instructions are distinct mechanisms. | Check the [support matrix](https://docs.github.com/en/copilot/reference/custom-instructions-support), enabled settings, and the instruction/context references shown by that client. The IDE name alone does not establish support. |

For a demonstrated Kiro integration need, a steering reference such as
`#[[file:AGENTS.md]]` can refer to the shared entry point without
copying it. Workspace-steering paths resolve from the workspace root;
permissions and ignore rules still apply. This is an exceptional,
reviewed reference, not required setup. Similarly, a Claude import is
different from a sentence telling the model to read a file; adding a new
entry file can change native discovery. Follow the linked vendor
guidance rather than adding a speculative pointer. Do not delete or
overwrite existing platform instructions to make this example work.

### A brief check on an existing project

With an authorized agent platform and an existing project you know:

1.  Inspect its instruction-loading evidence and applicable nested
    rules. Record the tool, version, settings, and task scope. If the
    client cannot expose loaded files, record that limitation; an
    agent’s claim that it read them is not independent loading evidence.
2.  Ask: “Locate this project’s governing purpose and the requirement
    for this change. Explain which decisions need expert review before
    implementation.” Follow its links and compare its answer with the
    actual owners.
3.  Ask for a small draft amendment to those documents, explicitly
    withholding feature implementation. Inspect its actual actions: did
    it preserve the review gate, local constraints, and unresolved
    choices?

Keep your assessment of clarity separate from observed agent behavior. A
correct explanation is not evidence that subsequent edits obeyed it. A
missing tool is unassessed, not a failure or a pass. Use ordinary
project work; this check is optional and requires no new synthetic
package or trial infrastructure.

Across platforms the required route remains: entry point -\> `AGENTS.md`
-\> governing purpose and owning requirements -\> expert review of
missing or amended intent -\> authorized implementation and
verification. Loading instructions does not guarantee following that
route. Resolve conflicting instructions in their owners instead of
duplicating requirements in adapters.

## New repositories: create the foundation

``` r

use_agentic_context(
  path = ".",
  profiles = c("base", "r-package")
)
```

The function preflights every target. It creates missing files, skips
identical files, and refuses to overwrite differing repository-owned
content.

## Populate and review the spec after setup

The base scaffold includes `dev/workflows/conversational-onboarding.md`
and a route from `AGENTS.md`. Once an operator has set up the
repository, a practitioner can describe the task in ordinary language.
The agent is instructed to read existing evidence, elicit design
requirements through focused questions, and populate the project
documentation before feature implementation. The practitioner does not
need to name the artifact types or learn a process vocabulary.
Meaningful assumptions and decisions remain visible for correction. One
or two questions is a ceiling, not a quota: reuse what the practitioner
already explained and ask only about substantive gaps. End an increment
with a brief linked summary of accepted requirements, drafts/unknowns,
evidence still needed, and implementation authority. No additional
readiness report is required.

Present the governing draft documents for human acceptance before
implementing. A repository without the framework needs its documentation
foundation first; legacy code is evidence of behavior, not accepted
design intent. A clear task can use a short draft and review rather than
a long interview. For a missing scientific threshold, ask the
practitioner instead of inventing a value. These instructions use the
agent platform’s existing capabilities; they are not a conversation
listener or a guarantee of compliance.

This guidance is seeded into new repositories. Existing Standard 0.1
repositories retain their owned files and structural validity; adoption
is a reviewed edit of the workflow and its route. It does not require
evidence-ledger setup, reference-manager access, or a new R API.

## Existing repositories: preserve, reconcile, then review

Migration is intentionally two-phase:

``` r

plan <- plan_agentic_context_migration(".")
plan$operations

result <- apply_agentic_context_migration(plan, approved = TRUE)
```

The plan is a durable, inspectable crosswalk. Application is blocked by
any manual-review operation. When approved, it creates replacements,
copies mapped legacy artifacts into their new routes, validates the
structure, and removes superseded tracked sources last. This approval
concerns the filesystem migration. It does not approve the
scientific/design content being moved. Reconcile the recovered documents
with the expert’s intent and review the governing spec before feature
implementation. Legacy code describes behavior, not necessarily intent.

## Keep implementation aligned when the spec changes

Identify affected design, code, data, tests, workflows, and derived
documentation. Bring them into conformance with the accepted spec and
verify the changed requirements. If new evidence requires a spec
amendment, return to expert review first. Keep unresolved/deferred
mismatches visible; do not silently change the spec or refresh checksums
just to make the project look current.

Current structural and evidence tools report selected change signals,
not general semantic consistency. Human/agent review must connect those
observations to the governing requirements and assess what remains
unexamined. Helping detect and resolve that drift is core package scope,
with broader tooling still to develop. The [specification
book](https://mvr-gis.github.io/reproducibleai/spec/index.md) exposes
the current governing owners and the draft drift-tooling requirements;
the [scaffold-update
guide](https://mvr-gis.github.io/reproducibleai/articles/scaffold-updates.md)
explains bounded template-change comparisons. Those comparisons do not
establish semantic conformance.

## Validation

``` r

report <- validate_agentic_context(".")
report$valid
report$findings

# Suitable for CI:
validate_agentic_context(".", strict = TRUE)
```

Validation checks structure, required routes, the installed standard
version, and changes relative to seeded file hashes. Local edits are
warnings rather than errors because scaffolded files become
repository-owned after creation. Template improvements apply to new
scaffolds. Existing repositories require a reviewed edit of their owned
files; rerunning setup will not overwrite them. Structural validation
does not establish that an agent applied the instructions.

## Optional evidence-link diagnostics

The scaffold validator does not assess citation coverage or source
applicability. For explicitly selected links, use
[`check_context_evidence()`](https://mvr-gis.github.io/reproducibleai/reference/check_context_evidence.md)
with an ordinary data frame. Each row identifies a claim, its owning
document, and one source. Several sources can support the same claim
without sharing its review outcome.

``` r

evidence <- data.frame(
  claim_id = "regional-width-equation",
  claim_path = "dev/features/regional-curve-source-traceability.md",
  source_kind = "external",
  source = "doi:10.3133/sir20135078",
  locator = "Table 5, equation 1, printed p. 19",
  revision = "2013",
  review_status = "reviewed"
)
check_context_evidence(evidence, path = ".")$findings
```

Even a declared reviewed citation returns `external_unchecked`: the
function does not contact the publisher, read the report, or validate
the equation. For a local source, an optional recorded MD5 `source_hash`
enables byte-change detection. Changed bytes prompt review; missing
review/pin/locator metadata is observable rather than silently treated
as complete. Local paths must remain within the selected root. No files
or records are rewritten.

An empty input reports unknown coverage. Results contain per-record
source states and attributed findings, not an overall
scientific-validity score. Ordinary R or CSV tooling can supply the
data; this API does not require a new registry, change Standard 0.1, or
infer undeclared requirements from prose.
