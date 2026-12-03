# Cheat sheet

## Everyday commands

| I want to… | Command |
|---|---|
| See what's going on | `git status` · `git log --oneline --graph --all` |
| Start a new piece of work | `git switch -c my-branch` |
| Save a snapshot | `git add <file>` → `git commit -m "message"` |
| Share my branch | `git push -u origin my-branch` (the first time), then `git push` |
| Get the latest changes | `git pull` · from the class repo: `git pull upstream main` |
| Switch branches | `git switch <branch>` · go back to the last one: `git switch -` |
| Compare | `git diff` · `git diff --staged` · `git diff main...my-branch` |
| Clean up merged branches | `git branch -d <branch>` · `git fetch --prune` |

## Getting out of trouble

| Situation | Fix |
|---|---|
| I staged the wrong file | `git restore --staged <file>` |
| I want to throw away my edits to a file | `git restore <file>` ⚠️ |
| Typo in my last commit message (not pushed yet) | `git commit --amend -m "better message"` |
| I need to switch branches but have half-done work | `git stash` … `git stash pop` |
| A bad commit is already pushed | `git revert <sha>` |
| I reset too far | `git reflog` → `git reset --hard <sha>` |
| I'm in the middle of a merge or rebase and want out | `git merge --abort` · `git rebase --abort` |
| I'm still bisecting | `git bisect reset` |
| "Updates were rejected" when pushing | `git pull`, resolve any conflicts, then `git push` |
| Stuck in Vim (the default editor) | Press `Esc`, type `:wq`, press `Enter` (or `:q!` to quit without saving) |
| `Permission denied` / 403 on push | You're pushing to someone else's repository. Push to **your fork** (`git remote -v`). |

## Useful aliases

```sh
git config --global alias.lg "log --oneline --graph --decorate --all"
git config --global alias.s  "status -sb"
git config --global alias.co "switch"
git config --global alias.undo "reset --soft HEAD~1"
git config --global alias.save "!git add -A && git commit -m 'SAVEPOINT'"
```

## Keep learning

- Microsoft Learn: [Introduction to Git](https://learn.microsoft.com/training/modules/intro-to-git/) and [Introduction to GitHub](https://learn.microsoft.com/training/modules/introduction-to-github/)
- [GitHub Skills](https://skills.github.com): free, hands-on courses that run inside GitHub
- [Pro Git book](https://git-scm.com/book) (free)
- [GitHub Docs](https://docs.github.com)
