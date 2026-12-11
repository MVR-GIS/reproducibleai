# Check explicitly declared context evidence offline

Checks document/source paths, recorded local-file MD5 checksums,
citation metadata, and declared review status. This opt-in diagnostic
does not parse prose, contact external services, modify files, or
establish that a source supports a claim. It is separate from Standard
0.1 scaffold validation.

## Usage

``` r
check_context_evidence(evidence, path = ".")
```

## Arguments

- evidence:

  A data frame with character columns `claim_id`, `claim_path`,
  `source_kind` (`"local"` or `"external"`), and `source`. Each row is
  one claim/source link; multiple rows may share a claim identifier.
  Optional character columns are `locator`, `revision`, `source_hash`,
  and `review_status` (`"pending"`, `"reviewed"`, or `"disputed"`).
  Missing optional values are treated as empty; missing review status
  means `"pending"`.

- path:

  Existing root directory for repository-relative paths. Local paths
  must stay inside this root and cannot contain parent (`..`)
  components.

## Value

A list with `records` (row, claim ID, source state) and `findings` (row,
claim ID, level, code, path, message). No overall scientific-validity or
requirements-completeness flag is returned. An `unchanged` source state
means only that local bytes match the supplied checksum. External
sources are always `external_unchecked`. An empty input reports unknown
coverage.

## Details

`source_hash` is an optional 32-character hexadecimal MD5 digest of a
local source file, supplied by the caller. MD5 is used for change
detection, consistent with existing package tooling, not for security or
authority. A revision is descriptive metadata, not an independently
checked version. External source identifiers must use `http:`, `https:`,
`doi:`, or `urn:`; basic scheme-specific structure is checked, not
complete URI conformance or registration. Their existence, content, and
hashes are never checked over the network. Scheme names are
case-insensitive.

The caller selects the evidence scope. Findings cannot reveal undeclared
claims, establish source applicability, or certify semantic agreement.
Ordinary data-frame/CSV tooling can supply records; no registry is
required.

## Examples

``` r
root <- tempfile()
dir.create(root)
writeLines("A maintained claim", file.path(root, "claim.md"))
evidence <- data.frame(
  claim_id = "example", claim_path = "claim.md",
  source_kind = "external", source = "doi:10.3133/sir20135078",
  locator = "Table 5, equation 1, p. 19", revision = "2013",
  review_status = "pending"
)
result <- check_context_evidence(evidence, root)
result$findings
#>   row claim_id   level               code                    path
#> 1   1  example warning     review_pending                claim.md
#> 2   1  example    info external_unchecked doi:10.3133/sir20135078
#>                                                                message
#> 1 The declared claim/source relationship still needs human resolution.
#> 2           External source content and availability were not checked.
unlink(root, recursive = TRUE)
```
