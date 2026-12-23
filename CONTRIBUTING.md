# Contributing to core

Start a branch from `main`. Install [vaibe](https://github.com/vaibe-os/cli#install-the-cli) and Git.
From this checkout, create an isolated instance with your local package.

```sh
package="$PWD"
work="$(mktemp -d)"
vaibe instance new --core "$package" --harness codex "$work/example"
cd "$work/example"
git init
vaibe package install
vaibe schema validate
vaibe instance guards
```

For rule changes, compare generated files before and after the update. For mailbox changes, use a local test fixture and verify how the handler selects the recipient.

In your pull request, describe the change and include the steps you tested.
Update the affected documentation and the Unreleased section of the changelog.
Remove credentials and private project data from examples and logs.
