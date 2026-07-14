---
name: project-knowledge-maintainer
description: Maintain a verified, persistent, migration-friendly knowledge base inside a project repository. Use when documenting a project, onboarding to a repository, or recording the reasoning and impact of meaningful changes.
---

# Project Knowledge Maintainer

Maintain `.project_knowledge/` at the repository root so that future Codex sessions, devices, and contributors can recover an accurate view of the project.

## Principles

- Treat source code as the source of truth. Never infer behavior only from a filename.
- Label statements as **Verified from code**, **Verified from configuration**, **Verified from test**, **Documented requirement**, **Inferred**, or **Unresolved** when useful.
- Do not copy secrets, credentials, personal data, or private datasets into the knowledge base.
- Preserve history: append records; do not overwrite a prior decision. Mark superseded decisions and link to their replacement.
- Update documentation incrementally. A small change does not justify rewriting the complete knowledge base.

## Required knowledge-base layout

Create and maintain the following as applicable:

```text
.project_knowledge/
  README.md                 # purpose and reading order
  PROJECT_OVERVIEW.md       # objective, workflows, stack, status, limitations
  DIRECTORY_MAP.md          # meaningful directories and their inputs/outputs
  MODULE_REFERENCE.md       # important modules, APIs, dependencies, risks
  ENTRY_POINTS.md           # commands, scripts, arguments, expected outputs
  DATA_FLOW.md              # raw input through processing and exports
  CONFIGURATION.md          # config files, CLI/env overrides, result-sensitive parameters
  DEPENDENCIES.md           # runtime, development, hardware, data dependencies
  CHANGELOG.md              # concise chronological index
  OPEN_ISSUES.md            # uncertainties and future work
  GLOSSARY.md               # project terms, units, labels, and legacy names
  conversations/            # CONV-YYYYMMDD-HHMM-short-topic.md
  changes/                  # CHG-YYYYMMDD-NNN.md
  snapshots/                # SNAPSHOT-YYYYMMDD-project-state.md
```

For a large project, split `MODULE_REFERENCE.md` into a `modules/` directory by package.

## Repository scan procedure

When initially documenting or refreshing a project:

1. Identify the repository root and read `AGENTS.md`, `README.md`, contribution guides, and configuration.
2. Inspect the directory tree, ignoring caches, virtual environments, and generated files unless they affect execution.
3. Identify entry points, configuration loading, internal packages, data loaders, pipelines, output locations, and tests.
4. Read important modules and search for their callers; trace imports, inputs, outputs, side effects, assumptions, and error handling.
5. Compare implementation with existing documentation. Preserve historical records and explicitly mark uncertainty.
6. Update the current-state documents and report files/directories/modules inspected, flows and entry points found, records created, checks performed, ambiguities, and next actions.

## What each document must cover

- **DIRECTORY_MAP:** purpose, important files, source/data/config/output role, upstream inputs, downstream consumers, generation status, and modification safety.
- **MODULE_REFERENCE:** role, public functions/classes, inputs/outputs, side effects, internal/external dependencies, callers, algorithms, assumptions, test status, and modification risk (Low/Medium/High/Critical).
- **ENTRY_POINTS:** working directory, command/script, arguments, environment, pipeline stages, outputs, and common failure modes.
- **DATA_FLOW:** input sources and formats, validation, preprocessing, QC, metrics, aggregation, statistics, visualization, and exports. Use a text or Mermaid diagram where it improves clarity; identify responsible scripts/functions for each transition.
- **CONFIGURATION:** locations, defaults, units/ranges, precedence, and parameters that affect scientific/product results or comparability.
- **OPEN_ISSUES:** issue ID, evidence, affected modules, importance, next action, status (`open`, `investigating`, `blocked`, `deferred`, or `resolved`), and review date.

## After a meaningful code or configuration change

1. Inspect the final diff and run relevant checks.
2. Update affected module, directory, data-flow, entry-point, and configuration documentation where relevant.
3. Create `changes/CHG-YYYYMMDD-NNN.md` with summary, motivation, old/new behavior, files, implementation, interface/config/data impact, compatibility, tests/results, risks, rollback, related conversation, and follow-up work.
4. Append a `CHANGELOG.md` entry with date, change ID, summary, files, behavioral impact, and links.
5. Create a concise decision-focused conversation record when the work changes architecture, logic, definitions, interfaces, configuration, data structures, inclusion rules, outputs, priorities, or compatibility.
6. Update `OPEN_ISSUES.md`; create a snapshot only for a meaningful milestone.

For changes affecting scientific results, also document affected metrics/trials/participants, comparability with old outputs, and whether historical results need regeneration.

## Record templates

Conversation record (`conversations/CONV-YYYYMMDD-HHMM-topic.md`): metadata, user request, important context, decisions, rejected alternatives, requirements, implementation summary, unresolved questions, verification, and migration notes.

Change record (`changes/CHG-YYYYMMDD-NNN.md`): summary, motivation, original/new behavior, affected files, implementation, interface/configuration changes, data/result impact, backward compatibility, tests/results, risks, rollback, related conversations, and follow-up work.

Snapshot: current objective, branch/version, architecture, stable workflows, recent work, active problems, known broken components, recommended next task, recent change/conversation IDs, and continuation commands.

## Final safeguards

Do not claim a test passed unless it was run. Do not claim documentation is synchronized without comparing it to the implementation. Do not create raw conversation dumps; preserve only decisions and requirements. For trivial edits, update only the affected documentation, one change record, the changelog index, and any relevant conversation record.
