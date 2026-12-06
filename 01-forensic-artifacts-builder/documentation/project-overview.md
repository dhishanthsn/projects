# Project Overview

## Title

**Forensic Artifacts Builder and Call Log Analyzer Using Termux**

## Academic context

The submitted report identifies this as a B.Sc. Digital and Cyber Forensic Science project, submitted in February 2026 to AJK College of Arts and Science (Autonomous), Coimbatore.

## Objective

The project aims to automate the collection and compilation of selected forensic artifacts from Android smartphones and provide statistical insights into call-log data.

## Technology stack

- **Termux:** Linux-like command-line environment on Android.
- **Bash:** orchestration and interactive terminal interface.
- **Termux:API:** access to selected Android device information.
- **ADB (Android Debug Bridge):** described for PC-assisted script installation and execution.
- **JSON:** structured storage for collected output.
- **jq:** JSON querying and call-log calculations.
- **ZIP:** compression of collected JSON files.
- **OpenSSH / SCP:** optional encrypted transfer to a remote computer.

## Artifact categories described

The report refers to audio information, battery status, camera information, notifications, sensor information, SMS, Wi-Fi connection information, Termux/device information, telephony device information, and call-log data.

## High-level workflow

1. Prepare Termux and install the required packages and APIs.
2. Connect the Android device to a PC when using the described ADB-assisted workflow.
3. Launch the Bash script and use the terminal menu to select artifact categories.
4. Collect selected command output and store it in JSON files in a dump directory.
5. Use the separate call-log module for call-log retrieval and statistical queries.
6. Optionally compress collected JSON files into a ZIP archive.
7. Optionally transfer the archive to a remote machine using SCP over SSH.

## Scope

This repository contains the Bash source listings transcribed from the report appendix and documentation derived from the report. The appendix does not provide complete implementation source for every workflow module described in the synopsis. See [implementation.md](implementation.md) for scope boundaries and discrepancies.
