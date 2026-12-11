# Features

Describe cohesive user-visible or cross-cutting capabilities here when their behavior spans more than one implementation file. Link to authoritative decisions and schemas instead of duplicating them.

The accepted [SDD alignment and interoperability increment](agentic-context-standard.md#sdd-alignment-and-interoperability)
adds accurate public positioning and AGENTS.md-first collaborator guidance.
Automatic adapter generation remains deferred. Drift prevention remains a core
goal, addressed through lightweight agent/human review and existing tools.
Bespoke drift-checker development is stopped.

Specify one useful increment at a time; this is not a demand to finish every
feature or document before coding. Reuse accepted requirements, and let working
increments and reviewed prototypes inform the next amendment.

Before implementation, write the expert's intended outcome, scope, domain
meaning, invariants/constraints, missing or invalid-input behavior, unresolved
choices, and concrete acceptance examples here or in linked owners. Retain
source authority where relevant. Mark proposals and present the governing draft
for human acceptance; a feature description inferred from code is not approval.
After implementation, link verification and keep remaining drift explicit.

Delivered tooling includes [version-aware scaffold updates](scaffold-updater.md).
The accepted [Markdown-region extension](markdown-regions.md) adds opt-in
body comparisons and protected text; real enrollment still requires a reviewed
per-repository candidate. It does not change the untagged default.
The [specification book](specification-book.md) has completed its initial adoption.
Its [presentation refinement](specification-book.md#proposed-refinement-distinguish-reader-guidance-from-source-content)
has accepted requirements/design and verified opt-in version-2 tooling. The
maintainer reviewed the complete isolated preview and found the guidance/source
distinction clear. The accepted [navigation/framework-content refinement](specification-book.md#next-refinement-navigation-and-framework-content)
addresses remaining navigation and framework/project confusion through opt-in
presentation 3. Its baseline implementation passes all 692 expectations and
package checking. The maintainer approved the complete revised preview and
local adoption, with Overview navigation links and the Framework group label.
Maintain the actual book from the owners; other repositories require separate
review. Agent behavior remains unassessed.

The [current project plan](../goals/project-plan.md#current-and-next-increments)
records the completed RegionalCurve/fgstudio book refresh. The
[accepted drift-review direction](requirements-and-domain-context.md#drift-detection-and-resolution)
delegates semantic assessment to the existing agent platform or human reviewer,
with evidence-backed findings and consequential expert decisions. The unreleased
file-change checker is retired, and the dedicated follow-up experiment is closed.
Continue ordinary specification-consistency work; no new runtime, mandatory review
stage, or replacement pilot is planned.
