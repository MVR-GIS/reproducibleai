# Agentic-context standard 0.1 design

## Governing purpose

Read [project purpose and requirements](../goals/project-purpose.md) first.
Help experts write the spec, then let the spec govern scientific-grade agentic
development. The deterministic
standard supplies a documentation foundation; the agent platform assists expert
authorship and executes within reviewed requirements.

## System boundary

`{reproducibleai}` owns generic, deterministic R functions and versioned static
templates for creating, migrating, updating, and validating repository context. A target
repository owns every file after it is seeded.

`FG-architecture` owns FluvialGeomorph-specific architecture and adoption
policy. Model execution and routing evaluation are not part of standard 0.1.

## Context model

```text
task prompt
  -> applicable AGENTS.md
  -> governing purpose and owning specification
  -> inspect evidence, elicit gaps, draft/review missing requirements
  -> accepted written specification and implementation authority
  -> implementation and verification against that specification
  -> reconcile drift; update evidence and unresolved status
  -> checkpoint only when unfinished work must resume
```

Root `AGENTS.md` contains concise, always-applicable rules and routes. Detailed
goals, architecture, decisions, governance, workflows, schemas, features, and
checkpoints live under `dev/`. Full transcripts are not working context.

The base template's conversational-onboarding route connects ordinary task
language to that model. The agent inspects available context, elicits only
material missing intent, and populates the owning specification for expert
review before implementation. An empty scaffold or clear example task does not
establish requirements readiness.
This is additive guidance for new scaffolds, not a conversation interceptor or
a new required structural-validation rule. Existing repository-owned guidance
remains protected and requires reviewed edits to adopt the procedure.

## Profiles

The required `base` profile defines the common context structure. Declarative
overlays add repository-type routes and artifacts. Standard 0.1 includes only
`r-package`.

Profile detection returns candidates and evidence. It never mutates a
repository or silently applies a profile.

## Scaffolding

Templates live under `inst/agentic-context/<standard-version>/<profile>/`.
Rendering substitutes only deterministic repository metadata and profile
routes. Scaffolding preflights all targets:

- absent target: create;
- identical target: preserve;
- differing target: stop before writing anything.

There is no overwrite option.

## Manifest and ownership

`dev/agentic-context.yml` records:

- manifest schema version;
- agentic-context standard version;
- installing package and package version;
- hash algorithm;
- selected profiles; and
- seeded file hashes.

New installations use schema 2, with immutable seed generations, rendering
context, canonical text SHA-256 baselines, and per-file update dispositions.
Schema 1 remains readable with its recorded MD5 evidence. The typed manifest
contract is in [project schemas](../schemas/project-schemas.md). Generation
catalogs are comparison data; they do not supersede project-owned requirements.

Hashes identify drift from the seed; they do not make the package authoritative
over later edits. A changed seeded file is a validation warning.

## Migration

Migration is deliberately separated:

1. `plan_agentic_context_migration()` inventories and classifies without writes.
2. A human reviews the structured operations.
3. `apply_agentic_context_migration(..., approved = TRUE)` rechecks source
   hashes and current Git eligibility, creates the scaffold, copies mapped
   artifacts, and validates.
4. Only after validation does it remove superseded sources.
5. It writes a durable report enumerating adaptations and removals.

The report is written on successful completion. A failure after mutation may
leave partial changes without a report; migration does not promise rollback or
a lock against edits after preflight.

Untracked sources, uncommitted source changes, conflicting destinations, and
unknown content become `manual_review` operations and block application.

## Generation updates

The [accepted updater](../features/scaffold-updater.md) is separate from legacy
layout migration. Planning returns inventory, comparisons/diffs, exact candidate
text, and a digest-bound plan without target writes. Re-planning with explicit
resolutions supports direct human review and optional external agent assistance.
Application rechecks scoped bytes/index/branch state, validates staged content,
installs only reviewed candidates, and writes provenance last. Its recovery
attempt preserves concurrent edits and reports partial recovery explicitly.
No AI service, automatic merge, Git commit, or sibling checkout is required.

The accepted [Markdown-region extension](../features/markdown-regions.md) adds
opt-in body comparisons to the same updater. It retains the file as the
write/recovery unit and protects project/untagged spans. Enrolled files use
schema-3 provenance; existing schema-1/2 owners and the untagged default remain
supported. No separate authority layer, boundary inference, or update engine is
introduced. Concrete repository enrollment still requires its own exact review.

## Validation

Validation returns a structured object with `valid` and a findings data frame.
Errors cover missing structural requirements, missing routes, unsupported
versions, and missing seeded files. Warnings cover repository-owned drift and
remaining legacy context.

Validation evaluates structure, not expert acceptance, requirements completeness,
implementation conformance, scientific correctness, or semantic quality. Helping
detect and resolve drift is a core requirement, addressed through lightweight
agent/human review with cited evidence and existing supporting tools. Bespoke
drift-checker development is stopped. The accepted direction and prototype limits
belong in `../features/requirements-and-domain-context.md`; structural validation
does not perform the semantic review or introduce an AI-service dependency.

## Routing-evaluation layer

Routing evaluation is a separate layer built on top of standard 0.1. It treats
an adopted repository as the system under evaluation and uses private
competency-question fixtures plus repeated non-interactive Codex runs.

```text
private question + rubric
  -> fresh read-only Codex run at a fixed repository commit
  -> structured answer + claimed evidence paths + JSONL events
  -> literal transparent scoring
  -> repeated-run summary
  -> aggregate durable health report
```

Private fixtures and raw runs remain outside the evaluated repository to prevent
context contamination. The target repository receives only an aggregate report
after execution. Execution uses an injectable runner so package tests never
depend on credentials or live model access.

This layer measures observable rubric satisfaction and efficiency. It does not
change the structural validation semantics of agentic-context standard 0.1.

The package has an explicit capability boundary:

```text
deterministic local package functions
  -> always available after package installation

optional live routing evaluation
  -> standalone user-local Codex CLI
  -> saved authentication
  -> permitted application execution and outbound network
  -> explicitly approved model runs
```

CLI discovery checks both the process `PATH` and supported user-local locations
so an IDE restart is not required merely to discover a new Windows
installation. The package does not install the CLI, request elevation,
authenticate, test connectivity with a paid run, or bypass managed-device
policy.

## Public API

- `use_agentic_context()`
- `detect_agentic_context_profiles()`
- `plan_agentic_context_migration()`
- `apply_agentic_context_migration()`
- `plan_agentic_context_update()`
- `apply_agentic_context_update()`
- `validate_agentic_context()`

Routing-evaluation API:

- `check_agentic_routing_prerequisites()`
- `new_agentic_routing_question()`
- `write_agentic_routing_questions()`
- `read_agentic_routing_questions()`
- `run_agentic_routing_evaluation()`
- `score_agentic_routing_run()`
- `summarize_agentic_routing()`
- `write_agentic_routing_report()`

SBOM functions remain separate package capabilities.

## Optional evidence-link diagnostic

`check_context_evidence()` is an additive offline API governed by ADR-0012,
separate from scaffold validation and live routing evaluation. It accepts
caller-selected data-frame rows and checks local path presence, optional source
MD5 baselines, and declared citation/review metadata. Standard file and hash
facilities supply the primitives; no store, Markdown parser, network adapter,
new dependency, or required scaffold artifact is introduced.

The result preserves per-link uncertainty with source states and attributed
findings. External sources remain unchecked and human review remains a
declaration. The diagnostic does not equate source presence or unchanged bytes
with semantic support, source authority, or complete requirements. Its record
and finding contracts are maintained in `dev/schemas/context-evidence.md`.
