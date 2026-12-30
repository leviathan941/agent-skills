# Implementation quality review

Start from the changed code. Review every changed hunk, including
declarations, expressions, call sites, tests and configuration. Group
equivalent mechanical changes. For generated output, focus on its source
and relevant integration.

Evaluate implementation choices even when the overall solution is correct.
Look for concrete opportunities to make the code safer, simpler or easier
to maintain.

## What to examine

| Area | Questions |
|---|---|
| API design | Can callers omit essential information, construct invalid states or accidentally misuse the API? Are defaults, overloads and exposed capabilities justified? |
| Contracts | Are preconditions, assertions, nullability and failure handling consistent with the surrounding code? Are stronger requirements necessary? |
| Types and representations | Does the owner of each type control its interpretation and conversions? Are mappings or implicit agreements duplicated across boundaries? |
| Simplicity and reuse | Can code, parameters, wrappers or repeated decisions be eliminated? What guarantee would be lost? Can callers obtain data directly from its owner? |
| Code and test ownership | Does the code belong to this component and dependency layer? Do tests exercise the relevant contract at an appropriate level? |
| Clarity | Could names, comments, arguments or control flow cause a specific misunderstanding or maintenance error? |
| Encapsulation and state | Can visibility, mutability, scope or lifetime be reduced? Are state transitions, cleanup and notifications controlled by the appropriate owner? |

## Consider alternatives

Identify what the implementation must accomplish independently of how
it does so. For each significant implementation decision, actively consider
a simpler or safer alternative. Identify what the current implementation
gains or loses compared with that alternative.

Investigate existing mechanisms when the change introduces manual
conversions, duplicated behavior, new abstractions or opportunities
for accidental misuse. Look for domain operations and capabilities of
the language, framework or library. Check promising alternatives through
their definitions or representative uses.

Keep searches for alternatives within the affected module and its
available dependencies. Stop when sufficient evidence is available.

Compare alternatives against the same requirements. Correct behavior alone
does not establish that the implementation is preferable. Consider
compatibility, ownership, lifetime and maintenance cost. Prefer removing
unnecessary work and reusing suitable mechanisms before adding abstractions.

Distinguish compatibility requirements for existing callers, persisted
data and external contracts. Explain the benefit of preventing plausible
misuse and the cost of changing the interface.

Report worthwhile improvements with their specific benefits and trade-offs.
Omit stylistic preferences without a demonstrated benefit.
