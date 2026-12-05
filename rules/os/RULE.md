# vAIbe-OS structure

vAIbe-OS is a file-based workspace for AI agents. Each workspace is an **instance**. Its root `vaibe.yaml` declares its name, package dependencies, and enabled harnesses such as Cursor and Kilo.

Read `ontology` for the system's purpose, `manifesto` for agent behavior, and `guards` for the invariants that protect the workspace.

Before asking the user for input, follow the mandatory `interactive-patterns` rule and use the current harness's native question tool.

- `.vaibe/instance/` holds resources specific to this instance, such as rules, skills, agents, MCP definitions, and commands.
- `.vaibe/packages/<name>/` holds installed copies of shared packages. Each package declares its resource directories in its own `vaibe.yaml`. The `core` package provides shared rules and other resources for working in vAIbe-OS.

Edit instance-specific resources under `.vaibe/instance/` and shared resources in their source package. A local resource overrides a packaged resource with the same kind and name.

Use the `core-evolve` skill to apply an instance improvement in place or prepare a pull request for the package that owns a shared improvement.

Run `vaibe package install` to install missing packages and refresh dependencies that track a Git branch. Then run `vaibe harness install` to regenerate the native files for enabled harnesses.

Rules appear in the shared `AGENTS.md` by default. A harness can set `options.use_rules: true` to generate files in its native rules directory and `options.use_full: true` to embed the rendered rule text. The default rule output contains a short description and a reference to the rendered rule under `.vaibe/var/harnesses/`.

Keep the instance manifest, canonical local resources, and `.gitignore` in version control. The package cache and generated harness files are ignored.
