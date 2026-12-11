# Check specification-book freshness and output integrity

Compares current source inventory, input/reference hashes, and rendered
files to the managed build manifest. Does not render or assess semantic
correctness.

## Usage

``` r
check_spec_book(path = ".", output = "docs/spec", strict = FALSE)
```

## Arguments

- path:

  Repository root.

- output:

  Repository-relative managed output directory.

- strict:

  Raise an error unless the result is fresh.

## Value

A list with status (`fresh`, `stale`, or `unassessed`), fresh (logical
or NA), and a findings data frame. No scientific conformance is implied.
