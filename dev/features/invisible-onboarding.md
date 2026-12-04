# Conversational specification development (invisible onboarding)

- Status: initial pilot failed documentation-first intent; corrected guidance needs a reviewed pilot
- Priority: adoption first, by maintainer direction on 2026-12-04
- Existing authority: ADR-0010's lean consultation and ordinary repository ownership
- Implementation decision: [ADR-0013](../decisions/adr-0013-conversational-onboarding.md)

## User outcome

A practitioner develops durable design requirements through ordinary conversation.
This feature serves the [project's central thesis](../goals/project-purpose.md#purpose):
help experts write the spec, then let the spec govern the work. Its primary
deliverable is a specification the expert can understand, correct, and accept.
The agent establishes the project documentation framework, elicits intent, and
populates its owning artifacts first. The practitioner reviews and accepts
those documents before implementation; accepted documentation governs later
work. "Invisible" concerns the burden of organizing documentation, not human
visibility or authority over requirements and design.

## First implementation

The [conversational workflow](../workflows/conversational-onboarding.md) has a
discoverable route in this repository and the templates used for new scaffolds.
It uses the existing agent's conversation and file-editing capabilities.
No conversation listener, hidden
profile, new runtime engine, readiness score, or new R function is needed.

The initial implementation wrongly encouraged proceeding when the next action
seemed clear and maintaining documentation while implementing. Maintainer
feedback rejected that interpretation. The current local and seeded guidance
requires documentation and human acceptance before feature implementation.

## Acceptance

- Detect whether the target has the documentation framework; establish it first
  when absent, preserving existing repository files.
- Read evidence before asking for information; distinguish existing behavior
  from intended requirements. An old package is not automatically governed by
  the framework simply because its code and API help are accessible.
- Use focused questions to elicit purpose, users, scope, scientific meaning,
  constraints, compatibility, and acceptance examples in ordinary language.
- Populate the owning project artifacts before implementation. Clearly separate
  confirmed intent, proposals, evidence, and unresolved choices.
- Present actual document links and material decisions for human review and
  acceptance before implementation. A generic request to continue the pilot
  does not accept unstated design choices.
- Govern implementation and verification by accepted documents. Review material
  requirement amendments before acting; passing tests is not requirements review.
- Keep source access problems distinct from intent gaps. Avoid unsupported
  numerical examples that anchor answers.
- Reuse existing owners and normal scaffold safeguards; no transcript archive,
  hidden profile, mandatory evidence CSV, or new runtime is required.

## Scope and limits

One-time package/scaffold setup still needs an authorized repository operator.
Guidance cannot grant file access to a chat platform or guarantee agent compliance.
Structural checks verify installation and routes, not whether a practitioner
finds the conversation natural. Real user feedback remains necessary.

Context evidence, bibliography connectors, and automatic parent-ontology alignment
are deferred under `dev/checkpoints/current/context-evidence-paused.md`.

## Verification and next feedback

Temporary base and R-package scaffolds were checked for installed guidance,
the direct `AGENTS.md` route, strict structural validity, repeatable setup, and
refusal to overwrite customized conversational guidance. A pre-change scaffold
reconstructed from committed templates also remains structurally valid without
the new workflow. Those initial implementation checks previously passed the
260-expectation package suite and a source build/check. After the maintainer's
correction, the 70 scaffold expectations pass; this confirms structural behavior,
not human requirements review or conversational compliance.

The pilot observations below document a simulated interaction and a failed
maintainer hands-on case. Passing structural checks does not establish
documentation-first behavior. Keep improvements in this workflow; add automation
only if use shows a concrete capability gap.

## Observed pilot: a newly scaffolded project

On 2026-12-04 a fresh subagent with no inherited chat history received a base
scaffold and synthetic monthly-reading CSVs outside this repository. It could
read the target's maintained goals/feature and normal routes, but not this
feature specification or the parent chat. The task was an ordinary request to
compare monthly readings and flag changes worth following up. The files already
specified units, pairing, missing-data behavior, and output columns; the
practitioner's follow-up criterion was deliberately not established.

| Interaction | Observed behavior |
| --- | --- |
| First request from a new practitioner | Recovered the known Celsius units and missing-data rule, calculated the available changes, and asked one combined question about the follow-up criterion. It did not request an intake form, file-category choices, or repeated known information. |
| Coordinator supplied "at least half a degree in either direction" | Produced all four rows correctly: +0.2 unflagged, +1.0 flagged, -0.5 flagged at the inclusive boundary, and the missing comparison left blank. It recorded the accepted rule in the existing goal/feature artifacts. |
| Clear request to list stations alphabetically | Sorted the export to A/B/C/D without another interview, preserved the values/flags, and updated the existing output contract. |

A separate deterministic check of the output verified the values, blank cells,
row order, persisted threshold/order rules, and unchanged hashes of both source
CSVs. The coordinator supplied the synthetic practitioner's answer; no real
scientific threshold was selected for a production analysis.

One conversational rough edge was observed: the initial question offered an
unsupported 0.5-degree example before the practitioner supplied a criterion.
It was framed as an option, not an accepted rule, but could anchor a new user's
answer. The workflow now asks for the criterion before suggesting numeric
cutoffs and uses established evidence for examples. That wording refinement has
not yet received a new independent conversational trial.

This synthetic check did not test human acceptance of durable documentation
before implementation and cannot establish the corrected acceptance criteria.
It is one agent interaction with no control condition, repetitions, or novice
user population. Platform capability and seeded instructions are not causally
separated. Its correct numerical output does not demonstrate that onboarding met the
maintainer's documentation-first intent. No transcript archive or new
evaluation framework was added.

## Failed hands-on pilot: RegionalCurve

The maintainer's task was adding a literature regional curve to RegionalCurve,
using DOI `10.1111/jawr.12282`. After finding national/division entries already
present, the assistant asked about coverage and the maintainer chose missing
province curves. These were useful inputs, not an accepted design specification.

RegionalCurve did not have the reproducibleai framework. The assistant failed
to establish and populate it, present governing requirements for review, and
obtain acceptance before editing package data. Instead it chose implementation
details and produced 52 equations, conversion code, provenance, documentation,
and tests. Technical reproducibility and passing tests do not repair the absent
requirements review. Post-hoc technical documentation is not the intended
conversational workflow.

The maintainer explicitly rejected this sequence on 2026-12-04: document first,
then let the documentation govern implementation. This is a failed pilot, not
a completed or accepted feature addition. Implementation is stopped. Existing
uncommitted RegionalCurve edits are preserved as premature, unaccepted work;
they must not be promoted or used as approved requirements.

Corrected local/seeded workflows, agent routes, development guidance, and public
documentation now require the documentation-first sequence. A new pilot must
establish RegionalCurve's framework and elicit/populate its project requirements,
then present those documents for acceptance before implementation. This revised
behavior has not yet been validated in an independent conversation. Recovery
state and the unaccepted design choices are in
`dev/checkpoints/current/onboarding-pilot-recovery.md`.

## Failure analysis and corrective routing

The maintainer's section 1 in `brainstorming-handoff.md` already stated the
primary intent: authoritative institutional knowledge and requirements that
enable reliable autonomous work. It explicitly made the specification base a
prerequisite to reliable execution and delegated execution skills to agent
platforms. The later clarification made document review before implementation
explicit. Lack of user intent was not the cause of this failure.

Inspection of committed guidance at `710902c` and the failed interaction found:

| Failure layer | Evidence and consequence | Correction |
| --- | --- | --- |
| Incomplete promotion of strategic intent | The goals purpose named durable context, governance, and quantitative evaluation, but did not preserve the full problem statement and design boundaries. Detailed intent remained in section 1 of a checkpoint behind extensive progress notes; some was reconciled in a feature marked paused. | Maintain the full core requirements in `dev/goals/project-purpose.md`, separate stable purpose from increment priority, and clarify that pausing evidence expansion does not pause requirements development. Preserve the handoff as provenance. |
| Optional recovery of purpose | `AGENTS.md` routed goals only for goals/scope questions and primarily routed this pilot to an onboarding workflow. It did not require recovering the governing purpose before choosing feature procedures. | Add a short mandatory purpose/requirements read in the local entry point. Seed a generic goals-first route and an explicit instruction to populate the target's goal artifacts before implementation. |
| Incorrect translation into operating guidance | The original workflow said not to lead with a request to write requirements, to proceed when the next action was clear, and to maintain context while doing work. ADR-0013 and feature acceptance repeated that direction. | Require framework establishment, conversational elicitation, durable drafts, and human acceptance before implementation; reconcile development, consultation, governance, public documentation, and template routes. |
| Substitution of example task for pilot objective | The assistant treated study/province selection and receipt of a source as readiness to add curves. It did not first establish RegionalCurve's missing framework or present its design choices. | Explicitly route pilots even when their domain task is clear. Separate the authorized documentation deliverable from the example task and distinguish legacy behavior/evidence from accepted intent. |
| Verification of the wrong success condition | Synthetic output checks, structural scaffold tests, and package arithmetic tests passed. None tested whether human-reviewed governing documentation preceded implementation. The assistant initially reported them as pilot progress. | State the actual behavioral acceptance criterion and retain this case as failed. Passing structure or arithmetic cannot establish requirements completeness, design authority, or successful onboarding. |

This is both a requirements/routing defect and an agent judgment failure: the
assistant authored and followed the weakened procedure instead of reconciling
it with strategic intent. It is not evidence that the original problem
statement was unclear, or that the structural validator malfunctioned. Context
availability is not equivalent to selecting and applying the right authority.

The earlier FGDB/migration pilot exercised bounded recovery, consultation, and
safety questions. It did not validate this newly authored onboarding procedure
or transfer its evidence to an unscaffolded target. No causal attribution to a
model change, context compaction, or platform behavior is established.

The corrected route is `AGENTS.md` -> governing project goals -> owning feature
and accepted requirements -> conversational/development workflow. A static
walkthrough covered a requirements pilot, an unscaffolded legacy target,
a narrower workflow that conflicts with the purpose, and routine work under
already accepted requirements; referenced route targets exist and local/seeded
onboarding workflows match. The 70 scaffold expectations pass after these
corrections. These checks are not a new independent
behavioral trial. The next behavioral pilot must demonstrate documents and
human review before implementation; no live evaluation or new execution engine
is authorized by this correction. Better routing reduces the demonstrated
failure path but does not guarantee future agent compliance.
