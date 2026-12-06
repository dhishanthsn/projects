# System Design

## Components

| Component | Role |
|---|---|
| Android + Termux | Execution environment |
| Termux:API commands | Device artifact acquisition |
| Bash scripts | Menu, orchestration, and processing |
| JSON files | Structured artifact output |
| jq | Call-log JSON filtering and aggregation |
| ZIP | Optional archive creation (described in report) |
| OpenSSH / SCP | Optional remote transfer (described in report) |
| ADB | PC-assisted installation/execution workflow (described in report) |

## Data flow

```text
Android device
    |
    v
Termux + Termux:API
    |
    v
main.sh -- interactive selection
    |
    v
Selected Termux API commands
    |
    v
JSON artifact files
    |
    +----> optional ZIP archive ----> optional SCP transfer
    |
    v
call_log.sh + jq
    |
    v
Call-log statistics
```

## Execution boundaries

- Acquisition commands run in the Android Termux environment.
- ADB is described as a PC-side mechanism for installation and invocation.
- SCP transfer depends on SSH service availability and valid network/authentication configuration.
- The code appendix is incomplete relative to the full architecture described in the report; refer to [implementation notes](implementation.md).
