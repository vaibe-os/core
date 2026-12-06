# Changelog

## v0.10.0 — 2026-12-06

First tagged release of the vAIbe-OS core package.

- Provide the ontology, manifesto, and rules for working with canonical files. Require the active harness's interactive question tool when user input is needed.
- Declare eight read-only workspace guards, including checks for rule entrypoints, skill metadata, broken internal links, and drift in generated harness files.
- Route natural-language requests to the `network-outbox` and `network-inbox` skills. Support direct instance mailboxes and shared team mailboxes.
- Include `agent.prompt` and `agent.prompt.reply` message types for requesting work from another instance and returning its answer.
- Add the `core-evolve` skill for improving an instance in place or preparing a pull request for the package that owns a proposed change.
