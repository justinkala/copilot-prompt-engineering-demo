# GitHub Actions Prompt Template

Use this prompt when changing CI/CD workflows.

```text
Update the GitHub Actions workflow at [workflow path].

Goal:
- [Describe the workflow behavior]

Constraints:
- Follow repository GitHub Actions standards
- Use least privilege permissions
- Do not introduce long-lived cloud credentials
- Prefer OIDC for AWS authentication
- Keep jobs focused and reviewable
- Generate minimal delta changes only

Acceptance criteria:
- Workflow syntax is valid
- Permissions are scoped to required actions
- No unrelated jobs are changed
```
