# Claude Cloud Source Setup

This setup creates an AI cron job to periodically pull regular Claude chats into the memory system's staging area. The AI cron job **must** run as a Claude chat scheduled task that has both the chat-history tools (`recent_chats`, `read_conversation`) and the connected computer's tools (`device_bash`), because the chats are only readable from Claude chat and the memory folder is only on this computer.

1. Record onboarding time as `<onboarding-start>` in UTC.

Follow [Claude Desktop scheduling](../schedulers/claude-desktop.md) to create:

- Job name: `Personal Memory Source Staging - Claude (cloud)`
- Prompt: below, with the placeholders filled in (`<memory-folder>` and `<onboarding-start>`)
- Schedule: every two hours
- Timezone: user timezone
- Model: Suggested: Claude Sonnet 5.5
- Run location: `cloud`

## Job prompt

> You are running unattended. Work on this computer's memory folder through `device_bash` (connected folders are under `$HOME/mnt/`; translate `<memory-folder>` to its mounted path there). If `device_bash` or the chat-history tools (`recent_chats`, `read_conversation`) are unavailable, stop and report it.
>
> Follow `Acquire Lock` in `<memory-folder>/operations/shared/shared-concepts.md`. If it returns `false`, stop.
>
> Record the current UTC time as `AI_CRON_START_TIME`.
>
> Read the `claude-cloud` source entry’s `staged_through` in `<memory-folder>/config.json`. Use it as `EARLIER_COPY_TIME`, or use `<onboarding-start>` if it is `null`.
>
> Use `recent_chats` with `after` set to `EARLIER_COPY_TIME` and `n` set to 20. While a page returns 20 chats, page backwards by setting `before` to the earliest `updated_at` in the previous page (keep `after`). Gather every chat whose `updated_at` >= `EARLIER_COPY_TIME` as the qualifying chats, keyed by the chat UUID from its URL. Remove duplicates.
>
> Remove from the list of qualifying chats any chat that is a scheduled-task or automation run, including runs of this job: a chat whose first human turn is a scheduled-task prompt (for example one that starts with `You are running unattended`).
>
> For each qualifying chat, read the whole conversation with `read_conversation` (`max_turns` 50), following `next_page_token` until no token remains. This job is an explicit request to read every chat in full, so page through all of it. Build a `.jsonl` file:
>   * First line: `{"type":"meta","id":"<uuid>","url":"<url>","title":"<title>","updated_at":"<updated_at>","total_turns":<total_turns>}`
>   * Then one line per turn, in order: `{"type":"turn","n":<n>,"role":"human"|"assistant","text":"<text>"}`, copying each turn's text verbatim, including rendered tool calls, placeholders, and truncation markers
>   * Confirm the number of turn lines equals `total_turns`; if not, re-read the missing range once, then keep what you have and add `{"type":"note","text":"missing turns: <ranges>"}`
>   * Build every line with a JSON serializer (for example Python `json.dumps`), never by hand-escaping
>   * Redact secrets
>   * Follow `Scratch` in `<memory-folder>/operations/shared/shared-concepts.md` for temporary copies
>
> For each built chat file, copy it to `<memory-folder>/source-staging/claude-cloud/`, ensuring the following:
>   * The file name, in the destination folder, is set to `<uuid>.jsonl`
>   * The file modification time, in the destination folder, is set to `AI_CRON_START_TIME`
>   * If a file with the same name already exists at the destination, overwrite that old file with the new qualifying file, ensuring the file modification time is now `AI_CRON_START_TIME`
>
> After the entire batch succeeds, set this source entry’s `staged_through` to `AI_CRON_START_TIME` in `config.json`.
>
> Follow the `Commit Changes` section of `<memory-folder>/operations/shared/shared-concepts.md`.
> Release the lock using the `Release Lock` section of `<memory-folder>/operations/shared/shared-concepts.md`.
