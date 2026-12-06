# Implementation Notes and Source Audit

## Source basis

The two shell files in `source-code/` are transcriptions of the code listings in the submitted report appendix:

- `main.sh`: printed pages 24–27 (PDF pages 41–44).
- `call_log.sh`: printed pages 28–33 (PDF pages 45–50).

The files preserve the behavior and notable inconsistencies visible in those listings. They have not been independently tested or rewritten into a production implementation.

## What the appendix code shows

### Main artifact script

- Checks for an existing `f_dump` path and asks whether to remove it.
- Defines Termux API commands and output-name mappings.
- Displays an ANSI-colored terminal menu.
- Uses keyboard navigation and a toggle key to select command mappings.
- Creates `f_dump`, starts the Termux API service, and redirects selected command output to JSON-named files.

### Call-log script

- Defines a batch retrieval function using `termux-call-log` and `jq`.
- Defines an ANSI terminal menu.
- Includes jq expressions to normalize phone numbers, convert durations to seconds, calculate total duration, and group durations by call type.

## Audit findings and limitations

1. **Output filename mismatch:** `fetch_logs()` writes `clogs.json`, while the statistics expressions read `call_logs.json`. The listing does not reconcile these names.
2. **Retrieval function invocation:** the shown `main()` calls the menu and statistics function, but does not visibly call `fetch_logs()` before querying the JSON file.
3. **Phone-number argument handling:** `main()` calls `print_phone_number_stat num`, but the function does not assign its first positional argument to the `num` variable. The shown code therefore does not reliably pass the entered phone number into the jq filters.
4. **Menu scope:** the menu contains `phone number`, `range`, and `sigletons`, but the shown implementation only defines the phone-number statistics path. The other menu actions are not implemented in the supplied listing.
5. **Missing input validation:** the listing does not show robust validation for phone-number input, command availability, Termux API permissions, or malformed JSON.
6. **Command execution:** the main script uses `eval` to execute command strings from an internal array. This deserves review before reuse; avoid adding untrusted input to command strings.
7. **Directory handling:** the main script creates a fixed `f_dump` directory after the earlier existence check. The report describes timestamp-based folder naming elsewhere, but that behavior is not present in the shown appendix listing.
8. **Error handling:** the report's system description explicitly acknowledges limited validation and error checking for Termux API outputs and dependencies.
9. **Unrepresented modules:** ADB installation/execution, ZIP compression, SSH daemon checks, and SCP transfer are described in the report, but are not fully represented in the two source listings transcribed here.

## Recommended next engineering steps

- Reconcile the call-log JSON filename and explicitly invoke the retrieval function.
- Implement or remove menu options that have no corresponding behavior.
- Replace `eval` with safer command dispatch using explicit argument arrays or a fixed case statement.
- Add dependency, permission, command-exit-status, and JSON-validity checks.
- Use unique timestamped output directories and verify that files are created successfully.
- Implement compression and SCP transfer as separately testable functions if those features are to be included in a future version.
- Add test fixtures with synthetic call-log JSON; never commit real device call logs or personal artifacts.

These are audit recommendations, not changes silently applied to the submitted source.
