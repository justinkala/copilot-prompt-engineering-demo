# Terraform Module Prompt Template

Use this prompt when extending an existing Terraform module.

```text
Extend the existing Terraform module at [module path].

Goal:
- [Describe the capability to add]

Constraints:
- Follow repository Terraform standards
- Do not add provider blocks inside modules
- Reuse existing locals and tags
- Keep environment values outside the module
- Generate minimal delta changes only
- Add variables in variables.tf
- Add outputs in outputs.tf
- Follow least privilege IAM

Allowed files:
- [module path]/main.tf
- [module path]/variables.tf
- [module path]/outputs.tf
- [module path]/locals.tf only if needed

Acceptance criteria:
- terraform fmt passes
- Module interface is documented through variable descriptions
- No unrelated files changed
```
