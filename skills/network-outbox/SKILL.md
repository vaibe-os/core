---
name: network-outbox
description: Use whenever the user asks to tell, send, forward, or assign something to another vAIbe-OS instance, including through a department or team name.
---

# Send an inter-instance message

Run `vaibe network peers` and `vaibe message types`. Match the user's words to
the paired instance's name and summary and suggest an installed message type
that can carry the request.

Suggest `core/agent.prompt` for a general request that needs an answer. Offer
package-specific types when they fit the user's intent, such as a proposal
for a tracked task. Send replies to existing messages through
`network-inbox` so they stay linked to their requests.

Use the active harness's native question tool to confirm the recipient and
ask which message type to send, even when both seem clear from the request.
Preselect the likely options when the tool supports it. If no peer matches,
ask the user to identify a paired instance. If no suitable type is installed,
explain that and await a decision about installing a package.

When the destination has a published `members` list, confirm whether the
message goes to the general inbox, is visible to the team with an assigned
reviewer, or is private to one member. Use the user's intent to suggest the
choice and confirm the exact member when needed. If the intended member
is missing from the list, ask how to proceed before changing the audience.

Read the selected type's `payload_schema` from `vaibe message types`.
Use the user's request to fill the payload. Ask for missing information
required by that schema and reuse answers already given. Show the recipient, audience,
type, and exact information to be sent. Ask the user to confirm sending
when the payload has changed since the previous confirmation or has yet
to be confirmed.

On approval, pass the payload as JSON data on stdin to
`vaibe message send --package <package> --type <type> --version <version> --file - <peer-id>`.
For member-specific delivery, add `--visibility assigned` or
`--visibility private` with `--member <id>`. Send to the general inbox when
the user approves that audience. A joined team clone sends through the
shared outbox under the team's identity. Keep the operation ID stable when
retrying an uncertain team send with `--operation-id <uuid>`.
Report the message ID and status returned by the command. Use `vaibe message outbox` to report
delivery when the user asks, and `vaibe message inbox` to look for a reply.

## Complete handoff

For new task proposals use project-management/task.proposal v2. Read every
provided document in full. Put the complete text in requirements, including
headings, lists, tables and constraints. For a text document use the source
string directly in JSON and compare it with the decoded field. Record user
corrections explicitly and preserve unaffected sections. Keep the outcome
and acceptance criteria actionable. Never silently summarize or rely on an
MR, follow-up comment or access to the sending instance. Do not attach files.

Before the confirmation above, compare all inputs against the outgoing data.
Check every field for private content, cross-instance references and missing
details. Show the source inventory, text length, amendments and any omissions.
If the content cannot be represented faithfully, exceeds a delivery limit or
contains a forbidden reference, pause before sending. Offer an independent
document such as Google Drive or another channel accessible to the receiver.
Obtain explicit permission for uploading, sharing and the audience. Verify
access through authorized evidence without entering another instance.
Never grant public access by default. Report unresolved omissions and ask
for a decision. A delivery receipt proves delivery only.
