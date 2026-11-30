# vAIbe-OS structure

vAIbe-OS is a file-based workspace for AI agents. A workspace is an **instance**. Its root `vaibe.yaml` declares the instance name and the packages it depends on.

- `.vaibe/instance/` holds resources specific to this instance, such as rules, skills, agents, MCP definitions, and commands.
- `.vaibe/packages/<name>/` holds installed copies of shared packages. Each package declares its resource directories in its own `vaibe.yaml`. The `core` package provides shared rules and other resources for working in vAIbe-OS.

When updating an instance-specific resource, edit its canonical files under `.vaibe/instance/`. When updating a shared resource, edit it in the source package. Run `vaibe package install` from the instance to restore missing dependencies declared in `vaibe.yaml`.
