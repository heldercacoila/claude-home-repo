# Filling the templates

What replaces each placeholder, based on the survey and the interview. When an answer makes a section pointless, delete its heading too. A finished file contains no `{{`.

## `.claude/CLAUDE.md`

- `{{PROJECT_NAME}}`: the product name, as the operator writes it.
- `{{REPO_MAP_ROWS}}`: one row per repository in scope. Purpose is at most 8 words. For example:
  `| \`acme-api/\` | \`backend\` | acme/api | .NET 8 | Public REST API | \`develop\` |`
- `{{MODE}}`: `shared` or `private`.
- `{{MODE_RULES}}`:
  - Shared: `Each repository's rules are in its own \`CLAUDE.md\`, committed there. Plans may be referenced from commits and pull requests.`
  - Private: `This workspace is not visible to the project's owners. Each repository's rules are path-scoped rules in \`.claude/rules/<alias>.md\`, and nothing of this workspace is written inside the repositories. Never edit a directive file a repository tracks, and never mention plans, findings, skills or this workspace in anything that reaches the project's repositories or tracker. Write rule content directly in the rule file: an \`@import\` in a rule loads in every session.`
- `{{IGNORED_REPOS_LINE}}`:
  - When some cloned repositories are out of scope: `` `legacy-a/` and `legacy-b/` are cloned here but out of scope: leave them alone unless the operator asks. ``
  - Otherwise, delete the line.
- `{{GIT_AUTHORITY}}`:
  - Recommended: `Leave changes uncommitted for the operator to review. Commit and push only when the operator runs \`/commit\` or \`/create-pr\`.`
  - Otherwise, state exactly when Claude may commit or push.
- `{{CODE_HOST_RULES}}`:
  - Recommended: `Use \`gh\` for GitHub and only read with it, except for the draft pull request \`/create-pr\` opens and the description \`/commit\` refreshes. Hand anything else (comments, reviews, merges, reruns) to the operator. With \`gh api\`, add \`--method GET\` whenever passing \`-f\`, \`-F\` or \`--input\`.`
  - Adapt it for other hosts.
- `{{TRACKER_RULES}}`:
  - With a tracker: `Tickets live in <tracker> at <site URL>. A bare number belongs to project <KEY>. Only read from it, except the note the [work-plan](skills/work-plan/SKILL.md) skill posts after a plan is approved.`
  - Without one, delete the bullet.
- `{{REPORTING_RULES}}`, by the operator's choice:
  - **Questions and blockers only:**
    ```
    The operator reads the diff, so do not narrate changes.

    - In chat, write only questions, blockers, failures you could not fix and work you left undone, each raised through `AskUserQuestion` with ways to resolve it.
    - The one exception is security: name in one line each file whose change touches authentication, authorisation, tenant data separation, secrets, hooks or dependency versions.
    ```
  - **Concise summary:**
    ```
    - After changing code, give a concise summary: what changed and why, in which repositories, and what is still open. Do not repeat what the diff shows line by line.
    - Give each security-relevant change (authentication, authorisation, tenant data separation, secrets, hooks, dependency versions) its own line naming the file.
    ```
- `{{CODE_CONVENTIONS_SECTION}}`: a `## Code conventions` heading followed by the rules the operator gave in the interview, written through the `write-directive` filter. Delete it when there are none.

## Skills

- `{{TRACKER}}`, `{{TRACKER_SITE_URL}}`: from the interview.
  - Without a tracker: remove the ticket paths from `deliver`, `work-plan` and `create-pr`, and the tracker note from `work-plan`.
- `{{BASE_BRANCH_LIST}}`: one indented bullet per repository in scope, such as `` - `api/`: `develop` ``.
- `{{TEST_TABLE}}`: a table with the columns `Kind`, `Repository` and `Run one file with`. Fill it with one row per kind of test the survey found. Take commands only from the repositories' files, and write `none yet` where a repository has no tests.
- `{{COMMIT_STYLE}}`: the pattern the survey found in the history, such as `Follow conventional commits: \`fix(scope): summary\`.`.

## Other files

- `README.md`:
  - `{{CLONE_COMMANDS}}`: one `git clone <remote> <folder>` per repository in scope, indented 3 spaces.
  - `{{MCP_NOTES}}`: indented sub-bullets for servers that need a sign-in or a setting. Delete the placeholder when none do.
  - `{{TRACKER_README_HINT}}`: ``, or give a <tracker> key`` with a tracker. Delete it otherwise.
- `repos.txt`, `{{REPO_LINES}}`: one `folder | alias | remote | base branch` line per repository in scope.
- `.claude/rules/<alias>.md` (private mode), from `path-rule.md`: `{{FOLDER}}` and `{{ALIAS}}` as in the repository map; `{{REPOSITORY_RULES}}` the filtered rules from the analysis report's proposed `CLAUDE.md`.
- `.gitignore`, `{{REPO_FOLDERS}}`: every cloned repository folder, in scope or not, anchored to the root with a leading and trailing `/` (`/billing-api/`). Without the leading `/`, a repository named like an alias also hides `projects/<alias>/`.
- `docs/findings.md`, `{{REPO_SECTIONS}}`: per repository in scope, a `## <folder>` heading and an empty table with the columns `#`, `Defect` and `Location`.
- `projects/<alias>/context.md`, `{{ALIAS}}`, `{{FOLDER}}` and each section: replace each section from the analysis report and the operator's answers. Ask about anything neither covers.
- Practices skills: the agent writing each one fills `{{STACK}}`, `{{MAJOR}}`, `{{STACK_LABEL}}`, `{{VERSION}}`, `{{REPO_LIST}}`, `{{FILE_KINDS}}` and the body sections, following the comment block in the template.
- `.claude/settings.json`: keep only the `env` keys that apply. `{{DENY_RULES}}` holds one `"Read(./<folder>/<glob>)"` and one `"Edit(./<folder>/<glob>)"` per sensitive path the analysis reports listed, comma-separated and indented 6 spaces. Remove the `permissions` block when there are none.
- `.mcp.json`, `{{MCP_SERVER_ENTRIES}}`: the chosen entries below, comma-separated and indented 4 spaces.
  - Pin `npx` servers to the version `npm view <package> version` reports.
  - Name each server after the project, such as `atlassian-acme`, not just `atlassian`. Claude Code keeps one OAuth sign-in per server definition, so a project-specific name lets this workspace sign in to its own account while other projects keep theirs. Use the same name in `README.md`.

| Purpose | Entry |
| --- | --- |
| Jira / Confluence | `"atlassian-<project>": { "type": "http", "url": "https://mcp.atlassian.com/v2/mcp" }` |
| Linear | `"linear-<project>": { "type": "http", "url": "https://mcp.linear.app/mcp" }` |
| Figma | `"figma-<project>": { "type": "http", "url": "https://mcp.figma.com/mcp" }` |
| Browser checks | `"playwright": { "type": "stdio", "command": "npx", "args": ["-y", "@playwright/mcp@<version>", "--isolated"] }` |
| Azure DevOps pipelines | `"azure-devops": { "type": "stdio", "command": "npx", "args": ["-y", "@azure-devops/mcp@<version>", "<organisation>", "-d", "core", "pipelines"] }` |
