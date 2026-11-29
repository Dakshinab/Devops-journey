# 02 - Git and GitHub Basics

## What I did

I practiced the Git workflow that real teams use, in this order:

1. Looked at history and changes (`git log`, `git diff`)
2. Made branches and switched between them
3. Merged a branch (a fast-forward merge)
4. Made a merge conflict on purpose and fixed it by hand
5. Opened a pull request on GitHub, reviewed it as a second person, fixed the comment, and merged it
6. Undid mistakes before and after committing (`git restore`, `git revert`)
7. Made an SSH key for GitHub and switched the repo from HTTPS to SSH

## Why it matters

Every pipeline starts with Git. A merge into `main` is often what triggers a deploy. Branches, pull requests and safe undo are how teams change code without breaking what is live.

## Key commands

| Command | What it does |
|---------|--------------|
| `git log --oneline --graph` | Show history as a picture |
| `git diff` | Show changes that are not saved yet |
| `git status` | Show what is staged and what is not |
| `git switch -c name` | Make a branch and move to it |
| `git merge name` | Join a branch into the one I am on |
| `git push -u origin name` | Send a new branch to GitHub |
| `git pull` | Download and apply changes from GitHub |
| `git restore file` | Throw away unsaved changes in a file |
| `git restore --staged file` | Take a file out of the staging area |
| `git revert ID` | Undo a pushed commit by adding a new commit |
| `ssh-keygen -t ed25519` | Make an SSH key pair |
| `ssh -T git@github.com` | Test the SSH login to GitHub |

## Pull request flow

1. Make a branch from `main`
2. Commit and push the branch
3. Open a pull request, and a reviewer comments on a line
4. Push the fix to the same branch
5. Merge, delete the branch, and run `git pull`

## What I learned

- A branch is only a pointer to a commit. Nothing is copied.
- A conflict happens when both sides change the same line since they split. I fix it in the file, then `git add` and `git commit`.
- A branch stays on my computer until I push it.
- Files live in 3 places: my folder, the staging area, and history.
- `git revert` is safe on shared branches. `git reset` erases history, so I do not use it after pushing.
- SSH keys: the public key goes to GitHub, the private key stays with me with `600` permission. A key with a non-default name needs an entry in `~/.ssh/config`.
- Never share or commit a private key.
