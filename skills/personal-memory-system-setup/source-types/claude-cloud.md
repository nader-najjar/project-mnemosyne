# claude-cloud

## Identifier

`claude-cloud`

## Display Name

Claude (cloud)

## Description

Best-effort full-conversation JSONL snapshots of regular Claude chats on claude.ai, the Claude apps, and the desktop app's chat, read through Claude's chat-history tools (`recent_chats`, `read_conversation`). Code-tab and CLI sessions belong to `claude-local`.

## Limitations

Each turn is re-written by the model from `read_conversation` output, so the text is best-effort, not byte-exact. Turns carry no individual timestamps; only the chat's `updated_at` is known. Images, attachments, and thinking are not returned, and tool calls appear only as rendered text. Chats inside Claude Projects are not reachable from outside that project and are excluded. Preserve returned placeholders and truncation markers; never infer or fill missing content.
