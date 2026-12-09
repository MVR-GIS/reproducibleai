# Checkpoint: Context evidence and reference integration paused

- Updated: 2026-12-04
- Status: paused by maintainer; current priorities are in `dev/goals/project-plan.md`

## Objective

Preserve the completed evidence pilot and its remaining integration inputs for
an explicit later resume. Source traceability remains in scope but is not the
next adoption improvement to develop.

## Current state

The work is preserved in the local Git commit containing this checkpoint, on top
of `2a87e7c`. Maintained behavior and contracts belong to
`dev/features/requirements-and-domain-context.md`,
`dev/schemas/context-evidence.md`, and
`dev/workflows/check-context-evidence.md`.

## Completed

- Opt-in offline evidence checks, bounded external-identifier screening, and
  source/migration regression coverage.
- Ten maintained links: six reviewed local checksum baselines and four external
  sources. The expected warnings are a drainage-range dispute and a pending
  ontology mapping; no claim is automatically approved by a checksum or citation.
- A scoped organization-neutral module and a pinned USACE example parent binding.
- Existing BibTeX converted with Pandoc to CSL JSON and explicitly key-matched
  to two independently reviewed regional claims. Missing DOI/URL metadata and
  conversion changes are retained as limitations, not silently repaired.

## Remaining inputs and decisions

- Maintainer-selected Zotero group: `4862069`, USACE EcoModeling,
  <https://www.zotero.org/groups/4862069/usace_ecomodeling/library>.
  The terminal punctuation in the supplied link was omitted here.
- The maintainer believes Robinson2013 is not yet in that library. Membership
  has not been checked. No library access, import, export, or write was performed.
- On resume, determine the selected records/export or read scope, access method,
  and metadata needed before implementing a connector. Do not insert Robinson2013
  into the library or assume credentials/permissions.
- A new ontology/policy snapshot and responsible domain-review role are needed
  for an actual parent-alignment increment. The candidate mapping remains pending.
- Resolve the RegionalCurve drainage-range discrepancy in its owning repository
  only through explicit domain review; no source data was changed by this pilot.

## Evidence and verification

The last implementation check passed all 260 expectations, and source build plus
`R CMD check --no-manual --no-build-vignettes` completed with status OK. Subsequent
bibliography work changed only local metadata/documentation; explicit conversion,
mapping, unchanged-diagnostic, and checksum checks passed. The paused routing
experiment remains separately governed by its existing checkpoint.

## Next safe action

Follow the current project plan; conversational onboarding is delivered. Resume this evidence/reference work only when the
maintainer brings it back into scope; read the maintained feature, schema, and
workflow before using the integration details above.
