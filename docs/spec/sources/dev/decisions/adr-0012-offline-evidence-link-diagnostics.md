# ADR-0012: Add opt-in offline evidence-link diagnostics

- Status: accepted for the next implementation increment
- Date: 2026-12-04
- Authority: maintainer instruction to proceed after the pilots and independent review

## Context

The migration pilot recovered claims, contracts, code, and tests through normal
routes. The regional-curve example verified equation coefficients but exposed
conflicting metadata under the same citation. The useful machine-checkable gap
is therefore explicit link coverage, local source presence/change, and unresolved
review metadata, not automated scientific adjudication.

`validate_agentic_context()` checks the installed scaffold and seed hashes.
Ordinary file-existence and `tools::md5sum()` facilities supply the necessary
primitives but do not connect findings to caller-selected claim/source records.
Existing data-frame/CSV facilities suffice for records; a new store, parser,
execution framework, or dependency is unnecessary.

## Decision

Add the exported, read-only `check_context_evidence(evidence, path = ".")` as an
opt-in diagnostic separate from Standard 0.1 structural validation. Each input
row is one declared claim/source link, with optional locator, revision, local
checksum, and human review status. The exact contract belongs in
`dev/schemas/context-evidence.md` and the function help.

Check only declared repository-local file paths and optional MD5 baselines.
Reject local paths outside the selected root, including resolved links. Report
missing metadata, disputed/pending reviews, and changed bytes as review signals.
External identifiers are syntax-checked but always remain externally unchecked;
the diagnostic does not fetch, authenticate, mutate, or infer semantic support.
The result supplies per-record states and attributed findings, not an overall
scientific-validity or completeness flag.

## Consequences

This adds a small optional R API without altering scaffold files, manifest
semantics, existing repository ownership, or the Standard 0.1 version. Local
prose remains authoritative; callers may assemble records in R or use their own
CSV tooling. The function neither requires a parallel registry nor scans all
claims automatically. Organization ontologies and citation managers remain
parameterized external references rather than package dependencies.

MD5 is a change-detection convention shared with existing package tooling, not
a security guarantee. A supplied revision/locator/review status remains a human
declaration. A matching local hash cannot resolve the regional-curve discrepancy,
prove scientific correctness, or replace domain review. Future integration
requires separate evidence and contracts.
