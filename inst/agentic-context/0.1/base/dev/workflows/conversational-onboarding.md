# Start from the practitioner's work

## Trigger

A practitioner describes a new task, joins existing work, or exposes a material
gap in the intended result. Use this guidance inside the ordinary conversation.

## Procedure

1. **Read before asking.** Inspect the relevant current goals, feature, contract,
   code, or unfinished checkpoint through `AGENTS.md`. Use the smallest useful
   evidence set. Do not ask the practitioner to repeat known context, identify
   internal files, or reconstruct the earlier chat.
2. **Start with their outcome.** Describe the next useful action in their task
   language. Do not lead with a framework introduction, intake form, checklist,
   or request to write requirements. A clear small task needs no onboarding speech.
3. **Ask only what changes the next action.** Consider the desired result and
   scope, important meanings/units, constraints, missing/invalid-input behavior,
   and a concrete acceptable example. Ask one or two material questions in plain
   language if that information is missing. Do not display this internal review
   as a questionnaire or ask about unrelated future features.
4. **Keep moving.** Proceed under established contracts when the next action is
   clear. State a reversible working assumption briefly when it matters. Ask
   the accountable human before inventing a consequential scientific meaning,
   threshold, or requirement. While a necessary answer is pending, advance only
   work that does not depend on it. Do not turn every missing detail into a gate.
5. **Maintain context as part of doing the work.** Record established intent,
   constraints, relevant terms, acceptance examples, and decisions in the existing
   owning goal/feature/schema/decision/workflow. Create a small purpose-named
   artifact only where one is genuinely missing. Keep units, qualifications,
   rationale, and unresolved decisions intact. Brainstormed options stay proposed;
   a convenient implementation does not silently become a requirement.
6. **Make meaningful updates visible.** Briefly state what was learned, decided,
   or recorded in ordinary language, and allow correction. The practitioner need
   not choose artifact categories or approve clerical edits already authorized
   by the task. Use filenames or process terms only when they help a real choice.
7. **Stop onboarding when work can proceed.** Use the normal development workflow
   for implementation and verification. Summarize useful outcomes; retain a
   checkpoint only for genuinely unfinished work another session must resume.

## Conversation examples

| Situation | Useful behavior |
| --- | --- |
| "I need to compare two surveys and flag important changes." | Inspect the existing survey/comparison rules first. If no significance rule is established, ask "What should count as a change worth flagging?" Work on input inspection while that answer is pending; do not invent a scientific threshold. |
| "Pick up where we left off." | Read the maintained objective and relevant unfinished state, identify the next concrete action, and proceed if it is authorized. Ask only about an unresolved choice that actually blocks it. |
| "The export should keep missing readings blank." | Inspect the current export and its contract, then implement/test the clear request. Do not require a project charter or a new requirements document. |
| A future option arises during a bounded fix. | Keep the current fix moving. Record the option only if it is useful to retain, clearly proposed and outside the accepted requirement. |

## Boundaries

Invisible onboarding removes process work from the practitioner; it does not hide
consequential assumptions or human decisions. There is no transcript archive,
conversation listener, personal profiling, automatic account/library setup, or
mandatory evidence ledger. Detailed source-traceability tooling is optional.
Instructions require an agent with appropriate repository access; they cannot
grant that access or guarantee conversational behavior.
