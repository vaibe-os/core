---
name: core-setup
description: Help someone start, resume or design a personal or team instance, plan access, prepare repositories and introduce the first project.
---

# core-setup

## Start where the person stopped

For a new instance, start the interactive wizard before any shell call. Use `vaibe-start` when present. Otherwise follow interactive-patterns and ask for the first missing decision through the native question tool. Offer concrete outcomes such as organizing knowledge, tracking projects and tasks, or coordinating a team. Keep a supplied folder and the current agent. Explain the recommended packages, then review the folder, name, agents and packages with Create, Change and Cancel choices. Wait for explicit approval before running `vaibe instance new` with the reviewed flags and destination. Use the startup command reference without discovery probes.

For an existing instance, reuse the current inventory. Only if needed, check `vaibe instance info` or `vaibe package list` in the intended root. If a person is stuck, give one next step based on the observed obstacle. For example, open the exact root in the selected editor and check that project-create is visible. A new editor profile is optional. Before installing one, let them choose the agent or decline. Use `vaibe agent install codex` or `vaibe agent install claude` only for the chosen profile. Never overwrite personal edits.

Offer core alone for guidance, files and checks. Add project-management for people, projects, plans and reviewed tasks, gitlab for linked development issues and youtrack for live service history. Packages can be added later. Moving an instance requires the manifest, its tracked files and accessible package sources. Personal work can stop here. Apply mentorship and interactive-patterns. Preserve confirmed choices, including the first unanswered decision, in an authorized setup note or the conversation before permission to write.

## Design a team with the maintainer

Walk one real handoff together before creating anything. For example, a coordinator receives case R-104 and an engineer investigates. Build an editable table of people, project IDs, repositories, readers, writers, devices, extensions, knowledge sources and permitted message directions. Show the implications, invite questions and let the maintainer change the plan. Illustrative split:

| Instance | Who needs it | Scope |
| --- | --- | --- |
| Team | coordinator and engineer | client case and due date, YouTrack request, agreed outcome |
| Engineering | engineer | reproduction steps, fix and product repository links, GitLab and YouTrack |

A coordinator can follow the client request without access to technical notes because these live in separate repositories with separate memberships. Folders inside a shared checkout cannot restrict reading. Keep directors' records out of both. Keep product repositories separate. Share only information approved for all recipients, including future readers. Confirm the audience for each transfer.

## Prepare and publish

1. Show paths, packages, editor and readers for each proposed root. Use `vaibe instance new --harness codex --package project-management team` as an example. Adapt to the agreed choices. Reuse existing instances after checking their identity. Run `vaibe repository init team engineering` on the approved folders. Check Git status and ignored files, credentials, local commits and the intended main branch. Preserve local changes.
2. Preview `vaibe repository publish --provider gitlab team https://gitlab.example.org/group/team` without confirmation. Offer GitLab, GitHub or Gitea with the matching provider and CLI. For Gitea include `--login` with the configured tea login. Only GitLab connects to this team server. Explain visibility and ask before publication. After a pause recheck the authenticated account, URL, remote state and local changes. Use `--existing` only for a verified existing destination and `--confirm` only on authorization. Verify both private repositories and return their actual links. Report partial success and resume only what is missing.
3. For the team server, verify a unique internal member card with the matching GitLab contact. A username may differ from the login. Reuse known answers. Stop on ambiguity. A maintainer adds each project URL, sets panel grants and directions separately, and sends a private invitation per device. Use `vaibe device join` via hidden input and verify `vaibe device status`. Check each device independently. Never paste credentials in chat.
4. For each project, plan, meeting and document, compare source, author, date, readers, existing identity, destination and links. Apply the owning extension's rules and deduplicate by source before import. Verify as the intended reader. Keep tracker comments in the tracker. Use the linked issue to introduce the case, author, time and next decision to a newcomer. Disclose missing access. Do not copy private information to compensate. Recheck permissions after a role change.
