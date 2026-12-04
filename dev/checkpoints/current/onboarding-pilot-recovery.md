# Recover the documentation-first onboarding pilot

- Updated: 2026-12-04
- Status: feature implementation stopped; requirements elicitation and review next
- Authority: explicit maintainer correction; documentation must precede and govern implementation

## Confirmed intent

The pilot should use conversation to populate a project's durable documentation
framework FIRST, presenting it for human review before later implementation.
RegionalCurve is an old package without that framework. Do not treat its legacy
code, an ordinary task request, a supplied source, or "proceed with the pilot"
as acceptance of an unstated design. The maintainer chose Bieger et al. (2015),
DOI 10.1111/jawr.12282, and its missing province-level curves as the example task;
do not make them repeat those inputs.

## Premature work to preserve, not promote

RegionalCurve was clean on main at `8aa469467e95b0c640723bed1d50ff0c98f4da94`
before the assistant's edits. At recovery inspection it has only origin
`https://github.com/FluvialGeomorph/RegionalCurve.git`. Refresh Git evidence
before any later change. No commits or pushes were made.

Uncommitted tracked edits: NEWS.md, R/regional_curve.R,
data-raw/Regional_Curve_Database.Rmd, data-raw/regional_curve.bib,
data-raw/regional_curve_equations.csv, data/regional_curve.rda, and
man/regional_curve.Rd. New files: data-raw/bieger_2015_provinces.R,
data-raw/bieger_2015_provinces.csv, data-raw/bieger_2015_provinces.md, and
tests/testthat/test-bieger-provinces.R. These constitute an unaccepted candidate,
not approved requirements or a completed pilot. Do not delete, merge, commit,
or resume implementation as part of clerical recovery.

The candidate contains 52 equations for 18 provinces and preserves 248 original
rows. Tests passed; package check had three vignette warnings and one markup
note. That evidence concerns technical behavior only, not design acceptance.
Source/conversion details are retained in the candidate's data-raw provenance.
The maintainer supplied `C:/workspace/FluvialGeomorph/jawr12282-sup-0001-datas1.docx`.

## Unaccepted design choices requiring review

- Study/province naming and integration into the existing region lookup API.
- Imperial conversion and compatibility policy, including the discovered
  pre-existing Bieger national/division metric-versus-imperial discrepancy.
- Which published fits are suitable for inclusion, especially very small
  samples and weak fits; inclusion of all 52 is a candidate, not a requirement.
- Handling missing dimensions, study ranges, uncertainty, applicability limits,
  source provenance, and reproducible data preparation.
- Project-wide purpose, users, stewardship, requirements, and acceptance
  criteria, which were not elicited merely by selecting a paper.

## Next action

The subsequent section-1 reconciliation is maintained in
`dev/goals/project-purpose.md` (stable purpose and governing requirements) and
`dev/features/invisible-onboarding.md` (failure analysis and corrective routing).
`AGENTS.md` now requires reading the governing purpose before feature workflows.
This documentation correction does not resume RegionalCurve implementation.

Follow the corrected `dev/workflows/conversational-onboarding.md`. Inspect normal
scaffold setup/migration safeguards, establish RegionalCurve's documentation
foundation while preserving existing files, and elicit/populate requirements in
its owning artifacts. Label recovered legacy behavior as evidence, proposed
requirements as proposals, and confirmed user intent explicitly. Present actual
document links and material choices for acceptance before any feature work.
Do not retrofit requirements to justify the existing candidate automatically.

Context-evidence/Zotero/ontology work remains paused in its separate checkpoint.
