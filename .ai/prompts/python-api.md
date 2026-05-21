# Python Utility Prompt Template

Use this prompt when adding a Python utility or AWS client helper.

```text
Add a Python utility for [capability].

Goal:
- [Describe the user-facing behavior]

Constraints:
- Follow repository Python standards
- Use Python 3.12 type hints
- Use src/utils/logging.py for structured logging
- Keep AWS clients injectable for tests
- Do not hardcode account IDs, buckets, regions, or credentials
- Generate minimal delta changes only

Allowed files:
- src/[area]/[file].py
- tests/[area]/test_[file].py if tests exist

Acceptance criteria:
- python -m compileall src passes
- Behavior is testable without live AWS calls
- No unrelated utilities are created
```
