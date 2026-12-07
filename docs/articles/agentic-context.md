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

## First deliverable: a reviewable written spec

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
with broader tooling still to develop.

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
