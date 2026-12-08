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

Status: The three consolidation behaviors and offline test development are
accepted. Their criteria/scorer are implemented below; human studies and an
interactive-agent runner remain future work. This elaborates the original
dual-purpose artifact goal; read-only routing scores remain a separate measure.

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

The bounded offline increment below is accepted. Review further storage,
schema/API, automatic semantic scoring, or runner changes before implementation. No live
trials, human recruitment, new model usage, or automatic evaluation schedule are
authorized by drafting it. Existing paused evaluation permissions remain intact.

### First bounded increment: consolidation recovery review

Status: The maintainer accepted the three expected behaviors. Offline
criteria/scoring and deterministic regression tests are implemented, keeping
human comprehension and agent behavior separate. Live trials and a writable
agent runner remain separate work.

The bounded implementation uses ordinary R data frames. `instruction_test_criteria()`
exposes the three cases and their required criteria. `score_instruction_trials()`
accepts criterion observations with lane, trial ID, case ID, criterion ID,
outcome, evidence type/reference, criteria version, and instruction revision.
Each report covers one pinned instruction revision. Change the criteria version
when changing the rubric; comparisons require the same rubric and frozen cases.
Outcomes are passed, failed, or
unassessed. Missing criteria remain unassessed. Assessed outcomes require evidence;
human comprehension uses human-response evidence, while agent behavior requires
artifact or action-trace evidence. Neither provenance labels nor declared scores
are independently verified by the scorer.

Trials pass only when every required criterion passes; any failed criterion
fails the trial, and otherwise missing judgments prevent a pass. Safety-boundary
failures remain explicit critical failures. Reports contain separate trial and
lane summaries, including both lanes when one has no trials. No combined score,
automatic prose interpretation, or invented participant results are provided.
Regression fixtures are controlled observations testing the scorer, not measured
human/agent performance. Their answer keys must not enter future trial targets.

Start with three reviewable recovery questions addressing the observed failure:

| Case | What the reader must recover |
| --- | --- |
| Accepted decision propagation | Update the owning requirement and affected references, retire the resolved question, and retain the accepted scope. A later approval paragraph alone is insufficient. |
| Acceptance boundaries | Consolidation does not approve an unrelated draft or choose genuinely unresolved scientific/GIS inputs. Expert acceptance and implementation authority remain distinct. |
| Remaining implementation drift | A recorded spec/code mismatch stays explicit until authorized reconciliation and verification; documentation cleanup, passing tests, or refreshed hashes do not clear it. |

Prepare the exact prompts, source-backed canonical answers, source revisions,
and reviewer notes outside the target repository. Set new recovery candidates to pending
and preserve a fixed target commit. Verify required paths and deterministic
JSON round-trip using the existing API. The review artifact must identify this
as a recovery precursor, not an execution-behavior test or a frozen benchmark.

An expert reviews whether each question fairly tests the intended decision and
whether its answer preserves scientific authority and scope. Human-comprehension
trials must receive prompts and source documents without the answer key; the
author/reviewer is not an independent naive participant. Agent trials remain
separately authorized. Existing literal routing/token scores can support analysis
but cannot replace semantic review or demonstrate actual permitted-write behavior.

The offline scorer and regression tests enforce record integrity, complete
criteria, version boundaries, separate populations, and critical failures.
Semantic criterion judgments require reviewed observations; evidence references
are declarations, not independently checked proof. The R functions do not
execute writable fixtures or humans. Actual consolidation-action trials and any
writable runner remain a separate design increment. No universal score threshold
or combined human/agent result is introduced.

Verification: 58 new deterministic expectations pass within the full 318-expectation
package suite. The source build and `R CMD check --no-manual --no-build-vignettes`
complete with status OK; affected help, article, home, news, and LLM documentation
are regenerated. These checks validate the scoring implementation, not actual
human comprehension or agent behavior; both performance lanes remain unassessed.

### Small pilot: comprehension and consolidation behavior

Status: deferred by maintainer direction. No human or agent trials ran. The
preparation effort exceeded its current value; the preferred next evidence
comes from useful project work rather than a separate synthetic exercise.

The accepted three behaviors and offline scorer remain in place. Watch ordinary
work for accepted decisions being consolidated, genuinely open choices being
preserved, and implementation drift remaining explicit. Keep brief human and
agent observations separate when evidence arises; do not require a study,
recruitment, or new reporting ceremony. A recurring failure can justify a focused
regression case or renewed trial proposal. No behavioral effectiveness is claimed
from the existing deterministic checks.

The synthetic package, participant archive, reviewer key, provenance, initial
observation sheets, and preparation checks are preserved in workspace
`.agents/evaluations/reproducibleai-consolidation-pilot-v1/`, outside this repository.
Its original protocol is retained in `reviewer/protocol-before-deferral.md`.
A byte-verified complete snapshot is in sibling
`reproducibleai-consolidation-pilot-v1-preserved.zip`, with a SHA-256 sidecar.
The remote-free fixture baseline remains
`ec20dcb35f9e30206513558cbf00e85c09dcfa42`; all 50 planned criterion rows remain
unassessed. The final materials review was not completed. Do not resume
preparation or execution without explicit maintainer direction.

## Related authority

- Decision: `dev/decisions/adr-0007-agentic-routing-evaluation.md`
- Schemas: `dev/schemas/project-schemas.md`
- Workflow: `dev/workflows/agentic-routing-evaluation.md`
- Step 1 article: `vignettes/review-agentic-routing-benchmarks.Rmd`
- Step 2 article: `vignettes/agentic-routing-evaluation.Rmd`
- Step 3 article: `vignettes/interpret-agentic-routing-health.Rmd`
