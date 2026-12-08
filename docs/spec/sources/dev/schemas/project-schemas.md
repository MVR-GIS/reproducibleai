# Agentic-context schemas

## Standard manifest

Path: `dev/agentic-context.yml`

Required scalar fields:

- `schema_version`: integer, `2` for new installations; `1` remains readable
- `standard_version`: string, currently `"0.1"`
- `installed_by`: package identifier
- `package_version`: package version or `"development"`
- `hash_algorithm`: currently `md5`

Required collections:

- `profiles`: ordered, unique profile names; `base` first
- `seeded_files`: relative paths mapped to hashes

The manifest does not contain branch, sprint, prompt, or transcript state.

Schema 2 uses typed JSON text (a YAML subset) at the same path. In addition:

- `generation_id`: last fully adopted generation, when known
- `target_generation`: exact installed catalog generation considered
- `update_status`: `current` or `partial`; deferred/unassessed paths forbid `current`
- `last_updated_by`: package/version of an update, separate from installation provenance
- `file_states`: relative paths mapped to baseline generation/repository name,
  canonical UTF-8/LF text SHA-256, origin, disposition, reason, and considered generation

Dispositions are `adopted`, `local_variation`, `deferred`, or `unassessed`.
Baseline identity refers to the upstream seed, not customized project text.
Legacy hashes remain MD5; they are not relabeled as SHA-256. Origin describes
recorded provenance, not human/agent authorship or permission to overwrite.
Canonical hashes recognize line-ending differences; raw hashes protect writes.

## Generation update plan

`plan_agentic_context_update()` returns a version-1 ordinary R data object with
repository/target identity, version inventory, operation rows, complete source
comparisons and candidate text, readable diffs, scoped raw-byte and Git index
preconditions, a manifest candidate, blocking problems, and a SHA-256 `plan_id`.
The identifier covers the entire plan except itself. RDS preserves the object
for review; saving it is explicit caller work outside the target.

Operations expose path, recorded origin, comparison classification, baseline
assessment, action, disposition, readiness, and reason. New-path collisions do
not become proof of framework authorship. Missing historical text stays
unassessed. Unknown schemas/standards produce blocked plans, not guessed upgrades.

Applications require explicit approval and no unresolved rows/problems. Scope
contains only recorded/proposed seed paths and the manifest. Re-plan with named
resolutions rather than editing a frozen plan. Unrelated dirty files do not
invalidate a plan; changed scoped bytes/index or repository branch do.

## Immutable generation catalog

Installed `seeds/<full-sha256-digest>.json` records schema 1,
Standard 0.1, rendering version 1, frozen profile-route substitution data, and
named profile/template UTF-8/LF contents.
The digest covers canonical compact JSON payload bytes. The compact storage path
keeps source-archive paths portable without truncating the digest.
`agentic-context/current-generation`
selects the installed default. Template changes require a new immutable record;
old catalog files are retained. No remote lookup or model execution occurs.

## Markdown regions and enrolled manifests

The accepted [region contract](../features/markdown-regions.md#authoring-contract-version-1)
defines the paired-comment grammar, supported text contexts, and protected bytes.
It is an opt-in extension: ordinary setup still writes schema 2 and uses the
unchanged untagged generation. Schema 3 is written only by reviewed enrollment.
Manifest schemas 1, 2, and 3 remain readable; unknown or non-integer versions
are refused. A schema-1/2 document cannot contain region registration metadata.

Schema 3 retains installation provenance, legacy MD5 hashes, upstream whole-file
baselines, and the existing file dispositions. An enrolled `file_states[path]`
additionally has:

- `region_contract_version`: integer `1`;
- `regions`: nonempty object keyed by IDs, in physical file order. IDs are unique
  across all enrolled paths and match `[a-z][a-z0-9]*([.-][a-z0-9]+)*`.

Every region record has `kind` (`framework` or `project`) and `path` (exactly its
containing repository-relative file path). Project IDs use the `project.` prefix
and have no upstream generation baseline. Project text and untagged spans remain
protected regardless of labels.

Every framework record additionally has:

- `disposition`: `adopted`, `local_variation`, `deferred`, or `unassessed`;
- `reason`: nonempty human-readable review rationale;
- `considered_generation`: exact `sha256-` plus 64 lowercase hex digits;
- for adopted/local-variation states, `baseline_generation` (same ID format),
  `baseline_repository` (nonempty rendering name), `baseline_profiles` (the
  ordered active profile array), and `baseline_text_sha256` (64 lowercase hex
  digits for the upstream body after CRLF-to-LF normalization only);
- `comparison_evidence`: records reviewed enrollment without historical region
  comparison, an unavailable old body, or a verified old body. Initial enrollment
  must not manufacture historical text. A later no-op retains the accepted record.

Deferred/unassessed framework regions require a deferred/unassessed containing
file and `update_status = "partial"`. They preserve known prior baseline data;
new target consideration does not falsely establish a verified baseline. No
customized body becomes the upstream seed. Application raw preconditions and
protected-span hashes remain distinct from canonical upstream body hashes.

Catalog schema 2 retains the schema-1 template/rendering payload and adds
`region_contract_version = 1` plus `regions`, an object keyed by profile/template
path and then region ID, with string kind values. Declarations exactly match
parsed marked-template IDs, kinds, and order; IDs are unique across its files.
The generation digest includes these records and the marked contents. Published
catalogs remain immutable. The maintainer snapshot helper can supply explicit
`region_templates` with `activate = FALSE`; this adds an opt-in installed asset
without changing current setup templates or their default pointer.

Update plan schema 2 adds `regions`, keyed by affected path. Each entry contains
per-framework `comparisons` with ID, classification, baseline assessment,
action, disposition, reason, old/local/target/candidate bodies, and body diff;
`protected_sha256` fingerprints the exact protected spans; `review` identifies
the need to assess full-file routes/assumptions. Blocked entries carry `problems`.
The existing `comparisons` still owns the complete file candidate/diff and
`preconditions` still covers complete raw files and manifest. Its digest covers
all region records; editing a frozen plan invalidates application. Version-1
plans remain supported; unknown versions are refused.

Initial enrollment uses a path's existing `resolutions` entry with `action =
"replace"`, exact character `content`, a nonempty `reason`, and logical
`adopt_regions = TRUE`. Later `region_resolutions` is a named list by enrolled
path then framework ID, each with retain/defer/replace, a nonempty reason, and
character content for replacement. Project IDs and overlapping whole-file/body
resolutions are refused. Empty replacement bodies are valid; nonempty bodies
receive a final newline before their closing marker. The full resulting candidate
is frozen for review, including its local uniform LF/CRLF convention.

Full-file raw/Git eligibility and rollback remain unchanged. Structural failures
must not fall back to whole-file replacement. The validator reports enrolled
pairing/kind/order faults as `invalid_region_boundaries` errors; malformed or
duplicate registration is an `invalid_manifest` error. Local whole-file seed
variation remains a warning and never authorizes replacement. These findings
assess structure, not semantic agreement or scientific acceptance.

## Profiles

Supported standard 0.1 profile identifiers:

- `base`
- `r-package`

Input profiles are unique, non-empty strings. Normalization prepends `base` and
preserves the remaining caller order.

## Migration plan

A migration plan contains:

- repository path
- standard version
- selected profiles
- an operations data frame

Every operation contains:

- `action`: `create`, `preserve`, `move`, `remove`, or `manual_review`
- `source`: relative source path when applicable
- `target`: relative destination path when applicable
- `status`: `ready` or `manual_review`
- `reason`: human-readable evidence and rationale
- `source_hash`: pre-application source hash for destructive operations

Application is prohibited while any operation has `manual_review` status.

## Migration ordering

The required mutation order is:

1. revalidate destructive source existence, content hashes, current Git tracking,
   and uncommitted-change status
2. create scaffold
3. copy mapped artifacts
4. validate replacement structure
5. remove superseded sources
6. validate final structure
7. write durable migration report

Preflight is not a filesystem lock against later concurrent changes. The report
is written after successful final validation; partial failures are not guaranteed
to produce a report or roll back earlier writes/removals.

## Validation findings

Every finding contains:

- `level`: `error`, `warning`, or `info`
- `code`: stable machine-readable identifier
- `path`: repository-relative affected path
- `message`: concise human-readable explanation

`valid` is `FALSE` if and only if at least one error exists. Strict validation
raises an R error only after constructing the findings.

## Agentic-routing question fixture

The JSON fixture has:

- `schema_version`: integer, currently `2` (`1` remains readable)
- `questions`: non-empty array of question objects

Every question contains:

- `id`: stable identifier matching `[A-Za-z0-9][A-Za-z0-9._-]*`
- `prompt`: task text sent to Codex
- `required_paths`: non-empty array of repository-relative evidence paths
- `allowed_paths`: array of other relevant evidence paths
- `expected_terms`: array of case-insensitive literal answer terms
- `forbidden_terms`: array of case-insensitive literal superseded/incorrect terms
- `weight`: positive numeric aggregate weight
- optional `canonical_answer`, review status, artifact type, source heading,
  source hash, and derivation-template identifier

A required or allowed path ending in `/` matches descendants. Other paths match
exactly after slash normalization.

## Generated routing benchmark

The frozen benchmark schema is version `1` and records generator version,
repository label, target Git SHA, derivation-rules hash, question objects, and
derivation exclusions. It contains no generation timestamp, so identical
source files and rules serialize deterministically.

Generated questions begin with review status `pending`. Evaluation is
prohibited while any candidate remains pending; rejected items are retained in
the benchmark but omitted from execution. Frozen benchmarks and their canonical
answers must remain outside the repository being evaluated.

## Agentic-routing review bundle

The external review directory contains:

- `REVIEW.md`: generated benchmark identity, QA checklist, editable-column
  contract, and completion instructions
- `questions.csv`: one row per candidate
- `exclusions.csv`: source path, derivation rule, and exclusion reason

Editable question columns are `review_status`, `review_note`, `prompt`, and
`canonical_answer`. All remaining columns are locked provenance and must match
the original in-memory benchmark during import. The question fixture also
retains the optional human `review_note`.

Complete review requires every status to be `approved` or `rejected`. Partial
import is permitted only when explicitly requested. Review bundles contain gold
answers and must remain outside the evaluated repository.

## Agentic-routing prerequisite diagnostic

The local diagnostic contains:

- `ready`: whether local preflight checks passed
- `cli_available`: whether a runnable standalone Codex CLI was found
- `codex_path`: local resolved executable path, never written to a health report
- `codex_version`: reported CLI version
- `authentication`: `authenticated`, `not_authenticated`, or `unavailable`
- `exec_compatible`: whether `codex exec --help` exposes every option required
  by the evaluation adapter
- optional repository path, context validity, Git SHA, and clean-worktree state
- `network_policy`: currently `not_tested`
- human-readable limitations and local discovery errors

`ready` does not assert network access, service entitlement, or enterprise
policy approval. The diagnostic never starts a model run or installs,
authenticates, or reconfigures software.

## Structured routing response

The Codex final response schema is versioned at
`inst/agentic-routing/1/result-schema.json` and requires:

- `answer`: string
- `evidence_paths`: array of repository-relative strings; duplicate values are
  removed during scoring because the supported structured-output schema subset
  does not permit `uniqueItems`
- `route_summary`: string
- `confidence`: number from zero through one

## Routing run record

Every run records question ID, repetition, weight, completion, exit status,
component and combined scores, confidence, token usage when available, tool-call
count, elapsed seconds, answer, route summary, evidence paths, error text, and
external raw-artifact paths.

The combined score is:

```text
(0.40 * route recall +
 0.20 * route precision +
 0.30 * answer score +
 0.10 * completion)
* (1 - forbidden-term rate)
```

An incomplete run receives a score of zero.
Answer score is canonical-answer multiset token F1 for generated questions and
expected-term recall for manually authored questions.

## Routing health report

The durable Markdown report contains repository name, Git SHA, model and Codex
CLI labels, evaluation timestamp, run and question counts, completion rate,
weighted health score, aggregate routing and answer metrics, input/cache/output
tokens, tool calls, elapsed time, per-question metrics, threshold-based
recommendations, and the scoring contract.

It must not contain private prompts, rubrics, raw answers, event streams,
stderr, credentials, or absolute user paths.
