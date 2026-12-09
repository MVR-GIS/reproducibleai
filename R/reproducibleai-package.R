#' reproducibleai: Reproducible AI-assisted development workflows
#'
#' Help experts write the spec. Let the spec govern the work.
#'
#' `{reproducibleai}` provides tools and guidance that help domain experts
#' elicit and document their knowledge as authoritative written specifications
#' for scientific-grade agentic development. Experts own the intent and review
#' the specification. Design, implementation, tests, verification, and derived
#' documentation flow from that accepted specification. Changes in intent return
#' to specification review before implementation changes.
#' Work in small Agile increments: specify and review the next useful change,
#' build or prototype, verify, and reconcile what is learned. A complete up-front
#' project specification is not required. Prototypes and feedback inform the
#' evolving specification. AI assists requirements drafting and maintenance
#' throughout this loop, not a separate project-wide documentation phase.
#' Accepted spec changes require affected code, tests, and derived documentation
#' to catch up; remaining mismatches stay explicit until reconciled and verified.
#'
#' One human- and machine-readable artifact set preserves domain reasoning,
#' source authority, meanings, units, assumptions, constraints, and acceptance
#' criteria across sessions. The framework supports requirements authorship and
#' recovery; the agent platform supplies execution capabilities. Structural
#' validation does not establish scientific adequacy or human acceptance.
#'
#' The agentic-context standard:
#' \itemize{
#'   \item keeps standing rules concise in `AGENTS.md`
#'   \item routes durable detail into purpose-specific artifacts under `dev/`
#'   \item records the installed standard, profiles, and seed hashes
#'   \item separates read-only migration planning from explicitly approved changes
#'   \item validates structure without claiming to judge semantic or scientific quality
#' }
#'
#' Legacy instruction copies and session transcripts are removed during approved
#' migration only after their replacement structure has been created and
#' validated. Git remains the historical record.
#'
#' Most package capabilities are local and deterministic. They do not require a
#' cloud account, Codex CLI, or administrator rights. Live agentic-routing
#' evaluation is an optional capability that requires a separately installed
#' and authenticated Codex CLI plus network and organizational permission.
#' Managed or disconnected computers can still scaffold, migrate, validate,
#' define fixtures, score saved results, summarize evaluations, and render
#' health reports. The package never installs Codex, authenticates an account,
#' or attempts to bypass endpoint or network policy.
#'
#' @keywords internal
"_PACKAGE"
