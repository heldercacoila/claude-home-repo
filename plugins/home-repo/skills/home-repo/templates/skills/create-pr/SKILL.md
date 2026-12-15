---
name: create-pr
description: Open a draft pull request for the current branch, in each repository the work changed. Use when the operator runs /create-pr.
disable-model-invocation: true
---

# Create PR

Do the following in every repository whose branch carries the work.

## Check

- If `gh pr view --json url,state` finds an open pull request, give its URL and stop.
- If the pull request it finds is closed or merged, ask before opening a new one.
- If there are uncommitted changes, ask whether to commit them first. If yes, use the [commit](../commit/SKILL.md) skill.
- Base the pull request on the branch the [deliver](../deliver/SKILL.md) skill gives for the repository, and always pass it with `--base`.
- Read `git log origin/<base>..HEAD` and the diff against the base.

## Write

- **Title:** `<KEY>: <imperative summary>` for a ticket branch, otherwise the summary alone.
- **Body:** follow `.github/pull_request_template.md` if the repository has one. Otherwise write two short sections: **Why** and **What**.
  - Keep each section to 3 lines at most. Describe the result as a whole, not each commit.
  - Link the ticket (`{{TRACKER_SITE_URL}}browse/<KEY>`). For a brief in shared mode, link the plan's path.
  - In private mode, the pull request must not reveal the workspace: no links or references to plans, findings, skills, Claude or the home repo, and no `Open items` taken from the plan unless restated in the project's own terms.
  - Add a `Commits` list: short hash and subject, one per line.
  - Add an `Open items` list only if the plan records something this pull request leaves open.
  - Link the pull requests for the same work in other repositories.
  - Leave checkboxes for the reviewer.

These body rules also apply whenever the description is updated later.

## Publish

- **Push:**
  - no upstream: `git push -u origin HEAD`;
  - ahead only: `git push`;
  - diverged: stop and ask. Never force push.
- Create the draft:

  ```sh
  gh pr create --draft --base <base> --title "<title>" --body-file - <<'EOF'
  <body>
  EOF
  ```

- Give the operator the URL. They mark it ready for review when they choose.
