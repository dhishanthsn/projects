# Requirements

## Environment

- Android device capable of running Termux.
- Termux application and Termux:API companion application.
- Required Android permissions for the selected APIs.
- Bash shell.

## Command-line dependencies

- Termux API command-line package.
- `jq` for call-log JSON processing.
- `termux-call-log` command for call-log retrieval.
- `zip` for the optional archive workflow described in the report.
- OpenSSH tools (`sshd`, `scp`) for optional remote transfer.
- ADB on the PC for the described PC-assisted workflow.

## Operational considerations

- API availability and permission behavior vary by Android version and Termux installation.
- Call-log access requires appropriate user permission.
- SSH/SCP requires deliberate configuration and secure authentication.
- The report does not provide a complete, reproducible dependency-installation command sequence or a full compatibility matrix.
- Do not run the scripts against a device unless you are authorized to collect its data.
