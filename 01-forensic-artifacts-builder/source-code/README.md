# Source Code

## Files

| File | Purpose |
|---|---|
| [main.sh](main.sh) | Main interactive artifact collection menu and Termux API command execution |
| [call_log.sh](call_log.sh) | Separate call-log collection/statistics script using `jq` |

## Requirements described in the report

- Android device with Termux
- Termux:API application and Termux API package
- Bash
- `jq` for JSON processing
- `termux-call-log` for call-log access
- ADB for the described PC-assisted installation/execution workflow
- OpenSSH / `sshd`, `scp`, and `zip` for the described optional transfer/compression workflow

Install the required Termux packages and grant Android permissions before running. Exact package commands and Android-version compatibility steps are not fully specified in the appendix.

## Run

From Termux, after reviewing the script and ensuring the required APIs and permissions are available:

```bash
chmod +x main.sh call_log.sh
./main.sh
```

Run the call-log script separately only after reviewing its input/output assumptions:

```bash
./call_log.sh
```

## Source fidelity

These files reproduce the code listings shown in the report appendix (printed pages 24–33). They are a transcription of the submitted listing, not a claim that every documented module is fully implemented in these two files. See [implementation notes](../documentation/implementation.md) before execution.
