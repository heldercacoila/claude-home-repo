# AI architecture

This folder is a **home repo**: one git repository at the root of the workspace. It carries everything Claude needs to work across the project's code repositories. The code repositories themselves are cloned inside it and ignored by it.

## What lives where

```
<root>/                         the home repo
├─ .claude/
│  ├─ CLAUDE.md                 workspace rules, read on every turn
│  ├─ settings.json             shared environment, permissions and hooks
│  ├─ rules/<alias>.md          private mode only: a repository's rules, scoped to its folder
│  └─ skills/<name>/SKILL.md    procedures and stack practices, read when a task calls for them
├─ .mcp.json                    shared MCP servers, without credentials
├─ repos.txt                    the repositories and their aliases
├─ setup.ps1 / setup.sh         clone the repositories that are missing
├─ projects/<alias>/
│  └─ context.md                what the repository is for and what it talks to
├─ docs/
│  ├─ ai-architecture.md        this page
│  ├─ plans/                    one plan per piece of work
│  └─ findings.md               problems noticed outside the current work
└─ <repo>/                      a code repository with its own git
   └─ CLAUDE.md                 shared mode: the repository's rules
                                private mode: only the owners' own file, if they have one
```

## Shared and private mode

- **Shared:** the team owns this workspace together with the code. Each repository's rules are committed in that repository.
- **Private:** this workspace belongs to one person working on someone else's code. Each repository's rules are a path-scoped rule in `.claude/rules/<alias>.md`, whose `paths: ["<folder>/**"]` makes Claude load it only when it reads or edits a file in that repository. Nothing is written inside the repositories; an owners' `CLAUDE.md` keeps loading alongside the rule.

The workspace's `CLAUDE.md` states the mode. A path-scoped rule holds its content directly: an `@import` inside it is resolved when the session starts, so the imported file would load in every session.

## Loading cost decides placement

Each file is loaded at a different moment, so a rule goes where it is needed most of the time the file is read.

| File | Read | Put here |
| --- | --- | --- |
| `.claude/CLAUDE.md` | always | the repository map, how work flows, rules that hold in every repository |
| the repository's rules (`<repo>/CLAUDE.md`, or `.claude/rules/<alias>.md` in private mode) | when Claude reads or edits a file in that repository | its commands, stack limits and conventions |
| `projects/<alias>/context.md` | before planning or changing that repository | its purpose, domain and connections |
| a practices skill | when code of that stack and version is written or reviewed | how to write that code |
| any other skill | when its description matches the task | a procedure for one kind of task |

## Ignored clones instead of submodules

The root does not pin the code repositories to commits. Each one is an ordinary clone in its own folder, named in `.gitignore`. Git commands run at the root only see the home repo. Commands for code run inside the repository concerned. Repositories can be added or removed without touching their history.
