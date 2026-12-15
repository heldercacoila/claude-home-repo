# claude-home-repo

A [Claude Code](https://code.claude.com) plugin with one skill, `home-repo`. It turns a folder of related repositories into one AI workspace that Claude can work across.

A **home repo** is a git repository at the root of that folder. It holds no product code. Instead it holds:

- the Claude Code directives every repository shares;
- skills for how work gets done;
- one plan per piece of work;
- what each repository is for and what it talks to.

The code repositories are cloned inside it and ignored by its git: no submodules, and their history is untouched.

```
my-project/                     the home repo
├─ .claude/
│  ├─ CLAUDE.md                 workspace rules, read on every turn
│  ├─ settings.json             shared env, and permissions that block credential files
│  ├─ rules/<alias>.md          private mode: per-repository rules, scoped to its folder
│  └─ skills/                   workflow skills, plus one practices skill per stack and version
├─ projects/<alias>/context.md  purpose, domain and connections of each repository
├─ docs/plans/                  one plan per ticket or task
├─ docs/findings.md             defects noticed outside the current work
├─ repos.txt, setup.ps1/.sh     clone the repositories on a new machine
├─ api/                         a code repository, with its own git
└─ web/                         another one
```

## Install

In Claude Code:

```
/plugin marketplace add heldercacoila/claude-home-repo
/plugin install home-repo@claude-home-repo
```

From a shell, the equivalent is:

```sh
claude plugin marketplace add heldercacoila/claude-home-repo
claude plugin install home-repo@claude-home-repo
```

Update later with `claude plugin update home-repo@claude-home-repo`.

## Use

1. Clone (or move) the project's repositories into one folder.
2. Start Claude Code in that folder and run `/home-repo` (or `/home-repo:home-repo` if the name is taken).
3. Answer the interview. The skill then:
   - surveys the folder and fixes clones nested one level too deep;
   - analyses every repository in parallel, with one subagent each, and asks what the code cannot answer;
   - writes the workspace files, the rules for each repository, and one practices skill per stack and major version (for example Angular 5 and Angular 18 get separate ones);
   - initialises git and, after you confirm, creates the remote.

The same skill adds or drops a repository later, or refreshes stale context and practices.

## Shared or private

The skill asks where the home repo will live, and picks a mode from the answer.

| | Shared | Private |
| --- | --- | --- |
| When | The home repo belongs to the same owner as the code, and the team uses it | The home repo is yours; the code belongs to someone else |
| Repository rules | A `CLAUDE.md` committed in each repository | Path-scoped rules in the home repo (`.claude/rules/<alias>.md` with `paths: ["<folder>/**"]`) |
| Inside the code repositories | Their `CLAUDE.md` | Nothing at all |

Path-scoped rules load only when Claude reads or edits a file under their path. Their content must be written in the rule file itself: an `@import` inside a rule loads at session start, in every session.

## What the generated workspace includes

- **`deliver`**: takes a ticket or a task briefed in chat from framing to reviewed steps. It plans first, asks about open points, builds one step at a time, and gets an independent `/code-review` before the last step's tests.
- **`work-plan`**: the plan file format, and the optional tracker note posted after approval.
- **`write-directive`**: decides where a new rule belongs and keeps directives lean.
- **`commit`** and **`create-pr`**: commit across the workspace's repositories and open draft pull requests.
- **Practices skills** per stack and version. Each is built from the conventions the code already follows plus the official documentation for that version. Every conflict between the two is put to you rather than settled silently.

## Requirements

- Claude Code with plugin support.
- `git`, and the GitHub CLI (`gh`) if the home repo or the pull requests live on GitHub.
- Start Claude Code at the workspace root and accept its trust prompt. Claude Code loads no project directives from a folder it has not been told to trust.

## License

[MIT](LICENSE)
