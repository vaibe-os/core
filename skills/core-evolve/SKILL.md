---
name: core-evolve
description: Use when the user asks to evolve vAIbe-OS, capture a reusable insight, or improve a rule, skill, or workflow that affects future work.
---

# Evolve vAIbe-OS

Use this skill when a correction, recurring pattern, or capability gap suggests a lasting improvement to the workspace. Use the current conversation and workspace evidence to recover context the user has already supplied. Apply changes within the scope the user authorized.

## Assess the change

1. Describe what happened, the evidence you have, and what should work better next time. Distinguish an observed problem from a hypothesis. Identify the affected rule, skill, command, or other canonical resource and who benefits from the change.
2. Read the relevant parts of the active `ontology`, `manifesto`, and `guards` rules. Check that the change captures useful context, responds to evidence, preserves human control, advances the user's goal, and retains knowledge that still matters. Revise a proposal that would lose important context or weaken a protection.
3. Choose the narrowest owner that can maintain the change. Use the table below to find the working copy. When a missing decision affects ownership, behavior, or consequential loss, use the native question tool specified by `interactive-patterns`.

| Scope | Where to work | Deliverable |
|---|---|---|
| Core | The source checkout for `vaibe-os/core`, or the verified upstream of the core fork this instance uses | A justified patch and pull request for the core repository |
| Another package | The owning package's source checkout | A justified patch and pull request for that package |
| This instance | The existing canonical file in this instance. Place new local rules, skills, commands, agents, MCP definitions, and guards under `.vaibe/instance/`. | An in-place change with its rationale and verification |

Use core for behavior that belongs across vAIbe-OS instances. Use a package for behavior owned by that package's domain. Keep team conventions, private context, and instance-specific decisions with the instance. If a change spans owners, keep each patch independently reviewable and identify any dependency between them.

## Apply instance changes

Edit the instance's canonical files in place. Apply the updated practice to related work that is already open when it is within the requested scope. Preserve the relevant context or a traceable replacement when retiring material. Record durable decisions in the owning artifact so a future session can recover the reason.

Regenerate affected harness files with `vaibe harness install` and run `vaibe instance guards` when the instance can support those checks. Report the changed files, the reason, and what was verified or could not be verified.

## Prepare a package contribution

1. Verify the owning repository and its target branch. In an instance, inspect the declared dependency in `vaibe.yaml` and the installed package's `.vaibe-package-source` marker when present. For a local path, inspect the source checkout's Git remote. Resolve forks or ambiguous targets from the contribution context or with the user.
2. Read the source repository's instructions and use a separate working branch from the verified base. Make and test the change in that checkout. Treat `.vaibe/packages/<name>/` as installed reference material and regenerate native harness files from canon. If the source checkout or upstream is unavailable, prepare the best supported proposal and state what remains needed to produce the patch or PR.
3. Verify with the repository's checks and, for behavior exposed through a harness, exercise the change in a test instance using the modified package. Record checked behavior, known limits, and any migration or rollout implications.
4. Prepare a PR title and body for the owning repository. Include the observed problem, why the change belongs in this package, the proposed behavior, and the verification results. Use a minimal reproducible example suitable for the target repository. Keep private workspace material, credentials, and raw conversation history out of the PR.
5. When the user has authorized publication, push the contribution branch, open the PR against the verified target, and provide its URL. Otherwise hand off the local branch or patch and the complete PR text. Leave rollout to the package's normal review, merge, and installation workflow.
