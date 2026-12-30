---
name: levi941-code-review
description: >-
  Get a comprehensive code review with verified findings, clear priorities
  and actionable recommendations. Independently assess the overall solution,
  implementation quality, correctness and maintainability. Combine these
  checks with your project's existing review workflow or run standalone.
  Return a single report with stable finding IDs for follow-up.
  Use only when explicitly requested. Review only.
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

Run applicable passes in parallel with separate fresh contexts whenever
supported. Share the snapshot, project rules, evidence and relevant
instructions. Keep findings and prior verdicts separate until all passes
finish.

When independent contexts are unavailable, work sequentially, form
independent assessments before comparing conclusions and disclose the
lack of isolation.

1. **Primary.** Follow the selected skill's procedure, including internal
   delegation and stop conditions. Omit when reusing a matching report
   or running standalone.

2. **Solution.** Always run the
   [solution checks](references/review-criteria.md), tracing requirements
   and scenarios into the implementation.

3. **Implementation quality.** Always run the
   [implementation checks](references/implementation-quality.md), examining
   individual decisions and alternatives in the changed code.

4. **Baseline.** Run the assigned baseline checks. In standalone mode run
   the full applicable baseline. Omit for additional checks only.

Overlap between Solution, Implementation quality and the primary is
intentional.

Scale investigation depth to risk and complexity. Request findings,
supporting evidence, material uncertainties and skipped checks.
Complete the review before prioritizing findings.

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

Omit refuted claims and personal preferences. Group duplicates by root
cause and affected behavior, preserving independently actionable concerns.

Write one report following [the report rules](references/report-format.md).
Keep finding sources and dismissed candidates private unless requested.
Keep no separate review state files.
