# ADR-0011: Pilot requirements, source traceability, and modular domain context

- Status: accepted for repository-local piloting
- Date: 2026-12-04
- Authority: maintainer approval of the reconciled pilot and stated ontology/
  source-traceability intent

## Context

The brainstorming handoff was written with access to the published site rather
than the complete repository. Reconciliation found that Standard 0.1 and the
accepted lean collaboration policy already supply much of the desired structure.
The remaining conventions must prove useful without duplicating the platform's
execution capabilities or creating parallel documentation.

The maintainer also intends repository-curated ontology modules to align
periodically with an organization's evolving ontology and governance, and places
high value on connecting substantive claims to authoritative sources, including
scientific references curated in Zotero groups.

## Decision

- Pilot readiness questions and claim-level sources in existing local workflows,
  feature specifications, schema artifacts, code, and tests.
- Include source identity, version and precise locator, applicability, and
  verification links now. Reference-manager integration can follow once the
  convention has been exercised; source traceability does not wait for an API.
- Support organization-neutral module curation with configurable parent sources,
  reviewed revisions, policy references, review ownership, and cadence/trigger.
  A module may use several parents or none. USACE is an example integration.
- Treat periodic alignment and upstream promotion as reviewed operations under
  the relevant organization's actual policy. Local curation does not grant
  organizational authority or require repository mirroring.
- Use migration safety as the first bounded example and record genuine coverage
  gaps. Keep domain claims and automated diagnostics within demonstrated limits.

## Consequences

The pilot changes local maintained guidance and verification evidence. It does
not change the installed scaffold, Standard 0.1, public R API, or structural
validation semantics. It introduces no ontology service, reference-manager
dependency, scheduled job, automatic synchronization, or live evaluation run.

The conventions and remaining implementation sequence belong in
`dev/schemas/context-evidence.md` and
`dev/features/requirements-and-domain-context.md`. Package distribution and
automated alignment/diagnostics remain later decisions informed by observed use.
