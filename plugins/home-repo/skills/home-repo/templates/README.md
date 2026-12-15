# {{PROJECT_NAME}} workspace

The home repo for {{PROJECT_NAME}}. It holds the AI directives, skills, plans and context for the project's repositories, which are cloned inside it. [docs/ai-architecture.md](docs/ai-architecture.md) explains how it is organised.

## Getting started

1. Clone this repository and run the setup from its root. It clones every repository listed in [repos.txt](repos.txt) that is not there yet.

   ```sh
   ./setup.ps1   # Windows PowerShell
   sh setup.sh   # macOS, Linux, Git Bash
   ```

2. Install the GitHub CLI and sign in with `gh auth login`.
3. Start Claude Code from this root. The workspace's directives and skills load only from here.
4. Run `/mcp` and approve the servers in [.mcp.json](.mcp.json). Any that need an account ask you to sign in through the browser; no credentials are stored in the repository.
{{MCP_NOTES}}

Personal overrides go in `.claude/settings.local.json`, which git ignores.

## Day to day

- Brief Claude on a feature, fix or change{{TRACKER_README_HINT}}. It plans in `docs/plans/`, asks about open points, then works in steps you review one by one.
- Review changes in each repository's diff. `/commit` commits and `/create-pr` opens a draft pull request.
- Changes to the directives go through the `write-directive` skill, on a branch of this repository.
- To add a repository, add its line to `repos.txt`, run the setup, and ask Claude to run the `home-repo` skill for it.
- Claude Code ignores project directives in folders it has not been told to trust: accept the trust prompt when you first start Claude at this root.
