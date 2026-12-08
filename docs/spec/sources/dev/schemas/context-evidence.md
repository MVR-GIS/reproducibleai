# Context evidence conventions

- Status: local evidence conventions plus an optional offline diagnostic;
  not a Standard 0.1 scaffold requirement
- Decision: [ADR-0011](../decisions/adr-0011-requirements-and-source-traceability-pilot.md)
- Feature: [requirements and domain context](../features/requirements-and-domain-context.md)

## Purpose

Keep the relationship between a substantive claim, its meaning, its authority,
and its verification discoverable in the artifact that owns the claim. Use
ordinary Markdown and existing code/tests. The fields below describe useful
information, not a mandatory serialization or a new database.

## Optional offline diagnostic contract

`check_context_evidence(evidence, path = ".")` checks explicitly selected links;
it does not extract requirements from prose or scan the whole repository.
The additive API is governed by [ADR-0012](../decisions/adr-0012-offline-evidence-link-diagnostics.md).
The input is a data frame with unique column names and character columns:

| Column | Meaning |
| --- | --- |
| `claim_id` | Required column. Non-empty caller-owned claim identifier; several rows can refer to the same claim. |
| `claim_path` | Required column. Path to the claim's owning document, relative to `path`. |
| `source_kind` | Required column. `local` or `external`. |
| `source` | Required column. Local relative file path or external http(s), doi, or urn identifier. |
| `locator` | Optional column. Precise page/equation/section/symbol/term locator; missing values produce a warning. |
| `revision` | Optional column. Descriptive source edition/revision; not independently verified. |
| `source_hash` | Optional column. For local files, a 32-digit hexadecimal MD5 baseline. External digests are not verified. |
| `review_status` | Optional column. `pending` (default), `reviewed`, or `disputed`; the latter two are human declarations, not machine conclusions. |

Optional missing values and `NA_character_` are normalized to empty strings;
blank review status becomes `pending`. Extra columns are ignored by checks.
Malformed table shape/types are R errors. Bad per-record values instead produce
attributed findings. Empty input reports `coverage_unknown`, not success.

Local paths must identify files within the selected root: no absolute paths,
parent components, or resolved links outside it. Existence and optional checksum
comparisons do not parse the source or confirm the meaning of its locator.
If both revision and checksum are missing, report `missing_pin`. Supplied
metadata is not proof that a version is immutable or correctly identified.

External identifiers receive bounded, case-insensitive structural checks:
HTTP(S) requires a nonempty host component, optional numeric port, and no raw
whitespace/backslashes; DOI requires a `10.` numeric prefix (optional numeric
subdivisions), `/`, and nonempty whitespace-free suffix; URN requires a
2-32-character ASCII alphanumeric/hyphen namespace identifier with alphanumeric
ends, `:`, and a nonempty namespace-specific value. These checks do not implement
complete URI/percent-encoding conformance, host/port verification, namespace
registration, or namespace-specific suffix rules. All accepted external records
still receive `external_unchecked`.

Structural references: [DOI Handbook, numbering sections 2.2.1-2.2.3](https://www-old.doi.org/doi_handbook/2_Numbering.html),
[RFC 8141, sections 2-2.2](https://www.rfc-editor.org/rfc/rfc8141.html#section-2),
and [RFC 9110, HTTP URI scheme](https://www.rfc-editor.org/rfc/rfc9110.html#section-4.2.1).

The result has `records` (`row`, `claim_id`, `source_state`) and `findings`
(`row`, `claim_id`, `level`, `code`, `path`, `message`). Findings use stable codes
and the existing level/code/path/message convention. A zero-row input finding
uses `NA_integer_` for row. Output order follows input order and fixed check order.

Source states are `unknown`, `missing`, `outside_root`, `present_unhashed`,
`unchanged`, `changed`, `unreadable`, or `external_unchecked`. Missing claim files
or disputed reviews can coexist with an `unchanged` source: states describe only
the source bytes, not the whole claim. No overall validity/completeness flag is
returned. Neither findings nor states change the caller's records or files.

Finding codes:

- Errors: `missing_claim_id`, `claim_missing`, `claim_outside_root`, `claim_unreadable`,
  `missing_source`, `invalid_source_kind`, `invalid_review_status`,
  `invalid_external_identifier`, `source_missing`, `source_outside_root`,
  `invalid_source_hash`, `source_unreadable`.
- Warnings: `coverage_unknown`, `missing_locator`, `missing_pin`,
  `review_pending`, `review_disputed`, `source_changed`.
- Information: `external_unchecked`, `external_hash_unchecked`,
  `local_hash_unchecked`.

This checker never contacts an external source, validates a DOI registration,
resolves a Zotero item, checks formula units, or decides whether a source
supports a claim. Undeclared coverage and scientific applicability remain unknown.

## Claims and sources

For a consequential claim, record its scope and status, the supporting source
and a precise locator, and implementation/acceptance evidence where applicable.
Several claims may cite one source; one claim may need several sources. Use a
local anchor or identifier only where another artifact needs to reference it.

| Information | Convention |
| --- | --- |
| Source identity | A repository-relative link for maintained local authority; a stable external identifier/URL and enough bibliographic information to identify external material. |
| Version and locator | Edition/date or immutable commit plus file/symbol; page, section, equation, table, or term IRI as relevant. A moving URL alone does not identify the reviewed version. |
| Relationship | State whether the source requires the behavior, supports the claim, supplies a definition/formula, or merely offers background. Record adaptations and applicability limits. |
| Review | Identify material uncertainty and the accountable decision/owner. A proposed interpretation remains proposed until accepted. |
| Verification | Link the relevant function and named test/example; state what the evidence does and does not demonstrate. A passing test is not external scientific authority. |

Review applies to individual claims, not automatically to an entire cited source
or artifact. If a recorded value conflicts with an inspected source, retain both
observations and their locators, identify the unresolved interpretation, and
route correction to the owning repository/domain decision. A resolvable link,
available bibliography, or matching checksum must not imply agreement.

The [regional-curve example](../features/regional-curve-source-traceability.md)
exercises these distinctions with an actual equation, coefficient row, output,
and conflicting drainage-range metadata.

For a scientific formula, keep the source edition and equation/page next to the
formula's maintained requirement, identify variables and units, and link the
implementing function and acceptance example. Document any transformation,
approximation, or departure. A test that repeats the implementation is not an
independent source-derived oracle.

Zotero is a desired optional reference-management connection. A shared library
item may identify the curated record, while a DOI, publication identifier, or
other durable source identity and precise locator identifies the underlying
evidence. A library key alone must not be the sole usable citation. Existing
BibTeX/CSL exports can be linked when present; this pilot neither requires a
particular export format nor accesses a library or implements an API client.
Store reference metadata and allowed links, not credentials or restricted PDFs.

## Local domain modules

A module is a repository-owned, scoped collection of definitions and relations.
It may be a section/file under `dev/schemas/`, or link to native ontology assets
where a project already uses them. Keep one authoritative definition; a readable
view must identify its source rather than silently flattening OWL/SKOS semantics.

Describe the module identity, namespace or local scope, purpose, maintainer,
status, and relevant parent sources. Describe terms with their meaning, units or
representation, authority, and known ambiguity only where useful. A repository
can configure zero, one, or several parent vocabularies from any organization.
The generic framework must not embed USACE endpoints, namespaces, credentials,
roles, refresh schedules, or approval rules as defaults.

For each parent source used, record its locator, reviewed revision/commit,
relevant term IRIs/identifiers, governance-policy reference and revision when
known, local review owner, and a repository-chosen review cadence or trigger.
Do not invent an interval, policy, identifier, or organizational approval.
Record the reviewed snapshot separately from the latest observed snapshot.

Mapping a local concept to a parent requires an explicit relationship: adopted
definition, local specialization, broader/narrower/related concept, or unresolved
candidate. Similar labels alone do not establish semantic equivalence. Local
acceptance and organizational registration/promotion are different statuses.

## Periodic alignment procedure

1. Read the module's configured parent and policy references. Obtain a newer
   snapshot only through the repository's authorized access method.
2. Compare the pinned reviewed revision with the candidate revision for the
   terms actually used, including changes to definitions, units, deprecations,
   identifiers, and governance guidance.
3. Present proposed local changes and affected claims, functions, and tests.
   Preserve the existing accepted module while differences remain unresolved.
4. Review consequential mappings with the designated domain owner and apply
   accepted changes through the normal repository workflow.
5. Record the new reviewed revision, review date, decisions, and verification.
   An unavailable parent or policy leaves alignment unknown or stale, not current.
6. Nominate a local extension upstream only through that organization's actual
   contribution process. Local curation does not imply upstream acceptance.

This is a manual pilot procedure, not a Git mirroring mechanism, scheduler,
network client, automatic merge, or implemented ontology synchronization API.

## Curated pilot module and optional parent profile

The local module `reproducibleai.context-evidence` consists of the shared
definitions and relationships in this document. Its scope is this repository's
claim/source and migration-evidence conventions; its curator is the repository
maintainer. Status: local pilot. This identity does not mint an organization
namespace or assert a formal OWL ontology. Native ontology assets can remain
authoritative in projects that have them.

This repository chooses the following example parent binding. These are local
configuration choices, not USACE-specific package defaults or a new parsed schema.

| Setting | Local choice and status |
| --- | --- |
| Binding | `usace-ukg-example` (optional; other repositories may choose none or several parents). |
| Source | `https://github.com/cwbi-apps/usace-ukg-ontologies`; inspected snapshot `94e9ee04c2544b8e9d4a9ef396437cb94de6f38a`, repository version `2.0.0`. |
| Parent term | `https://usace-data.com/ontology/governance#ProvenanceRecord`, in `TBWorkspace/USACE-KG/domain-specific/ontologies/governance.ttl` at that snapshot. |
| Local concept | A claim/source link described by this document. It is not asserted to be an instance of the parent's OWL class. |
| Proposed relationship | Related candidate; pending domain-owner review. No exact equivalence, specialization, or organizational promotion has been established. |
| Governance evidence | `CONTRIBUTING.md` at the same snapshot describes contribution/promotion steps. It is not established as the complete emerging organization-wide module-alignment policy. |
| Review ownership | Repository maintainer curates local records; the relevant organization/domain review role remains to be confirmed before adopting a mapping. |
| Review trigger | Deliberate review when changing this module, or when an updated parent/policy snapshot is supplied. No recurring interval or remote fetch is configured. |
| Alignment state | Parent snapshot identified; mapping pending; latest remote state and full policy alignment unknown. |

The [feature specification](../features/requirements-and-domain-context.md#usace-example-inspected-evidence-and-limits)
holds inspected source links and limits. Selected source links, not duplicated
definitions, are maintained in `dev/governance/context-evidence.csv`. A different
organization can replace the binding without changing the R API or scaffold.

## Pilot vocabulary: migration evidence

### Source hash

A hash of a migration source file's bytes, captured in a plan and compared at
application preflight to detect changes since planning. There is no physical
unit. It is a change-detection value, not a proof of scientific truth or a
security guarantee. Authority: [migration-plan contract](project-schemas.md);
implementation: `add_legacy_operation()` and
`apply_agentic_context_migration()` in [agentic-context.R](../../R/agentic-context.R).
This is a local software term with no asserted USACE ontology mapping.

### Evidence roles

An accepted decision or governing publication can establish a requirement;
code demonstrates implemented behavior; a test checks selected observations;
a source hash detects byte changes; an ontology defines or relates concepts
within its stated scope. None of these roles is interchangeable. A stored
reference can remain available while its applicability or review becomes stale.
