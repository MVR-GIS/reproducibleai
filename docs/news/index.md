# Changelog

## reproducibleai (development version)

- Added offline
  [`plan_agentic_context_update()`](https://mvr-gis.github.io/reproducibleai/reference/plan_agentic_context_update.md)
  and
  [`apply_agentic_context_update()`](https://mvr-gis.github.io/reproducibleai/reference/apply_agentic_context_update.md)
  with immutable seed generations, reviewed text resolutions, scoped
  Git/file preconditions, explicit deferrals, and recovery that
  preserves later edits. New scaffolds record schema-2 provenance;
  legacy manifests remain readable. No AI service or agent runtime is
  required.

- Added opt-in
  [`use_spec_book()`](https://mvr-gis.github.io/reproducibleai/reference/use_spec_book.md),
  [`build_spec_book()`](https://mvr-gis.github.io/reproducibleai/reference/build_spec_book.md),
  and
  [`check_spec_book()`](https://mvr-gis.github.io/reproducibleai/reference/check_spec_book.md)
  for project-owned specification books. Builds stage and verify
  detailed source snapshots, replace only managed output, retain local
  reference evidence, and report freshness separately from semantic
  conformance.

- Added
  [`instruction_test_criteria()`](https://mvr-gis.github.io/reproducibleai/reference/instruction_test_criteria.md)
  and offline
  [`score_instruction_trials()`](https://mvr-gis.github.io/reproducibleai/reference/score_instruction_trials.md)
  for the three accepted consolidation cases. Human comprehension and
  observed agent behavior remain separate, missing judgments stay
  unassessed, and critical failures cannot be offset by passes. Scores
  summarize declared evidence; they do not automate semantic assessment
  or run participants/models.

- Strengthened consolidation after decisions: shared local/scaffold
  guidance searches affected requirements and references, retires
  resolved questions, and reconciles current authority during the agent
  loop and before handoff or completion. Existing owned guidance still
  requires reviewed adoption edits.

- Clarified the original documentation-first purpose across goals, agent
  routes, artifact authority, public guidance, and scaffold templates:
  help experts write and review the specification before feature
  implementation; derive code/tests from that spec and reconcile drift
  when it changes. This is not a new package direction or a claim of
  automated semantic enforcement.

- New scaffolds include conversational requirements-development
  guidance. Structural setup/validation does not establish specification
  readiness or expert acceptance. Existing owned files remain protected.

- Added opt-in
  [`check_context_evidence()`](https://mvr-gis.github.io/reproducibleai/reference/check_context_evidence.md)
  for caller-declared claim/source links, with offline
  local-file/checksum diagnostics and explicit unresolved or externally
  unchecked evidence. No new dependency or scaffold change is required.

- Migration application now refreshes Git eligibility before scaffold
  writes, rejecting sources untracked or modified in the index after
  planning.

- Tightened external evidence identifiers with bounded HTTP(S), DOI, and
  URN structural checks while preserving explicit externally-unchecked
  results.

## reproducibleai 2026.07.25.9000

#### Agentic-routing evaluation

- Added versioned competency-question fixtures with private routing and
  answer rubrics.
- Added deterministic competency derivation from maintained `dev/`
  sections, mandatory human review, provenance hashes, and externally
  frozen benchmarks.
- Added an external review bundle with an editable question CSV,
  explicit generator exclusions, generated QA instructions, and
  provenance-checked import.
- Added canonical-answer token precision, recall, and F1 for generated
  retrieval and grounding questions.
- Added a numbered review-run-interpret article workflow and the first
  durable self-evaluation health report.
- Hardened live execution with `codex exec` interface preflight, a
  supported structured-output schema, canary guidance, and
  execution-aware recommendations.
- Added explicitly approved, repeated, ephemeral, read-only `codex exec`
  evaluation with JSONL event capture and schema-constrained responses.
- Added transparent routing, answer, completion, usage, and variability
  metrics.
- Added aggregate Markdown health reports that omit raw prompts,
  rubrics, and traces from the evaluated repository.
- Added contamination controls that keep gold fixtures and raw runs
  outside the repository under evaluation.
- Added no-usage prerequisite diagnostics and robust discovery of the
  user-local standalone Codex CLI on Windows.
- Clarified that deterministic package capabilities require neither
  Codex nor a cloud account, while live evaluation remains optional and
  subject to local application, identity, and network policy.

## reproducibleai 2026.07.24.9000

#### Agentic-context standard 0.1

- Replaced instruction modules, recipes, `CHAT_INSTRUCTIONS.md`, and
  session transcript tooling with a durable `AGENTS.md`-routed
  repository standard.
- Added deterministic base and R-package scaffolds with a version
  manifest and seed hashes.
- Added read-only profile detection and migration planning.
- Added explicitly approved migration application that validates
  replacements before removing tracked, unchanged legacy files.
- Added structured validation suitable for interactive use, tests, and
  CI.
- Allowed
  [`use_sbom()`](https://mvr-gis.github.io/reproducibleai/reference/use_sbom.md)
  to run non-interactively so its deterministic scaffold can be
  exercised in tests and automation.
- Removed the superseded `use_instructions()`,
  `instructions_available()`, `instructions_recipes()`,
  `extract_copilot_chat()`, and `cleanup_session_backups()` interfaces
  without compatibility wrappers.
