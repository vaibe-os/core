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

Read the selected type's `payload_schema` from `vaibe message types`.
Use the user's request to fill the payload. Ask for missing information
required by that schema and reuse answers already given. Show the recipient,
type, and exact information to be sent. Ask the user to confirm sending
when the payload has changed since the previous confirmation or has yet
to be confirmed.

On approval, pass the payload as JSON data on stdin to
`vaibe message send --package <package> --type <type> --version <version> --file - <peer-id>`.
Report the message ID and queued status. Use `vaibe message outbox` to report
delivery when the user asks, and `vaibe message inbox` to look for a reply.
