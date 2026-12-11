# `renv``

## Configure `renv`
install.packages("renv")
update.packages()
renv::init()
file.exists("renv.lock")

## Workflow to update `renv`
update.packages()
renv::snapshot()
renv::status()

# SBOM

## Configure SBOM
use_sbom()
pak::pak("MVR-GIS/reproducibleai")


## Install or validate durable agentic context
reproducibleai::use_agentic_context(
  path = ".",
  profiles = c("base", "r-package")
)
reproducibleai::validate_agentic_context(path = ".", strict = TRUE)


## Documentation maintenance
# Follow dev/workflows/build-specification-book.md for the maintained build,
# strict freshness check, and manual publication procedure.

