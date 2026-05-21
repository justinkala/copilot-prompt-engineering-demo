# Copilot Prompt Engineering Demo

This repo is a compact, realistic platform engineering demo for showing how AI-assisted engineering quality changes when prompts, context, repository instructions, and acceptance criteria are engineered deliberately.

The goal is not bigger prompts. The goal is controlled context.

## What This Repo Demonstrates

- Good vs bad prompting
- Context window engineering
- Repository-level AI instructions
- Prompt compression
- Hallucination reduction
- Review and acceptance metrics
- AI governance patterns
- Acceptance quality for infrastructure and Python changes

## Demo Flow

1. Show the repo structure.
2. Compare generic prompts with structured prompts.
3. Demonstrate context quality by opening unrelated files, then narrowing context.
4. Show `.github/copilot-instructions.md` as reusable engineering context.
5. Use `.ai/prompts/` as reusable prompt assets.
6. Review `metrics/results.md` to make the demo measurable.

## Live Demo Prompts

Bad prompt:

```text
create terraform for eks
```

Better prompt:

```text
Create autoscaling support for the existing EKS node group module.

Requirements:
- Follow the existing terraform/modules/eks structure
- Do not add provider blocks
- Reuse tags from locals.tf
- Generate only delta changes
- Add variables and outputs separately
- Follow least privilege IAM
```

Compressed prompt after repository instructions are loaded:

```text
Create S3 utility for MWAA logs. Follow repository standards.
```

## Core Message

AI-assisted engineering maturity is not about asking AI more questions. It is about engineering context, constraints, and reusable standards.
