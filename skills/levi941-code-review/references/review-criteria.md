# Review criteria

Follow the allocation in SKILL.md. Evaluate consequences against the
baseline using the project's actual constraints. An applicable check
can yield no findings.

## Solution review

Start from requirements and scenarios. Trace them through the system
to observable outcomes.

1. **Scenario completeness.** Trace significant paths from real entry
   points. Consider alternative paths, failures, state changes and
   concurrent operations. Check which assumptions can become invalid
   and whether the available guarantees suffice at the point of action.
   Distinguish missing behavior from intentional scope boundaries.

2. **Architecture and maintainability.** Check responsibilities, contracts,
   dependencies and state ownership against established patterns.
   Consider how a plausible extension would affect the design and where
   it could introduce coordinated changes or errors.

3. **Simplicity.** Look for unnecessary state, branches, layers and
   duplication. Consider existing mechanisms and simpler ways to achieve
   the same behavior while preserving ordering, lifetime and other
   required guarantees.

4. **Consistency.** Compare paths serving the same purpose. Check
   preconditions, state transitions, error handling and data lifetimes.
   Establish the consequence of a difference or what justifies it.

## Baseline review

| Area | Evidence to examine |
|---|---|
| Correctness | Boundary values, invariants, branching, failure propagation and cleanup. |
| Requirements | Confirmed requirements, incomplete behavior and unintended scope expansion. |
| Regressions | Existing callers, observable behavior, stored data and compatibility. |
| Tests | Meaningful assertions, observable behavior and missing regression coverage. |
| Security | Trust boundaries, validation, authorization and sensitive data exposure. |
| Performance | Repeated work, blocking, memory and resources under realistic workloads. |
| Project standards | Documented conventions and architectural constraints. Cite applicable rules. |
