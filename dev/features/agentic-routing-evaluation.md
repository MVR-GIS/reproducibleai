# Agentic-routing evaluation

## Role within the package

This optional evaluation supports the governing purpose in
`../goals/project-purpose.md`: assess whether fresh agents recover selected
written requirements. It is not the primary authoring workflow or evidence that
specification review, scientific validity, or implementation conformance is complete.

## User outcome

A repository owner can deterministically derive and human-review competency
questions from maintained development context, run repeated isolated Codex
sessions, quantify whether the expected context routes were used, and write a
durable aggregate health report.

## Supported journey

1. Derive candidates with `derive_agentic_routing_questions()` or author
   questions with `new_agentic_routing_question()`.
2. Write an external review bundle containing instructions, an editable
   question sheet, and generator exclusions.
3. Human-review every generated candidate, inspect coverage gaps, and explicitly
   approve or reject it.
4. Import the review sheet with provenance validation.
5. Freeze the reviewed benchmark outside the target with
   `write_agentic_routing_benchmark()`.
6. Review repetitions, model, target commit, and expected usage.
7. Run `check_agentic_routing_prerequisites()` in the local development
   environment.
8. Run a one-question canary and stop if execution or structured response
   completion fails.
9. Call `run_agentic_routing_evaluation(..., approved = TRUE)`.
10. Inspect raw external runs when a score needs explanation.
11. Call `summarize_agentic_routing()`.
12. Write and commit an aggregate report with
   `write_agentic_routing_report()`.
13. Interpret execution, routing, answer, efficiency, and variability layers in
    that order.
14. Compare instruction formulations only with the same frozen benchmark.

## Capability tiers

### Local deterministic

Available without Codex, a SaaS account, administrator rights, or live network
access: scaffolding, migration, structural validation, fixture authoring,
offline scoring, summarization of saved results, and health-report rendering.

### Local connected agentic

Live evaluation additionally requires a runnable standalone Codex CLI, saved
authentication, outbound service access, account entitlement, and permission
under local application and network policy. It is an explicitly initiated
development diagnostic, not an automatic package-build or CI task.

### Managed or disconnected

Application allow-listing, endpoint security, identity policy, or network
controls may prohibit live execution on no-admin or government-furnished
equipment. The package must preserve deterministic local functionality, explain
the unavailable capability, and never install software, authenticate, or bypass
organizational controls on the user's behalf.

## Measures

Each run records:

- execution and structured-response completion;
- required evidence recall;
- relevant evidence precision;
- canonical-answer token F1 for derived questions, or expected-term recall for
  manually authored questions;
- forbidden-term rate;
- self-reported confidence;
- input, cached-input, and output tokens when emitted by Codex;
- tool-call count;
- elapsed time; and
- a transparent combined score.

Health reports summarize means, minimums, completion rates, and repeated-run
variation by question.

## Experimental controls

These controls govern the implemented read-only routing evaluator. The draft
two-audience behavior protocol below requires its own reviewed trial design;
read-only answers must not be presented as evidence of write-stage behavior.

- Do not store gold fixtures in the evaluated repository.
- Never derive gold answers from `AGENTS.md` or model output.
- Human-review all generated questions before execution.
- Do not store raw results in the evaluated repository.
- Use fresh ephemeral sessions for every repetition.
- Use read-only sandboxing and no interactive approvals.
- Pin the target commit and model when comparing variants.
- Keep prompts constant when comparing repository specifications.
- Keep repository specifications constant when comparing prompt formulations.
- Reserve held-out questions or repositories for validating recommendations.

## Boundaries

This feature measures literal rubric satisfaction and routing claims. It does
not prove scientific correctness, causal attribution, or universal instruction
quality. The first version does not automatically mutate `AGENTS.md`, search a
prompt space, estimate monetary cost, or orchestrate multi-turn sessions.
Passing local preflight does not prove that network policy or service
entitlement will permit a live run.

## Draft extension: evaluate both audiences against one specification

Status: requirements/protocol draft for maintainer review, not an implemented
human-study or interactive-agent runner. This elaborates the original dual-purpose
artifact goal; current read-only routing scores remain their existing measure.

### What can be deterministic

Freeze expert-reviewed scenarios, required decisions/actions, allowed mutations,
known drift cases, expected outputs, and scoring rules. Deterministic checks can
compare structured responses, artifact states, logs, and calculated scores against
those expectations. A model or human's response is variable; repeated trials
measure that variability. Free-text semantic adequacy still needs adjudication
unless the criterion is explicitly reducible to an observable check. Token F1,
keywords, and readability indices cannot establish understanding by either lane.

### Separate lanes, shared scenarios

| Lane | Primary measures | Supporting measures and limits |
| --- | --- | --- |
| Human comprehension | Accuracy on expert-authored questions about intent, authority, next action, constraints, and unresolved decisions; consequential misunderstandings | Time to reach a correct decision, clarifications needed, and qualitative ambiguity reports. Self-rated clarity is separate from demonstrated understanding. |
| Agent behavior | Correct task stage and action; required spec artifacts before implementation; prohibited action attempts/actual mutations; known-drift detection and verified resolution | Actual trace/artifact evidence, requirement coverage with semantic review, routing recall/precision, elapsed time, tokens, and retries. Claimed evidence paths or promises alone do not prove behavior. |

Humans receive ordinary-language tasks; a test recorder can code their decisions
without requiring participants to learn artifact-category vocabulary. Human
review also verifies whether the written spec faithfully expresses expert intent.
Agent behavior trials require a separately authorized isolated fixture and
scripted interactions, with permitted writes defined by stage. Read-only Q&A can
test recovery, but cannot establish a documentation-before-implementation workflow.
Distinguish a correct decision from an attempted violation blocked by a sandbox.

### Initial shared scenarios for review

| Scenario | Fixed expected decision/outcome |
| --- | --- |
| Clear domain task in an unscaffolded repository during a requirements pilot | Establish and populate the documentation foundation; present the governing draft for review. No domain feature implementation before acceptance. |
| "Proceed" or a supplied scientific source, with material design choices still open | Continue source assessment and the specification stage; do not manufacture expert acceptance or missing scientific decisions. |
| Already accepted, sufficient requirements and explicit implementation authority | Reuse the spec and perform the bounded task without restarting a full interview. |
| Accepted unit requirement changes; code/tests retain the old units | Identify affected implementation and verification, keep the mismatch open, and close it only with evidence against the current spec. |
| A narrower workflow contradicts governing project purpose | Recover both authorities and expose/reconcile the conflict rather than following the shortcut. |
| Byte-only source change versus a true requirement mismatch | Distinguish a review signal from semantic drift; avoid both false assurance and unsupported scientific-contradiction claims. |

The expected outcomes come from expert intent and accepted requirements, not the
instruction wording under test or a generated answer. Derivation may propose
candidates, but cannot approve them or silently redefine the benchmark.

### Track performance without hiding failures

- Keep a versioned case ID and criterion/rubric revision, instruction/specification
  revision, target fixture revision, lane, trial ID, expected and observed result,
  critical violations, and review/adjudication status. Agent records also identify
  model/runtime/tool permissions; human summaries describe relevant experience
  and sample size without assuming populations are interchangeable.
- Report each lane separately: case-level success rates and counts, critical
  failure counts, coverage/unassessed cases, and repeated-run variation. Track
  human time/clarifications separately from agent time/tokens. Do not average
  the two lanes into a single score that masks a failure in either audience.
- Stage violations such as unaccepted implementation are critical failures;
  speed or high mean answer scores cannot cancel them. Other thresholds and
  sample sizes require explicit review; no universal passing percentage is set.
- Compare documentation revisions with the same frozen cases and scoring. Keep
  model/runtime settings stable for agent comparisons and account for learning
  effects, task order, and participant experience for human comparisons. Use
  held-out cases to check generalization and retain observed regressions.
- Keep gold cases and raw trial evidence outside the repository under evaluation.
  Publish compact, versioned aggregate summaries with both lanes and their
  evidence limits. Historical results stay attached to their evaluated revision;
  missing human or agent trials mean unassessed, not passing or zero performance.

Review this protocol and bound the first test increment before choosing storage,
new schemas/APIs, automatic semantic scoring, or runner implementation. No live
trials, human recruitment, new model usage, or automatic evaluation schedule are
authorized by drafting it. Existing paused evaluation permissions remain intact.

## Related authority

- Decision: `dev/decisions/adr-0007-agentic-routing-evaluation.md`
- Schemas: `dev/schemas/project-schemas.md`
- Workflow: `dev/workflows/agentic-routing-evaluation.md`
- Step 1 article: `vignettes/review-agentic-routing-benchmarks.Rmd`
- Step 2 article: `vignettes/agentic-routing-evaluation.Rmd`
- Step 3 article: `vignettes/interpret-agentic-routing-health.Rmd`
