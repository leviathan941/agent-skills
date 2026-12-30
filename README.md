# Agent skills for code review

Turn a diff into a numbered review, then choose which findings to fix.
Both skills work independently. You can start with a local diff or a plain
list of findings without opening a pull request.

| Skill | When to use it |
| --- | --- |
| [levi941-code-review](skills/levi941-code-review/SKILL.md) | Check behavior, design and implementation quality. Get one prioritized report in chat with evidence, stable IDs and verification gaps. |
| [levi941-fix-review-findings](skills/levi941-fix-review-findings/SKILL.md) | Fix selected findings one at a time. Inspect the checks and review results before moving on. |

## Install

With Node.js and npm available, run these commands from the target project.
Replace `/path/to/agent-skills` with the absolute path to this checkout.

```sh
npx skills add /path/to/agent-skills --list
npx skills add /path/to/agent-skills -a codex -y
```

To install just one skill, append `--skill levi941-code-review` or
`--skill levi941-fix-review-findings` to the installation command.
To update a local installation, update the checkout and repeat the install.

## Try it in Codex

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

## What to expect

- The review skill works standalone or alongside a project reviewer. It
  leaves the code unchanged and keeps the report in chat by default.
- The fix skill accepts feedback from any source. It edits locally and
  requires separate instructions to commit, push or reply to discussions.
- Both follow project instructions and respond in your language. Available
  tools determine which tests and linked discussions the agent can access.
- Independent passes can use multiple agents. Without subagent support,
  reviews run sequentially and fixes receive a disclosed self-review.

## Check the collection

Run `ruby scripts/validate.rb` from the repository root, then use the
`--list` command above to check discovery.

[MIT license](LICENSE)
