# Recover the documentation-first onboarding pilot

- Updated: 2026-12-04
- Status: documentation pilot reviewed and consolidated; Bieger concern recorded; candidate preserved and implementation increment awaits direction
- Authority: explicit maintainer correction; documentation must precede and govern implementation

## Confirmed intent

The pilot should use conversation to populate a project's durable documentation
framework FIRST, presenting it for human review before later implementation.
RegionalCurve now has the scaffold and a maintainer-developed specification at
commit `7466915b602b685bcd495a483f40d717fd3313cc`. Most requirements are marked
accepted; comparison-plot requirements remain draft. Conformance and implementation
authority remain separate. Do not treat its legacy
code, an ordinary task request, a supplied source, or "proceed with the pilot"
as acceptance of an unstated design. The maintainer chose Bieger et al. (2015),
DOI 10.1111/jawr.12282, and its missing province-level curves as the example task;
do not make them repeat those inputs.

## Premature work to preserve, not promote

RegionalCurve was clean on main at `8aa469467e95b0c640723bed1d50ff0c98f4da94`
before the assistant's edits. At recovery inspection it has only origin
`https://github.com/FluvialGeomorph/RegionalCurve.git`. Refresh Git evidence
before any later change. No assistant commits or pushes were made during recovery.

The following candidate files were preserved and removed from the working tree
before scaffolding. Previously modified tracked files: NEWS.md, R/regional_curve.R,
data-raw/Regional_Curve_Database.Rmd, data-raw/regional_curve.bib,
data-raw/regional_curve_equations.csv, data/regional_curve.rda, and
man/regional_curve.Rd. New files: data-raw/bieger_2015_provinces.R,
data-raw/bieger_2015_provinces.csv, data-raw/bieger_2015_provinces.md, and
tests/testthat/test-bieger-provinces.R. These constitute an unaccepted candidate,
not approved requirements or a completed pilot. Do not delete, merge, commit,
or resume implementation as part of clerical recovery.

Preservation is verified in stash object
`c3e8b0f91ed42472d58abcebd3f88376426ae685` and the separate directory
`C:/workspace/FluvialGeomorph/.agents/recovery/RegionalCurve-premature-372f971f`.
That directory contains exact file copies and SHA-256 records, a binary-capable
patch including untracked files, recovery instructions, and scaffold plan/results.
All 11 copies were byte-verified; stash blobs were checked against normalized
backup content. The working tree was clean at the original HEAD before setup.

The installed reproducibleai templates were verified against source commit
`b2db8e1bd389211973228c47838599ec9e5c0238`. Its reviewed create-only migration
plan added 21 scaffold files. Strict validation has no findings; repeat setup
writes nothing. No original RegionalCurve tracked files changed. The scaffold
files were subsequently committed by the maintainer before the new chat. The
maintainer then developed project-specific requirements in a documentation-only
chat. Review used clean commit `7466915`; maintainer-authorized consolidation and
consistency guidance were subsequently committed and pushed at RegionalCurve
`33fcf44` and reproducibleai `c714e2a`. The preserved
candidate was not reapplied and package code/data remain unchanged.

The candidate contains 52 equations for 18 provinces and preserves 248 original
rows. Tests passed; package check had three vignette warnings and one markup
note. That evidence concerns technical behavior only, not design acceptance.
Source/conversion details are retained in the candidate's data-raw provenance.
The maintainer supplied `C:/workspace/FluvialGeomorph/jawr12282-sup-0001-datas1.docx`.

## Historical gaps at the failed pilot boundary

- Study/province naming and integration into the existing region lookup API.
- Imperial conversion and compatibility policy, including the discovered
  pre-existing Bieger national/division metric-versus-imperial discrepancy.
- Which published fits are suitable for inclusion, especially very small
  samples and weak fits; inclusion of all 52 is a candidate, not a requirement.
- Handling missing dimensions, study ranges, uncertainty, applicability limits,
  source provenance, and reproducible data preparation.
- Project-wide purpose, users, stewardship, requirements, and acceptance
  criteria were not elicited merely by selecting a paper; these were subsequently
  documented and reviewed in the maintainer-led session. Current RegionalCurve
  owners govern the remaining design/verification choices; this historical list
  does not reopen decisions accepted there.

## Next action

The subsequent section-1 reconciliation is maintained in
`dev/goals/project-purpose.md` (stable purpose and governing requirements) and
`dev/features/invisible-onboarding.md` (failure analysis and corrective routing).
`AGENTS.md` now requires reading the governing purpose before feature workflows.
This documentation correction does not resume RegionalCurve implementation.

Use the maintained [pilot assessment](../../features/invisible-onboarding.md#maintainer-led-regionalcurve-documentation-pilot)
for the reviewed outcome, user feedback, evidence limits, and framework changes.
Maintainer-authorized consolidation has retired resolved open-question text and
recorded the Bieger unit concern in RegionalCurve's compilation owner, without
changing package code or data. The shared consistency workflow strengthens that
behavior locally and in new scaffolds. Select one accepted implementation
increment with source-backed verification next. Review substantive amendments
and obtain implementation authority. Do not automatically retrofit requirements
to justify or reapply the preserved candidate.

Context-evidence/Zotero/ontology work remains paused in its separate checkpoint.
