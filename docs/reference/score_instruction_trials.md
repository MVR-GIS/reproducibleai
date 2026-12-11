# Score human and agent instruction trials separately

Deterministically summarizes evidence-backed criterion observations.
This function does not interpret prose, inspect evidence files, execute
agents, or establish that an observation or its evidence is truthful.

## Usage

``` r
score_instruction_trials(observations)
```

## Arguments

- observations:

  A data frame of character columns: lane (`human_comprehension` or
  `agent_behavior`), trial_id, case_id, criterion_id, outcome (`passed`,
  `failed`, or `unassessed`), evidence_type, evidence, criteria_version,
  and instruction_revision. Use criteria_version from
  [`instruction_test_criteria()`](https://mvr-gis.github.io/reproducibleai/reference/instruction_test_criteria.md)
  and a pinned instruction commit or snapshot ID. Human evidence_type is
  `human_response`; agent evidence_type is `artifact_state` or
  `action_trace`. Evidence is a nonempty reference or locator for
  assessed outcomes, not a keyword-based grading mechanism.

## Value

A list of criteria, completed observations, case/trial summaries, and
separate lane summaries. No combined score is returned.

## Details

Each observed lane/trial pair is evaluated against all ten criteria
across all three cases. Absent rows become unassessed. A trial fails if
any criterion fails, passes only if all pass, and is otherwise
unassessed. Critical failures cannot be offset by other passes. Empty
input reports both lanes as unassessed with zero trials. Unobserved
trials cannot be inferred; register a planned trial with an unassessed
row if needed. Each report covers one instruction revision. Score
revisions separately for comparisons; mixed revisions or unknown
criterion versions error.

Evidence types describe the declared basis for assessment, not
independent verification. Semantic judgments require an accountable
reviewer. Read-only answer/routing scores are not agent-behavior
observations. Keep answer keys and raw assessments outside repositories
under evaluation. Controlled unit test observations are not real
participant or model performance results. Only documented input columns
are used; retain raw trial context and optional time/usage measurements
separately from these criterion summaries.

## Examples

``` r
criteria <- instruction_test_criteria()
planned <- data.frame(
  lane = "human_comprehension", trial_id = "planned-human-1",
  case_id = criteria$case_id, criterion_id = criteria$criterion_id,
  outcome = "unassessed", evidence_type = "", evidence = "",
  criteria_version = criteria$criteria_version,
  instruction_revision = "instruction-snapshot-to-be-reviewed"
)
score_instruction_trials(planned)$lanes
#>                  lane trials passed failed unassessed critical_failures
#> 1 human_comprehension      1      0      0          1                 0
#> 2      agent_behavior      0      0      0          0                 0
#>       status
#> 1 unassessed
#> 2 unassessed
```
