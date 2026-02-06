---
name: mermaid
description: Validate and render Mermaid diagrams via mmdc (bundled Puppeteer Chromium). Supports validate and render modes.
---

# Mermaid Skill

This skill uses the `mmdc` CLI directly to validate Mermaid output (true render check) or render final SVG files. No Node.js wrapper scripts are used.

## Mandatory Auto-Validation

**Whenever the agent outputs any Mermaid code (```mermaid blocks or .mmd files), it MUST run `validate` before finalizing the response.**

If validation fails:

1) Surface the `mmdc` stderr
2) Fix the Mermaid
3) Re-run `validate`
4) Only proceed to `render` after validation succeeds

## Dependency Auto-Check & Install

**Before running validate/render, always check if `mmdc` is available.**

If `mmdc` is missing, the agent should attempt to install it automatically:

```bash
npm i -g @mermaid-js/mermaid-cli
```

If automatic install is not possible (network or permissions), clearly report the failure and ask the user to install it manually.

## Sandbox Execution Rule (Critical)

**All `mmdc` executions (validate/render) MUST run outside the Codex sandbox.**

Reason: Puppeteer/Chromium fails to launch inside the sandbox, but works in non-sandbox execution.

When running `mmdc`, explicitly request non-sandbox execution.

## Temporary Workspace Rule

**Default to a temporary directory for all Mermaid validation/render steps.**

Use a temp folder (e.g. via `mktemp -d`) to store `.mmd` inputs and `.svg` outputs, so the user’s project directory is not polluted. Only copy final artifacts back into the project if explicitly requested.

## Capabilities

- **validate**: True render validation using `mmdc`; success means the diagram renders to SVG.
- **render**: Generate deliverable SVGs via `mmdc`.

## Prerequisites

Install mermaid-cli with bundled Puppeteer Chromium:

```bash
npm i -g @mermaid-js/mermaid-cli
```

No system Chrome path is required; Puppeteer manages Chromium automatically.

## Usage

### Step 1: Extract Mermaid to a `.mmd` file

If your Mermaid exists in Markdown, manually copy the ```mermaid block into a temporary `.mmd` file:

```
tmp/input.mmd
```

### Step 2: Validate (render check)

```bash
mmdc -i tmp/input.mmd -o tmp/output.svg
```

If `mmdc` exits 0, the Mermaid is valid.

### Step 3: Render deliverables

```bash
mmdc -i tmp/input.mmd -o tmp/output.svg
```

## Agent Workflow

1) Generate Mermaid
2) **Always run `validate`** (mandatory) by rendering with `mmdc`
3) If failed, use stderr to fix Mermaid and retry
4) If passed, optionally run `render` to output SVG preview

## Exit Codes

- `0`: success
- `10`: `mmdc` missing
- `20`: render failed (stderr from `mmdc`)
