---
name: {{STACK}}-{{MAJOR}}-practices
description: Coding practices for {{STACK_LABEL}} {{VERSION}} in {{REPO_LIST}}. Use when writing, changing or reviewing {{FILE_KINDS}} in {{REPO_LIST}}.
---

# {{STACK_LABEL}} {{VERSION}} practices

Applies to {{REPO_LIST}}. These repositories are on {{STACK_LABEL}} {{VERSION}}: never use an API, syntax or package version that needs a later release.

## Limits of this version

{{VERSION_LIMITS}}

## Practices

{{PRACTICES}}

## Conflicts settled

{{SETTLED_CONFLICTS}}

<!--
How this file is made (for the agent writing it; delete this block from the result):

- Start from the conventions the analysis reports found in these repositories: the codebase's consistent habits are the first source of rules.
- Then read the official documentation for this exact version (the framework's own docs and migration guides, not blog posts) and add practices that are valid for this version and fill gaps the codebase leaves.
- List under "Limits of this version" what this version lacks that newer guidance assumes, such as language features, APIs or syntax.
- Keep only rules that change what Claude would otherwise do: drop anything Claude does unprompted, as the write-directive skill describes.
- Each practice is one imperative bullet with a check someone can apply to a diff. Group them under short headings (structure, state, data access, errors, testing…).
- When the current code contradicts documented practice, do not pick: return the conflict with an example file, for the orchestrator to ask. Answers go under "Conflicts settled".
- Aim for 40–120 lines. Return the finished file and, separately, the list of conflicts.
-->
