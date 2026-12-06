# Projects

A structured portfolio of academic, technical, and cybersecurity projects.

## Project index

| Project | Area | Status |
|---|---|---|
| [01 — Forensic Artifacts Builder & Call Log Analyzer](01-forensic-artifacts-builder/) | Android / Mobile Forensics | Academic project |

## Repository structure

Each project lives in its own numbered directory. Keep implementation files in `source-code/` and reports, design notes, and project documentation in `documentation/`.

```text
projects/
├── 01-forensic-artifacts-builder/
│   ├── source-code/
│   └── documentation/
└── 02-next-project/
    ├── source-code/
    └── documentation/
```

## Adding a new project

1. Create the next numbered directory (for example, `02-project-name/`).
2. Add implementation files under `source-code/`.
3. Add the project overview, setup instructions, design notes, and supporting documents under `documentation/`.
4. Add a short entry to this index.
5. Do not mix unrelated project files or duplicate documentation at the repository root.

## Notes

- Project content should describe the implementation actually present.
- Clearly label planned features, known limitations, and unverified behavior.
- Do not commit personal data, real forensic evidence, credentials, API keys, or private device records.
