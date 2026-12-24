---
name: network-outbox
description: Deliver an approved full document or message to an explicitly authorized destination on the team server.
---

# network-outbox

Confirm the current instance with `vaibe device status`. Resolve a unique destination project ID on this server, the permitted direction and who can read the message. Distinguish a request to draft from permission to send. Show the audience and exact content for approval unless already supplied and authorized.

Send the complete approved UTF-8 document, including headings, tables, criteria, provenance and corrections. Check that recipients can use every necessary reference without another checkout. Keep private discussion, local-only paths, secrets and unauthorized material out. If redaction would change the document, stop and agree on a shareable version. Check the actual byte count (1–65536). For a larger document or binary file agree on a shared location with verified access before sending. Never silently summarize, truncate or split it.

Run `vaibe message send --to PROJECT_ID --file request.md`. For a clarification use `vaibe message comment --file correction.md ID` on the original instead of creating another request. Retain the receipt and operation UUID. On uncertainty reconcile before retry, then repeat identical bytes with the same `--key` across devices. A new authorized action needs a new key. Check delivery, read and decision separately. A stopped chat receives no automatic execution.
