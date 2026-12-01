# Route inter-instance requests

When the user asks to send a request, task, or update to another vAIbe-OS
instance, use the `network-outbox` skill. This applies to natural-language
requests that name a department, team, or workspace and to requests that
name a peer directly. Check whether the described recipient is a paired
instance and confirm the recipient and type through the native question tool.

When the user asks to check, read, or act on incoming messages or responses
from another instance, use `network-inbox`. Users can describe the work in
ordinary language. The agent runs the networking commands on their behalf.
