# vAIbe-OS Core

[![Latest release](https://img.shields.io/github/v/release/vaibe-os/core)](https://github.com/vaibe-os/core/releases/latest) ![Build not configured](https://img.shields.io/badge/build-not_configured-lightgrey)

Core supplies the rules and checks that every new vAIbe-OS instance starts with.
It defines the manifest format, protects shared rules and routes messages to installed packages.

## Create an instance

Install the [CLI](https://github.com/vaibe-os/cli#install-the-cli) and Git. Choose a new folder for your instance.

```sh
vaibe instance new --core github.com/vaibe-os/core@v0.1.0 --harness codex my-instance
cd my-instance
git init
vaibe instance guards
```

Open the folder in your editor. Read [Getting started](GETTING_STARTED.md) for a first task.
Add [project management](https://github.com/vaibe-os/project-management) to track work in the instance.

## Working together

Every new instance includes [mentorship](rules/mentorship/RULE.md), [interaction techniques](rules/user-methods/RULE.md), [dialogue examples](rules/dialogue-patterns/RULE.md) and [style guidance](rules/style-adaptation/RULE.md). Try giving the agent a broad subject, then a precise instruction. It should help narrow the first and act on the second.

For the team workflow use matching development revisions of CLI, server and packages. Start with `core-setup` to plan access or prepare local repositories. The tagged release predates these commands.

## Reference

- [Integrity checks](docs/guards.md)
- [Team mailbox](docs/mailbox.md)
- [Design principles](docs/ontology-background.md)

[Contributing](CONTRIBUTING.md) · [Changelog](CHANGELOG.md) · [MIT license](LICENSE)
