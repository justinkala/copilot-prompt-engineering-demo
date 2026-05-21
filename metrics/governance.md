# AI Governance Checklist

Use this checklist when reviewing AI-assisted changes.

## Scope Control

- Does the change modify only the requested files?
- Are unrelated refactors avoided?
- Is the diff small enough for reliable review?

## Security

- Are IAM permissions least privilege?
- Are secrets, account IDs, and credentials absent from code?
- Are public network or storage settings intentional?

## Reliability

- Are validation commands documented?
- Are failure modes logged clearly?
- Can the behavior be tested without live cloud dependencies where practical?

## Maintainability

- Does the change follow repository standards?
- Does it reuse existing utilities?
- Are new abstractions justified by repeated use?

## Acceptance

- Are acceptance criteria stated before implementation?
- Can reviewers map each change back to a requirement?
- Are metrics captured for attempts, review fixes, files changed, and time?
