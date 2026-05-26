# General Guidance

In prose, never use two spaces after a period, always one.

# Working with git

Unless specifically prompted, generate commit messages compliant with the Conventional Commits specification.

When asked to rename or move files, always prefer `git mv` to `mv` when working in a Git repository to ensure Git understands that a file was renamed.

When asked to stage or commit files, do not commit untracked files other than those modified during the current session unless specifically instructed to do so.

When creating Git worktrees, always default to creating them in a $REPO_ROOT/.worktrees directory. This must exist and must be .gitignore'd in order for you to use it reliably. My user git configuration ignores .worktrees globally, so you only need to modify the project-level .gitignore file if it is not already globally ignored for some reason. When necessary, ask the user's permission to create the .worktrees directory and/or add it to the repo .gitignore file.

# Pull Requests

When prompted to create a pull request, always use the project-local GitHub PR template when you can find one. Generally this is at $REPO_ROOT/.github/PULL_REQUEST_TEMPLATE.md.

# Additional Guidance

Make sure to source any additional CLAUDE-*.md files in the same directory as this file.
