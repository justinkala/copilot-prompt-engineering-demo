# Live Demo Guide

Use this as the presenter runbook for the repository demo.

## 1. Open With The Repo Structure

Talk track:

```text
This repo is intentionally structured for AI-assisted engineering. It has standards, reusable prompts, realistic Terraform modules, Python utilities, CI, and metrics.
```

Open:

- `.github/copilot-instructions.md`
- `.ai/prompts/terraform-module.md`
- `terraform/modules/eks`
- `metrics/results.md`

Key message:

```text
The goal is not bigger prompts. The goal is controlled context.
```

## 2. Show Bad Prompting

Prompt:

```text
create terraform for eks
```

What to point out if the generated result drifts:

- Provider duplication inside modules
- New files that were not requested
- Hardcoded values
- Broad IAM permissions
- Large diffs
- Output that looks plausible but does not fit the repo

Metric framing:

| Metric | Expected Result |
|---|---|
| Attempts | 4-5 |
| Files Changed | 8-11 |
| Output Tokens | High |
| Useful Code | Medium |
| Review Burden | High |

## 3. Show Good Prompting

Prompt:

```text
Create autoscaling support for the existing EKS node group module.

Requirements:
- Follow the existing terraform/modules/eks structure
- No provider blocks
- Reuse tags from locals.tf
- Generate only delta changes
- Add variables and outputs separately
- Follow least privilege IAM
```

What to point out:

- Fewer files changed
- Existing module pattern reused
- Variables and outputs are cleanly separated
- Review is faster because the requested scope is visible in the diff

Metric framing:

| Metric | Expected Result |
|---|---|
| Attempts | 1 |
| Files Changed | 2-3 |
| Output Tokens | Lower |
| Useful Code | High |
| Review Burden | Low |

## 4. Show Context Window Engineering

First, open several unrelated files:

- `metrics/bad-prompts.md`
- `.github/workflows/deploy.yml`
- `src/dags/databricks_refresh.py`
- `terraform/envs/prod/main.tf`
- `README.md`

Then ask a vague prompt:

```text
add autoscaling
```

Point out how the result is more likely to guess.

Next, close unrelated files and keep only:

- `terraform/modules/eks/main.tf`
- `terraform/modules/eks/variables.tf`
- `terraform/modules/eks/outputs.tf`
- `.github/copilot-instructions.md`

Rerun the structured prompt.

Key message:

```text
Context quality matters more than context quantity.
```

## 5. Show Prompt Compression

Long prompt:

```text
Use Python 3.12. Use structured logging. Keep AWS clients injectable. Do not hardcode buckets or regions. Generate minimal diffs. Reuse existing utilities.
```

Compressed prompt:

```text
Create S3 utility for MWAA logs. Follow repository standards.
```

Point out that `.github/copilot-instructions.md` carries the repeated standards.

## 6. Show Reusable Prompt Assets

Open:

- `.ai/prompts/terraform-module.md`
- `.ai/prompts/python-api.md`
- `.ai/prompts/github-actions.md`

Talk track:

```text
Prompt engineering scales better when prompts become reusable engineering assets.
```

## 7. End With Metrics And Governance

Open:

- `metrics/results.md`
- `metrics/governance.md`

Closing line:

```text
AI-assisted engineering maturity is not about asking AI more questions. It is about engineering context, constraints, and reusable standards.
```
