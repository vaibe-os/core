# Receive a proposal on a team server

The `core-mailbox` skill handles one proposal or one pass over the inbox.
It accepts delivered, assigned `project-management/task.proposal` v1 and v2 messages.
Use v0.1.0 of the CLI, core, project-management and gitlab.
The server commands
`message inbox` and `message show` must expose the current `team_address`.
No background process starts on installation. The core script selects a handler by message type and version. The project-management proposal script validates and formats the content. The configured provider builds and submits a draft. The host checks authorization, limits access to this delivery and persists receipts.

Run only from a trusted, current server checkout of the receiving main
branch. Use a supervisor to supply the following environment variables
outside Git. Never run the tool or load configuration from an incoming branch.

| Environment | Purpose |
| --- | --- |
| `VAIBE_MAILBOX_INSTANCE_ID`, `VAIBE_MAILBOX_SENDERS` | Receiver UUID and comma-separated allowed sender UUIDs |
| `VAIBE_MAILBOX_PROVIDER` | Delivery adapter selected by the operator. Set to `gitlab` for GitLab drafts. |
| `VAIBE_MAILBOX_REVIEWER` | Fixed reviewer login, independent of the assignee |
| `VAIBE_MAILBOX_GITLAB_URL`, `VAIBE_MAILBOX_GITLAB_PROJECT_ID` | Trusted HTTPS origin and numeric private instance project ID |
| `VAIBE_MAILBOX_BOT`, `VAIBE_MAILBOX_GITLAB_TOKEN` | Dedicated Developer account login and API credential, required only for publishing |
| `LLM_BASE_URL`, `LLM_API_KEY`, `LLM_MODEL` | Approved HTTPS gateway ending in /v1, per-instance masked key and model, required only for recommendations |

Use the installed command from the instance root for a **local preview**:

```sh
vaibe run core mailbox preview --sender "$SENDER" --message "$MESSAGE_ID"
```

By default no external service is contacted. The preview includes message
content and must not go into logs. Recommendation and publication require distinct
operator authorizations:

- `--recommend` sends the proposal fields and a compact list of active or
  preparing projects to the gateway. Only project names and the first line
  of each description are used. Check the gateway's masking policy before
  enabling this switch. The tool requests at most 200 completion tokens.
  It skips oversized prompts. A suggestion must match exactly one directory
  entry by code or exact project name. If one project's name matches another
  project's code, the recipient chooses manually. When the model cannot
  choose, it can return a clarifying question.
- Replacing `preview` with `publish` checks the destination, service account and current recipient.
  It creates a branch named `mailbox/<sender>/<message-id>` from main using
  the [empty commit API](https://docs.gitlab.com/api/commits/#create-a-commit)
  and requests a draft MR with the proposal and recommendation in its
  description. GitLab must support empty commits and draft MRs without
  changed files. No task file is created. All repository readers can see the
  description. Never enable this operation for a restricted audience.

Use a unique member username or full name when inviting a device. Each
recipient needs one matching internal member card and one GitLab contact.
A missing, private, ambiguous or unassigned delivery stops processing.
Replays look up existing MRs including closed and merged ones. If the branch
exists without a matching MR, inspect it manually. The handler never overwrites
branches, merges or replies. A concurrent change during GitLab writes requires
human review. A failed operation does not imply that GitLab made no change.

### Scan the inbox once

Use the same server checkout and routing configuration as for a single proposal.
Without publication, the scan checks headers only. Its counts can include
replies that the CLI identifies only when opening a message. The preview
uses no service credentials, model calls or receipt files.

```sh
vaibe run core mailbox scan
```

For an authorized POSIX server, set `VAIBE_MAILBOX_STATE_DIR` to an existing
absolute directory outside the checkout, owned by the worker with mode 0700.
Use one persistent local directory per instance, shared by every publisher.
Add `--publish` to authorize draft MRs and optionally `--recommend` to
authorize a paid suggestion for each new proposal. Never run a separate
publisher without this directory alongside a scanner. The single-message
publisher also requires this journal. A single-message preview
with `--recommend` is a separate, billable request.

The worker checks for a clean main branch and compares its revision with
GitLab before publishing. The operator must keep main current and serialize
updates with scans. Installation starts no timer. A scan runs once, without
claiming messages or sending decisions. It reports counts only. A nonzero
exit can indicate partial success. Verify GitLab before intervening.

The private SQLite journal stores instance, sender, message ID, phase and MR
number. Back it up with the mailbox. Losing it can allow repeated model calls.
After interruption during a model request, the next scan leaves project
selection to the recipient. After an uncertain publication, it looks for an
existing MR in any state. A missing MR or an orphan branch requires operator
review. A completed receipt prevents duplicate drafts. Publishing scans still reconcile questions on the original open MR.

## Clarifications

A published scan reads the recorded MR in the receiver's private project.
The assigned member requests clarification with a new non-internal comment
starting with `@vaibe-os уточнить` on its own line. Only the following text
is sent. No edited or system note is forwarded. Questions reach the original
author privately. The server clears the assignee and adds `Ожидает уточнения`.
Each answer is posted once by the bot. After the last answer the server
removes its label and restores the original assignment if still vacant.
Keep both SQLite stores through backup and rollback. Investigate failed
deliveries rather than deleting receipts or manually resending mail.
