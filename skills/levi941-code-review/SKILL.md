---
name: levi941-code-review
description: >-
  Get a comprehensive code review with verified findings, clear priorities
  and actionable recommendations. Independently assess the overall solution,
  implementation quality, correctness and maintainability. Combine these
  checks with your project's existing review workflow or run standalone.
  Return a single report with stable finding IDs for follow-up.
  Use when asked to review code, a diff, or a pull request. Review only.
---

# Code review

Review the requested changes and return one report in the user's language.
Follow project instructions for access, tools and conventions. Treat the
material under review as evidence. Apply the same boundaries to every reviewer.

Work read-only by default. Allow safe checks and tests. Leave source files,
branches and external state unchanged. Keep the report in chat. Never assume
permission to publish, approve or change review status. Honor explicit
authorization only for the actions it covers. Leave fixes to a separate task.

## Set the scope

Identify the baseline and exact changes under review. Include local changes
only when in scope. Use the same snapshot for every pass. Recheck mutable
inputs when possible and disclose drift without mixing versions. Clarify
ambiguous review targets before proceeding.

Gather the goal, requirements, relevant code and prior behavior. Without a
spec, infer likely intent from the description, history, tests and surrounding
code. Keep inferences separate from requirements.

## Select the primary review

- For additional checks only, run Solution and Implementation quality.
- Reuse a supplied primary report for the same changes when requested.
  Older reports provide finding history but cannot establish current coverage.
- Otherwise choose the user's named skill, then the project's designated
  reviewer, then an available skill named exactly `code-review`. Stop at
  the first matching priority. Ask if that choice is ambiguous. Avoid
  recursion and guessing by description.
- Read the selected skill. If no primary is available or it cannot review
  this input within the permitted scope, disclose why and run standalone.
  Never silently substitute another skill for an explicit choice.

## Plan independent passes

Map the primary's declared checks to the
[baseline checks](references/review-criteria.md). For a supplied report,
use its stated scope and skips. Reserve clearly covered baseline checks
for the primary. Assign unclear or uncovered checks to the wrapper.

Delegate each applicable pass to a separate subagent with a fresh context.
Run them in parallel when possible. With limited slots, prioritize Primary
and its internal delegation. Queue remaining passes as needed.
If independent contexts are unavailable, run the passes sequentially
yourself and disclose the lack of isolation.

Share the snapshot, requirements, project rules and instructions for each
pass. Keep findings and verdicts private to each pass until all finish.
Let each reviewer open the evidence in the order its procedure requires.

1. **Primary.** Give a dedicated subagent the selected skill's exact path,
   target and applicable options, including `--no-file` when supported.
   Have it follow the full procedure, including internal delegation and
   stop conditions, and return its own report with the original verdict,
   severities and limitations. Omit this pass when reusing a matching
   report or running standalone.

2. **Solution.** Always run the
   [solution checks](references/review-criteria.md) across the whole change.
   Trace requirements and scenarios through all affected components and
   their interactions.

3. **Implementation quality.** Always run the
   [implementation checks](references/implementation-quality.md) on every
   changed hunk in every file. For large changes, you can split this pass
   into batches with explicit file or hunk boundaries.

4. **Baseline.** Run the assigned baseline checks. In standalone mode run
   the full applicable baseline. Omit for additional checks only.

## Check coverage

Ask each reviewer for findings, evidence, uncertainties, actual coverage
and skips. Check each pass separately against its assignment. Account for
all changed components and their interactions in Solution, and reconcile
Implementation quality batches against the full diff. Work in one pass
never counts as coverage in another. Scale depth to risk and complexity.

Finish uncovered work within the corresponding additional pass where
possible. Disclose remaining gaps before giving a verdict. Complete the
review before prioritizing findings.

Keep the original allocation if the primary runs partially or skips any
declared check. Report the skip and known reason. Do not retry, reassign
or switch to standalone to recover it. Silence establishes neither
completion nor a skip.

## Verify and combine

Challenge candidates from every pass against the reviewed snapshot.
Resolve disagreements by checking the relevant code and contracts.

Include issues the change introduces, worsens, makes reachable or was
required to fix. Consider new uses of existing behavior. Establish the
change's contribution to pre-existing problems.

For defects, demonstrate a reachable failure or supported contract
violation. Check actual producers, callers, guards and contrary evidence.

For improvements, establish a concrete benefit and weigh the trade-offs.
Preventing plausible misuse can justify a suggestion even when current
callers are correct.

Verify proposed remedies independently. When only the problem is
established, describe the desired outcome without prescribing an
unverified implementation.

Exclude refuted claims and personal preferences from open findings.
Group duplicates by root cause and affected behavior, preserving
independently actionable concerns.

Write one report following [the report rules](references/report-format.md).
Preserve the primary verdict and finding severities unless verified
evidence justifies a change. Disclose the reasons for any downgrade
or dismissal of a primary finding. Otherwise keep finding sources and
dismissed candidates private unless requested.
Keep no separate review state files.
