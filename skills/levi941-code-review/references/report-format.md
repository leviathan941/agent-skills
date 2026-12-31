# One actionable report

Write in the user's language. Localize headings, verdicts and explanations.
Keep classification labels and numeric IDs stable.

Include all substantiated findings and qualifying questions without a
quota. For brevity, shorten explanations and remove repetition. Omit
empty sections and cosmetic nits.

## Summary

Identify the change and snapshot, primary skill or review mode, actual
coverage and limitations. Summarize coverage and gaps by pass. Name
skipped primary checks and known reasons, including expected skips.
Distinguish tests inspected from tests executed.

When using a new or supplied primary report, show its original verdict
separately from the combined verdict. If absent, say so. Preserve the
primary's merge requirements when translating severity labels. For
example, a Major that requires a fix maps to Critical or Blocker by impact.
For each lowered severity, dismissed primary finding or relaxed verdict,
state the original assessment and the evidence that changed it. A different
rating scale alone cannot justify a downgrade.

Every summary must include this exact verdict line:

```markdown
**{verdict}** · Blocker {B} · Critical {C} · Minor {M} · Suggestion {S} · Question {Q}
```

Localize only the verdict on this line. Replace every placeholder with
the corresponding open count, including zero. Count each item once.
Exclude group headings, verification gaps and closed items.

Choose the first applicable verdict.

1. **Changes required** when any Blocker or Critical is confirmed or a
   primary requirement to make changes still stands.
2. **Insufficient evidence** when material gaps prevent a reliable conclusion
   or the primary still requires discussion before merge.
3. **Acceptable with comments** when any Minor or Suggestion remains.
4. **Questions for the author** when only Questions remain.
5. **No issues found** when no open items remain.

Limit the verdict to the reviewed scope. A skip alone does not determine
the verdict. Report material gaps even when changes are required.

## Classification

Give each observation one classification supported by the evidence.

| Category | Meaning |
|---|---|
| Blocker | Blocks merge, e.g. data loss, a serious vulnerability, a broken build or an unusable primary scenario. |
| Critical | Requires a fix before merge, e.g. a regression, contract violation or substantial architectural risk. |
| Minor | Confirmed local issue with limited impact. A fix is desirable. |
| Suggestion | Optional improvement with a concrete benefit. |
| Question | A concern whose assessment depends on unresolved design rationale. |
| Verification gap | Required verification is blocked by missing evidence or unavailable capabilities. |

Weigh impact and likelihood. Explain why Blocker and Critical findings
require a fix before merge. Base severity on demonstrated consequences.
Preserve material uncertainty.

## Findings

Order findings by severity. Give each an ID, short title, severity,
category, location where applicable, evidence and consequences.
Propose a fix when justified. Use verified links or plain paths and lines.

## Questions and gaps

Ask the author only when available evidence cannot resolve a concern
and the answer could materially change the assessment. Explain the
observation, reason for concern and what remains unclear.

Present Questions separately after Suggestions. Questions have no defect
severity and do not require changes.

Give material verification gaps a separate section with the missing
evidence, its effect on the assessment and the next check. Mention
routine skips in the summary only.

## IDs and grouping

Use one numeric sequence across findings, questions and gaps. Start at 1.
Use literal IDs in headings or bold text so Markdown cannot renumber them.

For related but independently actionable findings, give the group a
number and its children IDs such as 2.1 and 2.2. Selecting 2 selects the
whole open group. Place it under its highest open severity and label
each child individually.

## Repeat reviews

Use available conversation history or supplied reports. Match items by
cause and affected behavior across edits and moves. Preserve IDs across
changes in classification, severity and display order.

Recheck prior items against the current snapshot and author responses.
Separate confirmed fixes, resolved questions, open items and items that
could not be rechecked.

Resolve questions when evidence removes the concern. Reclassify them
when evidence establishes a defect or improvement. Missing answers alone
do not increase severity.

Never infer resolution from a missing mention. Allocate new IDs above
the highest previously used number at that level. Never recycle retired
IDs. Without history, start a fresh sequence.
