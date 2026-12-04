# Context evidence conventions

- Status: repository-local pilot; not a Standard 0.1 requirement or R API
- Decision: [ADR-0011](../decisions/adr-0011-requirements-and-source-traceability-pilot.md)
- Feature: [requirements and domain context](../features/requirements-and-domain-context.md)

## Purpose

Keep the relationship between a substantive claim, its meaning, its authority,
and its verification discoverable in the artifact that owns the claim. Use
ordinary Markdown and existing code/tests. The fields below describe useful
information, not a mandatory serialization or a new database.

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
