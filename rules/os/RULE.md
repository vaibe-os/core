# vAIbe-OS structure

vAIbe-OS is a file-based workspace for AI agents. Each workspace is an **instance**. Its root `vaibe.yaml` declares its name, package dependencies, and enabled harnesses such as Cursor and Kilo.

Read `ontology` for the system's purpose, `manifesto` for agent behavior, and `guards` for the invariants that protect the workspace.

Before asking the user for input, follow the mandatory `interactive-patterns` rule and use the current harness's native question tool.

- `.vaibe/instance/` holds resources specific to this instance, such as rules, skills, agents, MCP definitions, and commands.
- `.vaibe/packages/<name>/` holds installed copies of shared packages. Each package declares its resource directories in its own `vaibe.yaml`. The `core` package provides shared rules and other resources for working in vAIbe-OS.

Edit instance-specific resources under `.vaibe/instance/` and shared resources in their source package. A local resource overrides a packaged resource with the same kind and name.

Use the `core-evolve` skill to apply an instance improvement in place or prepare a pull request for the package that owns a shared improvement.

## Finding context

Use the narrowest relevant inventory. If a search is empty or unexpectedly short, check the root, permissions, filters, spelling, ignored paths and directory listing before claiming absence. Preserve exclusions for archived, private and superseded material. Distinguish inaccessible from absent. A matching name is a lead, not proof of identity.

## Tool calls

Before calling a tool, identify which results you need for the next decision. Group independent reads into one bounded call where supported. For example, read related rules together and collect branch, status and diff summary in one pass. Prefer native batch operations or parallel read-only calls when available. Limit output to relevant sections and keep each result and failure identifiable.

Reuse results from the current step until an edit, another actor, a wait or a required freshness check could change them. After a failure, retry only the affected check. Avoid repeating a full inventory to verify one change.

Keep separate calls when the next action depends on interpreting a result, needs different permissions or crosses an instance boundary. Never group actions to bypass approval. For a fixed, authorized sequence such as package installation and validation, stop at the first error and report the failed step.

For a new instance, start the interactive wizard in `vaibe-start` if available, otherwise `core-setup`. Ask for the first missing decision before any shell call. Use the startup command reference directly. For team design or stalled onboarding, use `core-setup` and reuse the known root and package inventory.

## Install a package

From the instance root check `vaibe.yaml`. For an existing dependency keep its declared source and revision. Run `vaibe package install` to restore missing dependencies and refresh tracked branches. To add project management use `vaibe package install project-management`. Other built-in names are `gitlab` and `youtrack`. Use the built-in catalog without web search. Ask for the source of an unknown package.

Both forms of package install build schemas and refresh enabled harnesses. Run `vaibe instance guards --format json` once after success. Do not regenerate again. If no harness is enabled, ask which editor to enable and use `vaibe harness add <name>`. Verify the enabled harness has the new skills. Tell the user what became available and how to start. For project management suggest `/project-create`, then `/project-task-create`. Explain that personal work lives under `projects/` and package updates belong to the CLI.

If the editor cannot find vaibe, check PATH and suggest restarting the editor after installation. If a command fails, report the exact step and error. Keep local edits intact. Do not fetch a replacement executable, clone into the packages directory, fabricate source markers, hand-write generated files or rebuild their index by hand. A nested Git repository in an installed package is unexpected. Never sync it from the editor or delete it as a repair.

## Generated instructions

Rules appear in the shared `AGENTS.md` by default. A harness can set `options.use_rules: true` to generate files in its native rules directory and `options.use_full: true` to embed the rendered rule text. The default rule output contains a short description and a reference to the rendered rule under `.vaibe/var/harnesses/`.

Keep the instance manifest, canonical local resources, and `.gitignore` in version control. The package cache and generated harness files are ignored.
