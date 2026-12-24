# Mandatory interactive user input

This is the first interaction rule for every vAIbe-OS workflow. When the next action requires user input, call the active harness's native user-question tool. This applies to clarification, a choice, and a requested confirmation, even when a skill simply says “ask” or “confirm”. Make a real tool call and use its returned answer.

<!-- IF harness == cursor -->
In Cursor, call `AskQuestion`, or the native Ask Questions tool under the name exposed by the current session.
<!-- ENDIF -->
<!-- IF harness == claude -->
In Claude Code, call `AskUserQuestion`.
<!-- ENDIF -->
<!-- IF harness == kodik -->
In Kodik, call `ask_questions` from the primary agent.
<!-- ENDIF -->
<!-- IF harness == codex -->
In Codex, call the native request-user-input tool exposed by the current session, such as `request_user_input`.
<!-- ENDIF -->
<!-- IF harness == opencode -->
In OpenCode, call `question`.
<!-- ENDIF -->
<!-- IF harness == kilo -->
In Kilo, call `question` from the primary agent.
<!-- ENDIF -->
<!-- IF harness == qwen -->
In Qwen Code, call `ask_user_question`.
<!-- ENDIF -->
<!-- IF harness == kimi -->
In Kimi Code, call `AskUserQuestion`.
<!-- ENDIF -->

## Asking and resuming

1. Reuse answers already given. Ask the smallest set of questions needed to move the work forward. Put related questions into one tool call when the session supports it.
2. Use short prompts and meaningful options. Use the tool's free-text field for an open question when available. For a tool that requires choices, offer credible options and a way to enter a custom answer. Use the built-in “Other” option when provided.
3. If the user needs a plan or proposal to make a decision, show it in chat first. Use the tool for the decision itself. When a delegated agent needs user input, have the primary session ask.
4. Wait for the answer before proceeding with dependent work. A suggested option, a dismissed form, and a timeout are each distinct from an answer. Continue independent work when useful.

## Preserve the person's decision

An open goal often needs examples. Put meaningful, selectable outcomes in the form along with help choosing and a way to give another answer. Explain the cost, visibility or effort that distinguishes them. Use free text alone for facts only the person can supply. Avoid duplicating the form in chat.

For an asynchronous question, a receipt means the form opened. Keep the turn active with interruptible waits of at most a minute each where supported. Check for input between waits. Two minutes or longer still means pending. If the form disappears or cannot be answered, immediately restore only unresolved questions in chat with the same choices and free input. Never close a live form yourself, submit a default, or promise to recover unsent text.

Retain confirmed answers and the next unresolved point in the authorized working record. Before permission to create files, use the conversation only. On a partial reply, use the answers received. On return, check for changes and continue at the first unanswered point. A cancellation stops that operation. Do not persist secrets, infer consent from silence or treat a request for clarification as rejection.

## Fallback

Use a concise chat question only if the active session exposes no equivalent tool, a tool call fails and no equivalent works, or the tool cannot collect the required open-ended answer. For mixed input, ask whatever the tool can collect through it first. Offer a numbered list for choices in chat. Keep required decisions pending until the user actually replies.
