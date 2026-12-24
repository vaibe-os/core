# Team conversations

Use a CLI and team server from the same development revision for these commands. See the [server guide](https://github.com/vaibe-os/cli/blob/main/docs/network.md) for deployment, invitations and recovery. No local mail database, supervisor or background agent is required.

| Goal | Command |
| --- | --- |
| Connect a device privately | `vaibe device join` |
| Verify local identity | `vaibe device status` |
| Inspect outstanding work | `vaibe message inbox --pending` |
| Retrieve both directions on request | `vaibe message inbox` |
| Send a document | `vaibe message send --to 20 --file request.md` |
| Acknowledge one received entry | `vaibe message read 101` |
| Clarify the request | `vaibe message comment --file question.md 101` |
| Decide with a reason | `vaibe message decide --decision accepted --file reason.md 101` |
| Return an independent result | `vaibe message reply --file result.md 101` |
| Publish an existing proposal branch as maintainer | `vaibe message publish 101` |

IDs are examples. Use the actual receipt for each entry. A lost response leaves the effect unknown. Retry the identical operation with its original `--key` UUID. Share that UUID between devices performing the same operation. The default saved key is local. For a deliberately new identical message use a fresh key.

Sent and delivered times reflect the server commit. A read receipt applies to one entry. A decision belongs to an incoming original. The result has its own delivery and read receipts. Record human acceptance in the corresponding task. A linked result cannot be decided through the original request's decision endpoint.

[Review workflow](../skills/core-mailbox/SKILL.md) · [Sending](../skills/network-outbox/SKILL.md) · [Receiving](../skills/network-inbox/SKILL.md)
