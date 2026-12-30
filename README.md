# Agent skills

A collection of reusable agent skills for software development.
Install individual skills or combine them in the same conversation.

## Catalog

| Skill | When to use it |
| --- | --- |
| [levi941-code-review](skills/levi941-code-review/SKILL.md) | Check behavior, design and implementation quality. Get one prioritized report in chat with evidence, stable IDs and verification gaps. |
| [levi941-fix-review-findings](skills/levi941-fix-review-findings/SKILL.md) | Fix selected findings one at a time. Inspect the checks and review results before moving on. |

## Install

With Node.js and npm available, run the [Skills CLI](https://skills.sh/docs/cli)
from your project directory to choose skills and agents interactively.

```sh
npx skills add leviathan941/agent-skills
```

To install a specific skill for Codex, run either command.

```sh
npx skills add leviathan941/agent-skills --skill levi941-code-review -a codex
npx skills add leviathan941/agent-skills --skill levi941-fix-review-findings -a codex
```

Run `npx skills update` to update installed skills.

## Example workflow in Codex

Turn a local diff into a numbered review, then choose which findings to fix.
You can also start with a plain list of findings. Neither step requires a PR.

Ask for a review explicitly.

```text
$levi941-code-review Review my working tree against HEAD.
The limit parameter must accept zero.
```

An example excerpt from the report might read as follows.

> **Changes required** · Blocker 0 · Critical 1 · Minor 0 · Suggestion 0 · Question 0
>
> **1. Zero returns every item** · Critical · Correctness · limit.mjs:1
>
> The fallback treats 0 as an omitted limit. A caller requesting zero
> results gets the entire list. Apply the default only for an omitted limit.

Select findings by ID in the same conversation.

```text
$levi941-fix-review-findings Fix #1 and add a regression test.
```

The agent pauses after each fix, even if you select all findings. Ask a
question, request a revision or say “continue” to advance one step.
After the last fix, confirm when to review the whole branch or PR.
For a repeat review in another chat, include the previous report to retain IDs.

### Review and fix behavior

- The review skill works standalone or alongside a project reviewer. It
  leaves the code unchanged and keeps the report in chat by default.
- The fix skill accepts feedback from any source. It edits locally and
  requires separate instructions to commit, push or reply to discussions.
- Both follow project instructions and respond in your language. Available
  tools determine which tests and linked discussions the agent can access.
- Independent passes can use multiple agents. Without subagent support,
  reviews run sequentially and fixes receive a disclosed self-review.

## Check the collection

Run these checks from the repository root to validate the local files
and see which skills the CLI discovers.

```sh
ruby scripts/validate.rb
npx skills add . --list
```

[MIT license](LICENSE)
