# reproducibleai

**Help experts write the spec. Let the spec govern the work.**

[reproducibleai](https://mvr-gis.github.io/reproducibleai/) helps domain
experts turn their knowledge, reasoning, and authoritative sources into
durable written specifications for scientific-grade agentic development.
AI helps elicit, organize, and draft; experts own the intent and review
the specification. Design, code, tests, and verification then flow from
the accepted written spec. Changes in intent return to the spec for
review before implementation changes.

An accepted spec change requires affected code, tests, and derived
documentation to catch up. Remaining mismatches stay explicit until
reconciled and verified.

The specification preserves meanings, units, assumptions, constraints,
source authority, applicability limits, and acceptance criteria. One
human- and machine-readable artifact set lets fresh sessions recover
that reasoning and supports agent autonomy within reviewed boundaries.
The agent platform handles execution; this framework helps experts
define and preserve what governs it.

The package creates, migrates, and validates durable repository context
for reproducible AI-assisted development. Instead of copying chat
instructions and preserving transcripts as working context, it creates a
concise root `AGENTS.md` that routes work into maintained artifacts
under `dev/`.

The standard separates standing instructions from goals, architecture,
decisions, governance, workflows, schemas, feature specifications, and
concise checkpoints. Git preserves superseded history. The package can
also measure how effectively Codex follows those routes across repeated
isolated runs.

## Documentation first, one Agile increment at a time

**Spec the plane as you fly it.** Combine rigorous, reviewable
requirements with Agile’s rapid prototyping, working increments,
feedback, and adaptation. AI helps experts draft and maintain the
specification as the project evolves. Specify enough to govern the next
useful change, review it, build and learn, then update the spec and
affected implementation. Document volume is not progress.

For a scientist or engineer, that means a maintained account of the
question, intended method, assumptions, sources, design choices, and
verification. The agent helps turn ordinary technical conversation into
that record, then uses the reviewed record to guide further development.

This is not a long up-front requirements phase. Keep the stable purpose
and known constraints visible, reuse accepted context, and leave future
work open. There is no requirement to fill every scaffold artifact
before coding. A small change can need only a short amendment and an
acceptance example. Rapid prototyping and practical feedback inform the
evolving spec within the existing requirements-review and implementation
workflow.

The written specification is the maintained set of project goals,
feature requirements, domain meanings, decisions, constraints, and
acceptance criteria. It can span linked artifacts; the framework does
not require one giant spec.

Repeat the following loop for the current increment; these are not
project-wide phase gates.

| Within each increment | What makes the next action ready |
|----|----|
| Establish the foundation | An accessible repository and appropriate scaffold, preserving existing work. A valid scaffold is a place to write requirements, not evidence they are ready. |
| Help experts write the spec | Durable drafts that distinguish expert intent, source authority, observed legacy behavior, proposals, and open questions. |
| Review the spec | Experts can inspect and correct the actual documents; governing requirements are accepted for the bounded change. |
| Consolidate the decision | Update the original requirement, retire resolved questions, and reconcile affected references before continuing. Keep genuine unknowns and implementation drift explicit. |
| Implement from the spec | Authorized design, code, data, and tests derived from accepted requirements. Reuse those requirements without repeating an interview for routine work. |
| Verify and reconcile | Evidence that the work meets the current spec, with remaining mismatches explicit. Spec amendments return to review; affected code and tests must catch up. |

**Implementation follows the reviewed spec. Documentation written
afterward does not substitute for that review.** The agent platform
chooses how to execute within the spec; experts retain authority over
meaning and acceptance.

Natural-language requirements and routing are functional inputs to the
agent loop. Ambiguous or conflicting instructions can change scientific
outcomes even when code tests pass. Review their authority, consistency,
and resulting actions as engineering behavior, and distinguish
structural checks from behavioral evidence.

Repeat a bounded consistency pass when a material decision or
contradictory finding arises during development, and before handoff or
completion. Search the affected concepts and references, not just the
newest paragraph. A later approval must not leave earlier instructions
asking the same resolved question.

Start with [Write and review the
specification](https://mvr-gis.github.io/reproducibleai/articles/agentic-context.html).
The repository’s standing [purpose and
requirements](https://github.com/MVR-GIS/reproducibleai/blob/main/dev/goals/project-purpose.md)
govern feature work and the current plan.

## Installation

``` r

# install.packages("pak")
pak::pak("MVR-GIS/reproducibleai")
```

The core package is local-first. Scaffolding, migration planning and
application, structural validation, competency-question authoring,
offline scoring, summaries, and report rendering do not require a Codex
installation, cloud SaaS account, or administrator rights.

## Scaffold a new R package

``` r

library(reproducibleai)

use_agentic_context(
  path = ".",
  profiles = c("base", "r-package")
)

validate_agentic_context(".")
```

Scaffolding is deterministic and idempotent. Existing repository-owned
content is never overwritten. Next populate and review the specification
using the workflow above;
[`validate_agentic_context()`](https://mvr-gis.github.io/reproducibleai/reference/validate_agentic_context.md)
checks structure, not readiness to implement.

## Start with the work you need to do

After the one-time repository setup, open the project in a
repository-aware agent and describe the task in your own words, for
example:

> I need to compare two surveys and flag the changes that matter.

The seeded guidance asks the agent to read what the project already
knows, elicit design requirements through focused questions, and
populate the project documentation first. You review and accept the
governing documents before feature implementation begins. The agent
organizes your answers; you do not need to choose document categories or
learn requirements jargon. Existing code informs the draft but does not
substitute for accepted project requirements.

This is conversational guidance, not a background chat service. It
requires repository access and does not guarantee that every agent will
comply. Existing repositories can adopt the conversational workflow and
`AGENTS.md` route through reviewed edits; rerunning setup does not
overwrite owned files.

## Migrate an existing repository

``` r

plan <- plan_agentic_context_migration(".")

# Review the structured operations before changing the repository.
plan$operations

result <- apply_agentic_context_migration(
  plan,
  approved = TRUE
)
```

Planning is read-only: legacy content remains in place. Application
creates and validates replacements before removing superseded files.
Destructive operations are refused when a source is untracked, has
uncommitted changes, or requires manual review. Git eligibility and
source hashes are checked again at application preflight. This is not a
lock against later concurrent edits. A successful application writes the
migration report; a partial failure may leave changes without a
completed report or rollback. Migration approval authorizes those
filesystem operations, not the scientific/design content of moved
documents. Inspect and review their requirements before feature
implementation.

## Update an existing scaffold

``` r

plan <- plan_agentic_context_update(".")
plan                         # inventory, proposed actions, and blockers
plan$comparisons[["AGENTS.md"]] # exact old/local/target/candidate text and diff
# After reviewing and resolving the exact proposed changes:
result <- apply_agentic_context_update(plan, approved = TRUE)
```

The updater uses installed immutable generations, preserves
project-owned instructions, and requires reviewed reconciliation for
uncertain/customized content. Planning is read-only; application
rechecks scoped files/Git state and preserves unrelated work. No AI
service, credentials, or agent runtime is needed. See [updating a
scaffold](https://mvr-gis.github.io/reproducibleai/articles/scaffold-updates.html)
for manual resolutions, explicit deferrals, recovery, and current
boundaries.

## Lightweight review of specification drift

Helping detect and resolve drift is a core requirement: changes in the
accepted spec must identify affected implementation and verification,
and remaining mismatches must stay explicit until resolved. Current
tooling supplies partial signals: structural findings, changes from
seeded files, and checks of declared evidence links. It does not provide
general semantic spec/code conformance or automatic scientific
adjudication. Routing scores, matching checksums, and passing tests are
distinct evidence; none alone accepts a spec or clears drift.

Ask the existing repository-aware agent, or a human reviewer, to assess
one bounded feature against its accepted requirements, implementation,
and tests. Useful findings explain the governing requirement, observed
behavior, cited evidence, consequence, uncertainty, recommended
disposition, and any expert decision needed. Consistent explanatory
edits need no separate adjudication; unchanged files can still contain a
substantive mismatch.

The agent chooses investigative methods within the existing authority
and read-only/editing scope. Reconciliation follows the normal
specification-governed workflow. No package AI integration, new runtime,
mandatory ledger/report, or additional routine approval gate is
required. Bespoke drift-checker development is stopped. Evaluate the
usefulness of this guidance through ordinary project work; neither model
review nor passing tests guarantees semantic completeness.

## Specification books for expert review

Use an optional specification book to expose the full development record
to SME colleagues from early intent formation onward. Requirements,
contracts, decisions, drafts, and evidence remain in their existing
owners; the book provides detailed reading routes and an artifact
finder.

``` r

use_spec_book("path/to/project")
build_spec_book("path/to/project")
check_spec_book("path/to/project", strict = TRUE)
```

Setup preserves repository-owned configuration. Builds stage and
validate output, replace only an owned subtree, and report freshness
separately from acceptance or scientific conformance. Each book
functions independently of sibling repos. See the [book
workflow](https://mvr-gis.github.io/reproducibleai/articles/specification-book.html).

## Offline evidence-link checks

For the three accepted instruction-consolidation cases, use
[`instruction_test_criteria()`](https://mvr-gis.github.io/reproducibleai/reference/instruction_test_criteria.md)
and
[`score_instruction_trials()`](https://mvr-gis.github.io/reproducibleai/reference/score_instruction_trials.md)
to record and summarize reviewed observations. Human comprehension and
agent behavior have separate case, trial, and lane results. Missing
judgments stay unassessed; agent behavior needs artifact/action
evidence, not just an answer promising compliance. These offline tools
do not recruit participants, execute agents, or verify the truth of
declared assessments. See the instruction-trial section in the
[interpretation
guide](https://mvr-gis.github.io/reproducibleai/articles/interpret-agentic-routing-health.html).

[`check_context_evidence()`](https://mvr-gis.github.io/reproducibleai/reference/check_context_evidence.md)
checks caller-selected claim/source records separately from scaffold
validation. It reports missing local files, changed recorded MD5
checksums, missing citation metadata, and pending or disputed human
review. External sources remain explicitly unchecked; the function makes
no network calls.

``` r

evidence <- data.frame(
  claim_id = "migration-source-safety",
  claim_path = "dev/features/agentic-context-standard.md",
  source_kind = "local",
  source = "R/agentic-context.R",
  locator = "apply_agentic_context_migration()",
  revision = "reviewed working copy",
  review_status = "reviewed"
)
result <- check_context_evidence(evidence, path = ".")
result$records
result$findings
```

Without a recorded checksum this example checks presence, not byte
changes. Callers can supply a previously reviewed `source_hash` for
comparison; do not silently replace that baseline before checking. A
matching checksum or a declared review status does not establish that a
source supports a claim.

## Profiles

Standard 0.1 includes:

- `base`, which applies to every repository
- `r-package`, which adds routes and workflow guidance for R package
  development

[`detect_agentic_context_profiles()`](https://mvr-gis.github.io/reproducibleai/reference/detect_agentic_context_profiles.md)
reports evidence for candidate profiles but does not silently select or
apply them.

## Optional routing evaluation

Live agentic-routing evaluation is an optional connected capability. It
requires:

- a separately installed Codex CLI;
- an authenticated Codex CLI session;
- outbound connectivity to the Codex service; and
- permission under the computer’s application, endpoint, identity, and
  network policies.

On Windows, OpenAI’s standalone installer installs into the user profile
and does not require npm:

``` powershell
powershell -ExecutionPolicy ByPass -c "irm https://chatgpt.com/codex/install.ps1 | iex"
```

Restart the R IDE after installation, then run:

``` r

check_agentic_routing_prerequisites(path = ".")
```

The diagnostic also discovers the standard user-local Windows
installation when an IDE has a stale `PATH`. It does not install
software, authenticate, contact a model, or consume model usage. On
managed or disconnected equipment, live execution may remain prohibited
even when package installation succeeds.
[reproducibleai](https://mvr-gis.github.io/reproducibleai/) reports that
limitation and retains its offline functionality; it never attempts to
bypass organizational controls.

The agentic-routing evaluation API defines private competency questions,
runs fresh read-only `codex exec` sessions, scores evidence routing and
expected answer content, and writes aggregate health reports.

This optional evaluation workflow has three connected articles:

1.  [Review and freeze the
    benchmark](https://mvr-gis.github.io/reproducibleai/articles/review-agentic-routing-benchmarks.html)
2.  [Run the
    evaluation](https://mvr-gis.github.io/reproducibleai/articles/agentic-routing-evaluation.html)
3.  [Interpret routing
    health](https://mvr-gis.github.io/reproducibleai/articles/interpret-agentic-routing-health.html)

``` r

check_agentic_routing_prerequisites(path = ".")

benchmark <- derive_agentic_routing_questions(".")
print(benchmark) # every generated question begins as pending

review_dir <- file.path(tempdir(), "reproducibleai-routing-review")
write_agentic_routing_review(benchmark, review_dir)

# Edit questions.csv, inspect exclusions.csv, and then:
benchmark <- apply_agentic_routing_review(benchmark, review_dir)
benchmark_path <- file.path(tempdir(), "reproducibleai-benchmark.json")
write_agentic_routing_benchmark(benchmark, benchmark_path)
benchmark <- read_agentic_routing_benchmark(benchmark_path)

evaluation <- run_agentic_routing_evaluation(
  path = ".",
  questions = benchmark,
  repetitions = 5,
  approved = TRUE
)

health <- summarize_agentic_routing(evaluation)
write_agentic_routing_report(
  health,
  "dev/governance/agentic-routing-health.md"
)
```

Keep private fixtures and raw runs outside the evaluated repository.
Freeze reviewed generated benchmarks outside the repository with
[`write_agentic_routing_benchmark()`](https://mvr-gis.github.io/reproducibleai/reference/write_agentic_routing_benchmark.md)
so specification variants use the same criterion. Model responses remain
stochastic; health reports summarize repeated observations rather than
claiming deterministic model behavior. Live evaluation is intended as an
explicitly initiated local development diagnostic, not as an automatic
package-build or CI step. A committed aggregate report can communicate
the observed health of repository context to maintainers and end-users.

## Bug reports

Please open an issue at
<https://github.com/MVR-GIS/reproducibleai/issues>.
