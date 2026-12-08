# Regional-curve source traceability pilot

- Status: source and implementation inspected; drainage-range discrepancy unresolved
- Scope: worked example for the local [requirements/context pilot](requirements-and-domain-context.md), not a change to RegionalCurve
- Method: inspect the primary source, follow coefficient provenance, evaluate the current function, and keep claim-specific uncertainties explicit

## User outcome

A reviewer can trace a regional-curve calculation to an identified publication,
the exact equation and units, the coefficient row, the implementing function,
and reproducible arithmetic. Agreement on one claim must not imply that all
metadata or all scientific uses are verified.

## Primary reference

Robinson, B.A., 2013, *Regional bankfull-channel dimensions of non-urban wadeable
streams in Indiana*: U.S. Geological Survey Scientific Investigations Report
2013-5078, vi, 33 p. [DOI: 10.3133/sir20135078](https://doi.org/10.3133/sir20135078).

The [publisher PDF](https://pubs.usgs.gov/sir/2013/5078/pdf/sir2013-5078.pdf)
was retrieved and relevant pages visually inspected on 2026-12-04. SHA-256 of
the reviewed PDF bytes:
`c5ce522813877bab96b9ed1dbc9d73d29e1eb75eafec3facb87a0c28a623f1d4`.
This digest identifies the inspected file; it does not establish source authority.

Precise locators:

- Equation: printed p. 19, Table 5, equation 1 (PDF page 27).
- Study-site drainage areas: printed p. 15, Table 2 (PDF page 23).
- Applicability cautions: printed p. 26, Limitations (PDF page 34).

A reusable bibliographic record can retain the existing `Robinson2013` key:

```bibtex
@techreport{Robinson2013,
  author      = {Robinson, Bret A.},
  title       = {Regional Bankfull-Channel Dimensions of Non-Urban Wadeable Streams in Indiana},
  institution = {U.S. Geological Survey},
  type        = {Scientific Investigations Report},
  number      = {2013-5078},
  year        = {2013},
  doi         = {10.3133/sir20135078},
  url         = {https://pubs.usgs.gov/sir/2013/5078/}
}
```

This is reviewed citation metadata, not an export from or a write to a Zotero
library. No Zotero library/item identifier has been supplied or inferred.

## Claim and implementation trail

The inspected `RegionalCurve` checkout is commit
`8aa469467e95b0c640723bed1d50ff0c98f4da94`, package version `0.1.7`.
The following links pin its inspected state, rather than a moving branch.

| Claim | Source support | Implementation evidence and review status |
| --- | --- | --- |
| The Northern Moraine and Lake width equation has coefficient 13.4 and exponent 0.318. | Robinson, Table 5, equation 1, p. 19. | The row `region_name = IN Northern Moraine and Lake`, `dimension = width` in [regional_curve_equations.csv](https://github.com/FluvialGeomorph/RegionalCurve/blob/8aa469467e95b0c640723bed1d50ff0c98f4da94/data-raw/regional_curve_equations.csv) and packaged `regional_curve` data agree. Verified for this row. |
| Drainage area is expressed in square miles; the estimated bankfull width is in feet. | Units stated above Table 5. | [RHG()](https://github.com/FluvialGeomorph/RegionalCurve/blob/8aa469467e95b0c640723bed1d50ff0c98f4da94/R/RHG.R) documents these units and computes `intercept * drainageArea ^ slope`. No conversion is performed in that expression. |
| These are regional estimates for non-urban wadeable streams, with geographic/data limitations. | Report title and Limitations, p. 26. | The function accepts a selected region; its numeric output alone does not establish site suitability. Domain application needs the report and local judgment. |
| The compiled minimum study drainage area is 0.26 square miles. | The compilation records `0.26-941`, but Table 2 includes site RC-102 at 0.14 and RC-122 at 0.26. | Discrepancy: not accepted as a fully reconciled source claim. Do not silently change the compilation, declare a corrected validity interval, or discard the discrepant site. |

The [data preparation notebook](https://github.com/FluvialGeomorph/RegionalCurve/blob/8aa469467e95b0c640723bed1d50ff0c98f4da94/data-raw/Regional_Curve_Database.Rmd)
loads the equation CSV and combines it with graph-derived relationships before
saving the packaged dataset. This selected row is an equation transcription,
not a digitization of an older plotted curve. The [existing bibliography](https://github.com/FluvialGeomorph/RegionalCurve/blob/8aa469467e95b0c640723bed1d50ff0c98f4da94/data-raw/regional_curve.bib)
already identifies Robinson2013, but lacks the precise equation/page/DOI trail
recorded here.

## Equation, units, and arithmetic verification

Let `x` be the numerical drainage area in square miles and `y` the numerical
estimated bankfull width in feet. The reviewed equation is:

```text
y = 13.4 * x^0.318
```

The coefficient is tied to these unit conventions; it is not a unit-independent
constant that can be used unchanged with arbitrary input/output units.

| Drainage area (square miles) | Equation evaluation (feet) | Observed RHG output (feet) |
| --- | --- | --- |
| 1 | 13.4 | 13.4 |
| 10 | 27.8679356071895 | 27.8679356071895, within floating-point tolerance |

These are arithmetic implementation checks using coefficients independently
read from the report. They are not independent field predictions, a refit of
the regression, or proof of suitability for a particular site.

Manual reproduction in a separate R process, using the workspace checkout:

```r
regional_repo <- "../RegionalCurve" # caller-selected source checkout
pkgload::load_all(regional_repo, quiet = TRUE)
actual <- RegionalCurve::RHG(
  region = rep("IN Northern Moraine and Lake", 2),
  drainageArea = c(1, 10),
  dimensionType = rep("width", 2)
)
stopifnot(isTRUE(all.equal(
  actual, c(13.4, 27.8679356071895), tolerance = 1e-12
)))
```

This was an explicit read-only pilot execution, not an automatic test fixture
or new dependency of reproducibleai. A preliminary check also confirmed that
the installed RegionalCurve data matched the inspected checkout's data.
The package function evaluated inputs 0 and 1000 without enforcing the recorded
study-area interval. That observation does not establish an intended validity
policy; any range-guard change belongs to a separate RegionalCurve decision.

## Vocabulary and ontology boundary

For this example, drainage area means the upstream drainage-area input under the
source's square-mile convention; bankfull width is the predicted channel width
under its feet convention. These source-scoped meanings are sufficient to
interpret the calculation. They do not establish bankfull delineation methods,
unit transformations, or equivalence to similarly named organization terms.

Parent-ontology mapping remains an unresolved candidate: no reviewed USACE term
IRI or exact equivalence has been established for either term. A future domain
module may link the source definition and reviewed parent identifiers while
retaining the distinction between local curation and organizational acceptance.

## Offline diagnostic exercise

The opt-in `check_context_evidence()` diagnostic was exercised on three selected
links: migration-source safety (local implementation), the regional width
equation (external publication), and the drainage-range discrepancy (the same
publication with a different locator and review outcome).

| Claim | Declared review | Observed source state and findings |
| --- | --- | --- |
| Migration-source safety | reviewed | `present_unhashed`; `local_hash_unchecked` because no reviewed MD5 baseline was supplied. |
| Regional width equation | reviewed | `external_unchecked`; the offline function does not read or approve the report. |
| Regional drainage range | disputed | `external_unchecked` and `review_disputed`; availability of the same citation does not resolve the conflicting claim. |

Example of the disputed link, using the actual owning document:

```r
evidence <- data.frame(
  claim_id = "regional-drainage-range",
  claim_path = "dev/features/regional-curve-source-traceability.md",
  source_kind = "external",
  source = "doi:10.3133/sir20135078",
  locator = "Table 2, RC-102, printed p. 15",
  revision = "2013",
  review_status = "disputed"
)
check_context_evidence(evidence)$findings
```

The records are ordinary caller-selected data, not a second authority for the
claim. Review status is supplied by a human/agent review and not inferred by the
checker. Neither this check nor its examples modify RegionalCurve data.

## Findings that constrain the next increment

### Bibliographic interchange exercise

The existing `RegionalCurve/data-raw/regional_curve.bib` at the inspected commit
was converted to CSL JSON with the installed Pandoc `3.10` using its standard
`bibtex` reader and `csljson` writer. The raw bibliography's MD5 was
`91c33343d5fc62b59b2efb9745fb47db`; it was not edited. This was an existing
repository bibliography, not a newly supplied Zotero library/export.

The conversion produced two records with distinct IDs, preserving the selected
`Robinson2013` key, author, year, publisher, and report number. Its output has no
DOI or URL because those fields are absent from the input. Title capitalization
changed during conversion, so the output is not asserted to be a lossless or
authoritative replacement for the original record.

An explicit key match linked both selected regional claims to this one record.
The existing DOI and precise source locators were retained; the width-equation
claim stayed reviewed and the drainage-range claim stayed disputed. The checker
still reported both sources as externally unchecked. Duplicate or absent keys
must stop a join; matching a title is not an identity-resolution rule.

The maintained evidence CSV now records the optional `reference_key` and pinned
`reference_snapshot` for these two links. This captures bibliographic provenance
without duplicating the metadata. The
[ordinary-tool workflow](../workflows/check-context-evidence.md#optional-bibliography-interchange)
documents conversion, key checks, and joins. No importer, database, new R
dependency, automatic record enrichment, or live Zotero adapter was required for
this example. A genuine Zotero pilot still requires a selected group/library or
metadata export, its intended scope, and the permitted access method.

### Retained boundaries

1. Cite individual claims, not just a dataset or function as a whole. Equation,
   units, metadata, and applicability can have different review outcomes.
2. Retain both the raw recorded value and source observation when they conflict.
   A record can be retrievable and correctly cited while remaining unresolved.
3. Keep arithmetic verification distinct from scientific validation and from
   enforcement of a permitted input range.
4. Link the canonical source identity and precise locator alongside the
   bibliographic record. Reference-manager keys remain optional additional IDs.
5. Future offline checks can validate declared source/locator presence and
   identify changed snapshots. They cannot decide this range discrepancy from
   citation existence or infer a scientific correction from a hash change.

The domain owner should resolve the range discrepancy and whether it affects
the RegionalCurve compilation in that repository's normal workflow. This pilot
does not require that correction to demonstrate the traceability convention.
No source or implementation in RegionalCurve was changed.
