# Repository Standards

Use these standards for all AI-assisted code generation in this repository.

## General

- Generate minimal diffs.
- Prefer extending existing patterns over creating new architecture.
- Do not invent files, services, regions, account IDs, clusters, buckets, or IAM roles.
- Ask for missing acceptance criteria when the change cannot be implemented safely.
- Include tests or validation steps for behavioral changes.

## Python

- Use Python 3.12.
- Use type hints for public functions.
- Use structured logging from `src/utils/logging.py`.
- Do not use `print` for application logging.
- Keep AWS client construction injectable for tests.
- Avoid broad `except Exception` blocks unless the exception is logged and re-raised or intentionally handled.

## Terraform

- Do not add provider blocks inside modules.
- Reuse module-level `locals.tf` values, especially common tags.
- Keep environment-specific values in `terraform/envs`.
- Follow least privilege IAM.
- Add variables in `variables.tf`.
- Add outputs in `outputs.tf`.
- Prefer small, reviewable changes.

## GitHub Actions

- Pin action versions to major versions.
- Use least privilege `permissions`.
- Avoid long-lived cloud credentials.
- Prefer OIDC role assumption for AWS deployments.
- Keep jobs focused and independently reviewable.

## Prompting Standard

Good prompts should include:

- Existing file or module to extend
- Desired behavior
- Constraints
- Files allowed to change
- Acceptance criteria
- Validation command

Avoid prompts that ask the model to invent broad architecture from scratch.
