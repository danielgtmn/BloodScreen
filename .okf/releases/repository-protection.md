---
type: Decision
title: "How the repository is protected"
description: "The rules on main, tags, releases and workflows, and why the version list is not in main."
resource: https://github.com/danielgtmn/BloodScreen/rules
tags: [github, security]
status: stable
generated: { by: claude-code/claude-opus-5-6, at: 2027-01-01T19:47:49Z }
sources:
  - id: page-yml
    resource: https://github.com/danielgtmn/BloodScreen/blob/main/.github/workflows/page.yml
    title: .github/workflows/page.yml
  - id: pull-1
    resource: https://github.com/danielgtmn/BloodScreen/pull/1
    title: https://github.com/danielgtmn/BloodScreen/pull/1
---

# Rules

| For | Rule |
|---|---|
| `main` | Only through pull requests that passed `check`, for admins too. No force push, no deletion. |
| Tags `v*` | Only an admin makes them. Nobody changes or deletes them. |
| Releases | Immutable from the version after 1.0.0 |
| Workflows | Only GitHub's own actions, pinned to a commit. Read-only by default. Runs from outside contributors need approval. |

# Why the version list is not in `main`

The release workflow used to commit `appcast.xml` to `main`. A personal repository can't exempt GitHub Actions from a rule, so that needed either a weaker rule or another long-lived key. The list now belongs to the release, and the page fetches it.[^page-yml]

[^page-yml]: .github/workflows/page.yml
