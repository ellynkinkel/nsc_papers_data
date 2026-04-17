# Codex Capabilities Reference

This file documents what this Codex session can help with, what tools are available, and how to ask for each kind of help.

## What This Agent Is Best At

Codex is primarily a coding agent. It is well suited for:

- reading and understanding codebases
- implementing features
- fixing bugs
- debugging failing tests or broken behavior
- writing and updating tests
- refactoring code carefully
- reviewing code for bugs, regressions, and missing coverage
- explaining architecture, code flow, and design tradeoffs
- running terminal commands to inspect and verify work

By default, Codex is expected to carry work through end-to-end when feasible: inspect, edit, verify, and summarize.

## Core Working Style

- Prefers to inspect the codebase before making assumptions.
- Uses `rg` for fast code and file search when available.
- Uses `apply_patch` for manual file edits.
- Avoids destructive actions unless explicitly requested.
- Does not revert unrelated user changes.
- Treats mixed worktrees carefully and stages only intended changes.
- Gives short progress updates while working.

## Filesystem And Environment Limits

This session runs with workspace-write access.

- Read access is available in the workspace and configured readable locations.
- Write access is available in the workspace and writable roots.
- Network access is restricted unless a supported tool provides it or a command is approved for escalation.
- Some commands may require approval to run outside the sandbox.

The current workspace is:

- `/Users/ellynkinkel/Documents/New project`

## Built-In Capabilities

### Code And Terminal Work

Codex can:

- inspect files and directories
- search code and text
- run shell commands
- edit files
- run tests and linters
- summarize command output
- trace errors back to likely causes

Example prompts:

- "Find where auth tokens are validated."
- "Fix the failing tests."
- "Refactor this module without changing behavior."
- "Explain how the request pipeline works."
- "Review these changes for bugs."

### Web And Fresh Information

Codex can browse the web when current information matters, including:

- official documentation
- latest product or API information
- current prices, schedules, laws, or news
- source-backed answers with links

It should browse when information may be stale or when precise citations are needed.

Example prompts:

- "Look up the latest docs for this API."
- "Compare current pricing for these tools."
- "Verify whether this library still supports that option."

### Structured Lookup Tools

This session includes tools for:

- weather
- finance quotes
- sports schedules and standings
- time by UTC offset

Example prompts:

- "What is the weather in Boston this week?"
- "Check the latest AMD price."
- "Show the Knicks schedule for this week."

### Local Images

Codex can inspect a local image file when given an absolute path, and can discuss what is visible in the image.

Example prompts:

- "Look at this screenshot and tell me why the layout feels off."
- "Inspect this chart image and summarize it."

## Git And GitHub Capabilities

This session has strong Git and GitHub support.

### Local Git Work

Codex can:

- inspect status and diffs
- create and switch branches
- stage selected files
- commit changes
- push branches
- help prepare pull requests

Safety behavior:

- avoids destructive git commands unless explicitly requested
- does not silently stage unrelated changes
- uses non-interactive git commands

Example prompts:

- "Create a branch for this fix."
- "Stage only the test and source changes."
- "Commit these changes with a concise message."
- "Prepare this branch for a PR."

### GitHub Plugin Work

The enabled GitHub plugin supports:

- repository lookup
- issue lookup and summaries
- pull request summaries
- PR patch and diff inspection
- PR comment reads
- labels and reactions
- PR creation
- commit comparison
- fetching specific repo files from GitHub

Example prompts:

- "Summarize PR 482."
- "Show me what changed between these commits."
- "List recent issues in this repo."
- "Create a draft PR after I push this branch."

## Installed Skills In This Session

Skills are reusable workflows with their own instructions and sometimes scripts or reference docs.

### System Skills

#### `openai-docs`

Use this for current, official OpenAI documentation lookup.

Best for:

- OpenAI API usage questions
- current model selection guidance
- official citations
- GPT upgrade guidance

Example prompts:

- "Use the OpenAI docs skill to find the latest Responses API guidance."
- "What is the current recommended model for tool use?"

Source:

- `/Users/ellynkinkel/.codex/skills/.system/openai-docs/SKILL.md`

#### `imagegen`

Use this when you want raster image generation or editing.

Best for:

- concept art
- product mockups
- UI mockups as images
- image edits and compositing
- generating variants of an asset

Example prompts:

- "Generate a landing page hero image for a coffee brand."
- "Edit this image to remove the background."

Source:

- `/Users/ellynkinkel/.codex/skills/.system/imagegen/SKILL.md`

#### `plugin-creator`

Use this to scaffold a Codex plugin.

Best for:

- creating plugin folders
- generating a plugin manifest
- adding optional plugin structure
- creating marketplace entries

Example prompts:

- "Create a new Codex plugin scaffold called release-helper."

Source:

- `/Users/ellynkinkel/.codex/skills/.system/plugin-creator/SKILL.md`

#### `skill-creator`

Use this to create or improve a Codex skill.

Best for:

- writing a new `SKILL.md`
- structuring references, scripts, and assets
- keeping skill docs concise and usable

Example prompts:

- "Help me create a skill for internal deployment runbooks."

Source:

- `/Users/ellynkinkel/.codex/skills/.system/skill-creator/SKILL.md`

#### `skill-installer`

Use this to list and install skills from curated sources or GitHub.

Best for:

- listing available installable skills
- installing a curated skill
- installing a skill from another repository

Example prompts:

- "List installable curated skills."
- "Install this skill from GitHub."

Source:

- `/Users/ellynkinkel/.codex/skills/.system/skill-installer/SKILL.md`

### GitHub Plugin Skills

#### `github`

General GitHub triage skill.

Best for:

- repository orientation
- recent PR or issue summaries
- PR metadata and patch inspection
- deciding whether a request should turn into review follow-up, CI debugging, or publish flow

Example prompts:

- "Help with this PR."
- "Summarize the open pull requests in this repo."

Source:

- `/Users/ellynkinkel/.codex/plugins/cache/openai-curated/github/f78e3ad49297672a905eb7afb6aa0cef34edc79e/skills/github/SKILL.md`

#### `gh-address-comments`

Focused workflow for actionable PR review feedback.

Best for:

- unresolved review threads
- requested changes
- implementing code changes that map to review comments

Example prompts:

- "Find the unresolved review comments on this PR and fix the actionable ones."

Source:

- `/Users/ellynkinkel/.codex/plugins/cache/openai-curated/github/f78e3ad49297672a905eb7afb6aa0cef34edc79e/skills/gh-address-comments/SKILL.md`

#### `gh-fix-ci`

Focused workflow for GitHub Actions failures.

Best for:

- failing PR checks
- log inspection
- root cause analysis
- implementing targeted CI fixes after approval

Example prompts:

- "Inspect the failing GitHub Actions checks on this PR."
- "Debug why CI is red."

Source:

- `/Users/ellynkinkel/.codex/plugins/cache/openai-curated/github/f78e3ad49297672a905eb7afb6aa0cef34edc79e/skills/gh-fix-ci/SKILL.md`

#### `yeet`

Focused workflow for publishing local changes to GitHub.

Best for:

- branch creation
- staging and committing
- pushing to origin
- opening a draft PR

Example prompts:

- "Publish these changes and open a draft PR."

Source:

- `/Users/ellynkinkel/.codex/plugins/cache/openai-curated/github/f78e3ad49297672a905eb7afb6aa0cef34edc79e/skills/yeet/SKILL.md`

## Sub-Agents

This session can spawn sub-agents for well-scoped tasks, but only when the user explicitly asks for delegation or parallel agent work.

Good use cases:

- split implementation across unrelated files
- parallel codebase investigation
- background verification while main work continues

Not used by default just because a task is large.

Example prompts:

- "Use a sub-agent to investigate the test failures while you update the main feature."
- "Delegate the docs pass to another agent."

## Code Review Features

When asked for a review, Codex defaults to a code review mindset:

- prioritize bugs
- call out regressions
- note behavioral risk
- mention missing tests

If supported by the client, Codex can emit inline review findings using `::code-comment`.

Example prompts:

- "Review this PR for bugs."
- "Do a code review of these changes."

## Automation Features

This desktop environment supports recurring task suggestions and updates through automation directives, but these should only be used when you explicitly ask for automation or repeated tasks.

Good use cases:

- daily summaries
- recurring repository checks
- scheduled report generation

Example prompts:

- "Set up an automation to summarize Sentry errors every weekday morning."

## How To Ask Effectively

These prompt styles work especially well:

- "Inspect X and implement the fix."
- "Review Y for bugs and missing tests."
- "Explain Z with file references."
- "Look up the latest official docs for A."
- "Create B and verify it works."
- "Only touch these files: ..."
- "Do not commit or push."

Useful constraints to include:

- target files
- expected behavior
- whether to run tests
- whether browsing is allowed or required
- whether commits, pushes, or PRs are wanted

## Quick Cheat Sheet

Ask Codex to:

- read and explain code
- implement a feature
- fix a bug
- write tests
- debug CI
- review a PR
- summarize GitHub issues or PRs
- create a branch or PR
- look up current docs
- generate or edit an image
- scaffold a Codex skill or plugin

## Things To Keep In Mind

- Capabilities are session-specific.
- Available tools can differ in another Codex environment.
- Some actions depend on network access, local auth, or user approval.
- For current facts, documentation, prices, or policies, Codex should verify rather than rely on memory.
