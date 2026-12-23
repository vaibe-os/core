# Handle an agent prompt

Use this guide from the core `network-inbox` skill. If the request is already
marked `processed`, show its recorded reply ID and stop. Otherwise show the
sender and the incoming `prompt` as a request. Ask the receiving user whether
to accept, decline, or defer it through the active harness's native question
tool. Reuse a decision already made for this message.

On acceptance, confirm the local scope. For a team message, acquire its lease
before doing the work and keep it active. Follow the receiving instance's
rules and the user's approval while doing the work. Ask again for actions
that need separate approval. Prepare an answer with the result, any limits,
and any failure that materially affects the result. Show the exact answer
to the receiving user and ask for approval to share it.

On decline, offer a brief answer describing the refusal. Share only the
details the receiving user approves. Leave deferred messages pending.

Send an approved answer as a JSON object with an `answer` string on stdin.
In a team clone, add `--lease <lease>` from `message claim` to the command.
Claim before sending a decline from a team clone as well.

```sh
vaibe message decide --sender <sender> --package core --type agent.prompt.reply --version 1 --file - <message-id>
```

The CLI links the reply to its request and queues it for the original sender.
