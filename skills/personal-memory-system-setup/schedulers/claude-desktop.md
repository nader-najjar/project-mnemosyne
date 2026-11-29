# Claude Desktop Scheduling

Have the owner create separate scheduled tasks in the Claude desktop app, each run in a fresh session.

A job runs in one of two places, chosen by the source setup:

- **Local** (default): created in the app's Code tab Scheduled section. Runs Claude Code on this computer.
- **Cloud**: created as a Claude chat scheduled task (from a chat linked to this computer). Runs in Anthropic's cloud with the chat tools (such as `recent_chats` and `read_conversation`) and reaches this computer's files through `device_bash`, so this computer must be on with the Claude desktop app open.

## Inputs

- `memory_folder`: absolute path to the personal memory folder
- Job name
- Prompt
- Schedule
- Timezone
- Model
- Reasoning effort
- Run location: `local` or `cloud`

## Procedure

1. **Give the task settings.** For each supplied job, give the owner exactly what to enter when creating a new scheduled task in the app's Scheduled section:

   | Setting | Value |
   | --- | --- |
   | Name | Supplied job name |
   | Prompt | Supplied complete prompt, ready to paste |
   | Working folder | `<memory_folder>` |
   | Schedule | Supplied schedule in the supplied timezone |
   | Model | Supplied model |
   | Reasoning effort | Supplied effort, if offered |
   | Permission mode | Auto, so runs proceed unattended |

   For a `cloud` job, also have the owner turn on "Require this computer" and set the task to automatic approval ("Automatically approve"), since the lock and git need file deletion in the memory folder.

2. **Verify registration.** Wait for the owner's confirmation, then list the scheduled tasks (`list_scheduled_tasks` for `local`, `list_triggers` for `cloud`) to confirm each supplied job exists with the expected schedule and `model`. Report any missing job or mismatch.
