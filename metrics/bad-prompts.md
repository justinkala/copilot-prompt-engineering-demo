# Prompt Anti-Patterns

## Anti-Pattern 1: Ambiguous Prompt

```text
fix this
```

Risk:

- The model guesses the problem.
- Reviewers receive broad, untraceable diffs.
- Acceptance criteria are missing.

## Anti-Pattern 2: Huge Context Dump

```text
Here is my entire architecture...
```

Risk:

- Important constraints get buried.
- Token budget is spent on low-value context.
- The model optimizes for summarization instead of implementation.

## Anti-Pattern 3: No Constraints

```text
Create Kubernetes deployment
```

Risk:

- No namespace, resource limits, rollout strategy, labels, or security context are defined.
- The model invents conventions.

## Anti-Pattern 4: Asking AI to Invent Architecture

```text
Design the whole platform
```

Risk:

- The model produces a plausible architecture that may not fit the existing system.
- Review burden shifts from code quality to architecture correction.

Better framing:

```text
Extend the existing platform pattern for one new workload.
```
