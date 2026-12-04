# Review maintained context evidence

## Trigger

A selected claim, implementation, authority, or parent-ontology reference changes,
or a maintainer deliberately reviews the repository's recorded evidence links.
This is an opt-in local workflow, not a scheduled synchronization job.

## Inputs and ownership

The owning feature/schema/decision holds the claim and its meaning. This
repository chooses `dev/governance/context-evidence.csv` as a small set of links
to those claims, not a complete requirements catalog or a new authority.
The record contract is in [context evidence](../schemas/context-evidence.md).
The file is not installed into other repositories by the scaffold.

## Procedure

1. Follow the owning document and its precise locator to confirm the scope of
   the selected claim. Distinguish code/tests, local decisions, and external
   scientific or organizational sources.
2. Read records with ordinary R CSV facilities and run the offline checker from
   the repository root after loading the development package or installing it:

   ```r
   evidence <- utils::read.csv(
     "dev/governance/context-evidence.csv",
     colClasses = "character", na.strings = character(), check.names = FALSE
   )
   result <- check_context_evidence(evidence, path = ".")
   result$records
   result$findings
   ```

3. Resolve errors such as missing claim/source files and malformed identifiers.
   A nonempty result is not automatically failure: expected information can
   include `external_unchecked`, and declared disputes remain visible warnings.
   Inspect row/claim attribution rather than treating an error count of zero
   as scientific approval or complete repository coverage.
4. For a changed local checksum, inspect the actual diff and affected claim/test.
   Preserve the old baseline while review is unresolved. Checksums include line
   endings and all file bytes: cross-platform checkout differences can trigger
   review without a semantic change. Never refresh every hash just to clear a
   warning. After an explicit source review, update only the affected baseline
   using `tools::md5sum()` and describe the reviewed revision accurately.
5. External records require source inspection under the normal domain workflow.
   `reviewed` is the scope-limited declaration of a previous review, not fresh
   network verification. The regional drainage-range discrepancy stays disputed
   until resolved by its owning domain/repository process.
6. For ontology mappings, use the configured parent/profile and periodic-alignment
   procedure in the evidence contract. The USACE example is a pinned reference;
   its candidate mapping is pending and is not an organizational approval.
7. Review the Git diff. Keep source metadata, declared review outcomes, code/tests,
   and the owning documents aligned. Do not auto-rewrite claims or serialize raw
   diagnostic output into a permanent report after every run.

## Limits

This sample does not enumerate all claims, check source locator semantics,
compare new remote ontology versions, validate scientific use, or operate a
reference-manager account. Ordinary Git review and CSV tooling suffice here;
add an adapter or automation only for a demonstrated recurring gap.

## Optional bibliography interchange

This repository uses optional `reference_key` and `reference_snapshot` columns
on its two regional-curve links. These identify a bibliographic record in a
particular source snapshot. They do not replace the existing source DOI,
equation/page locator, or claim-level review status. They are local metadata,
not new required API columns; `check_context_evidence()` ignores extra columns
and does not validate these reference mappings.

Use a caller-selected metadata export or existing bibliography. Zotero documents
BibTeX and CSL JSON import/export in its
[format guide](https://www.zotero.org/support/dev/data_formats). No live group,
Zotero item IDs, account access, or full-library synchronization is implied by a
file-based exercise. Identify and retain the raw snapshot before conversion.

When a BibTeX conversion is needed, use a separately available standard converter:

```text
pandoc --from=bibtex --to=csljson --output=references.json selected-references.bib
```

Confirm that the installed Pandoc supports these formats. Conversion is an
explicit preparatory action, not a dependency or side effect of the R checker.
The output is bibliographic metadata, not necessarily a lossless copy or an
organizationally accepted record. Review missing fields and display changes.

Read CSL JSON and map only explicitly selected keys with existing R facilities:

```r
references <- jsonlite::read_json(reference_json, simplifyVector = FALSE)
keys <- vapply(references, function(reference) {
  key <- reference$id
  if (!is.character(key) || length(key) != 1L || is.na(key) || !nzchar(key)) {
    stop("Reference snapshot has a missing or unsupported identifier.")
  }
  key
}, character(1))
if (anyDuplicated(keys)) stop("Reference identifiers are ambiguous in this snapshot.")
selected <- evidence[evidence$claim_id %in%
  c("regional-width-equation", "regional-drainage-range"), ]
index <- match(selected$reference_key, keys)
if (anyNA(index)) stop("A selected reference key is absent from the snapshot.")
matched_references <- references[index]
result <- check_context_evidence(selected, path = ".")
```

`reference_json` is the caller's selected export/conversion file. This example
does not fill missing source identifiers from a title match, assume an export ID
is a persistent Zotero item key, or propagate one reference's reviewed status to
every linked claim. If a claim's source DOI differs from the selected record,
retain both values and resolve the discrepancy explicitly. The same requirement
applies when a record has no DOI/URL at all.
