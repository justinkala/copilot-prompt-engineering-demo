# Strong Prompt Patterns

## Pattern 1: Extend Existing Code

```text
Extend the existing Terraform module at terraform/modules/eks to support node group autoscaling.
```

Why it works:

- It anchors the model to known structure.
- It avoids architecture invention.

## Pattern 2: Add Constraints

```text
Do not add provider blocks. Reuse locals.common_tags. Add variables and outputs separately.
```

Why it works:

- It reduces hallucinated Terraform structure.
- It improves review quality.

## Pattern 3: Limit File Scope

```text
Only change terraform/modules/eks/main.tf, variables.tf, and outputs.tf.
```

Why it works:

- It protects unrelated files.
- It makes acceptance easier to inspect.

## Pattern 4: Compress Repeated Standards

```text
Follow repository standards.
```

Why it works:

- Repository instructions carry recurring constraints.
- Prompt tokens are saved for task-specific detail.
