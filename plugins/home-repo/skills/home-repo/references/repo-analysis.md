# Repository analysis brief

You are analysing one repository of a multi-repository workspace so that an orchestrator can write its AI directives. **Only read.** Do not create, edit or delete files, do not commit, and do not install packages. Never open `.env` files, keys or certificates. In configuration files, look only at key names, never at values.

Work in the repository path you were given. If you were told to run the baseline, run only the build command and the test command you find, once each, and stop any process you started.

Return a single report in exactly this structure. Write `unknown` rather than guessing; put what only a person can answer under Open questions.

## 1. Identity
- Alias, folder, remote, default branch, last commit date.
- Kind: code repository, or not (documentation, API request collections, infrastructure, …). For a repository that is not code, skip sections 4 and 6 and describe its contents and when a developer would consult it.

## 2. Stack
- Languages and their versions, including the maximum language version the target framework allows (for example C# 7.3 on .NET Framework 4.6.1).
- Frameworks and major libraries with versions, from the manifests and lock files.
- Runtime and tooling: Node version, SDKs, package manager, build tool.

## 3. Commands
For each of: restore/install, build, run locally, test (whole suite and a single file), lint, type-check. Give the exact command and where it is defined (file and script name). `none found` when absent.

## 4. Structure and conventions
- Layout: the folders that matter and what each holds, where entry points are, non-obvious locations.
- Conventions the code consistently follows: naming, layering, state management, error handling, data access, dependency injection, styling. Cite one file as evidence per convention.
- Inconsistencies: places where two conventions compete, with an example of each.

## 5. Integrations
- What this repository calls: other repositories in the workspace (by API route or package), external APIs, databases, queues, storage, schedulers. Name the configuration key that points to each.
- What calls this repository, as far as the code shows.
- Environments and how each is deployed (CI files, triggers).

## 6. Tests and baseline
- Test projects or folders, framework, and roughly how much of the code they cover.
- If asked to run the baseline: whether the build succeeded, how many tests passed and failed, and the names of failing tests. Otherwise `not run`.

## 7. Existing AI directives
Quote the headings of any `CLAUDE.md`, `AGENTS.md`, `.github/copilot-instructions.md` or similar, and summarise each section in one line.

## 8. Sensitive files
Paths (globs) of files that hold or are meant to hold credentials or connection strings, so they can be blocked from reading.

## 9. Proposed CLAUDE.md
A draft of at most 60 lines containing only what holds for most edits in this repository and that Claude would not do or discover unprompted: commands, stack limits, non-obvious locations, conventions from section 4. No generic advice.

## 10. Open questions
Questions only a person can answer — purpose, users, owners, legacy or retiring parts, rules behind odd code — each with 2–4 candidate answers where you can propose them.
