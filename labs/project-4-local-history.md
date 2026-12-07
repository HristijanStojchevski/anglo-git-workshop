# Project 4: Rewriting local history

**Goal:** get comfortable changing history *before* you push it: amend, reset, reflog, cherry-pick, and interactive rebase with squash.

> ⚠️ **Golden rule:** only rewrite commits that you haven't pushed. `revert` is the safe tool for shared history.

## 1. Create a practice repository (3 min)

Work outside the other repositories (for example, `cd ~` first).

> 💻 **No local Git?** Open any Codespace (for example, on your fork of `anglo-git-workshop`), run `cd /tmp`, and use the Bash commands below.

**Bash / Git Bash / macOS**

```sh
git init practice-repo && cd practice-repo
touch README.md && git add README.md && git commit -m "initializing repo with README"
for d in 1 2 3 4 5 6; do touch "file$d.md"; git add "file$d.md"; git commit -m "adding file $d"; done
git log --oneline
```

**PowerShell**

```powershell
git init practice-repo; cd practice-repo
New-Item README.md | Out-Null; git add README.md; git commit -m "initializing repo with README"
1..6 | ForEach-Object { New-Item "file$_.md" | Out-Null; git add "file$_.md"; git commit -m "adding file $_" }
git log --oneline
```

## 2. Fix the last commit with `--amend` (3 min)

```sh
# Bash: touch file7.md     PowerShell: New-Item file7.md
git add file7.md
git commit --amend -m "adding file 6 and 7"
git log --oneline       # the last commit has a NEW SHA
```

**Forgot to branch?** If you committed on `main` but meant to use a feature branch:

```sh
git branch my-feature    # the branch now points at your work
git reset --hard HEAD~1  # move main back one commit (local only!)
git switch my-feature
```

## 3. `git reset`: soft, mixed and hard (10 min)

| Mode | Moves the branch | Resets the staging area | Resets your files |
|---|---|---|---|
| `--soft` | ✅ | — | — |
| `--mixed` (default) | ✅ | ✅ | — |
| `--hard` | ✅ | ✅ | ✅ ⚠️ |

```sh
git switch main
git reset --soft HEAD~2    # changes are still staged
git status
git rm --cached file7.md
git commit -m "re-add file 5 and 6"

git reset HEAD~            # mixed: changes are now unstaged
git add file5.md file6.md
git commit -m "re-add file 5 and 6"

git log --oneline
git reset --hard <SHA-OF-README-COMMIT>   # everything after it is gone… or is it?
```

## 4. `git reflog`: the safety net (3 min)

```sh
git reflog      # every place HEAD has been, kept locally for about 90 days
```

## 5. `git cherry-pick`: take just one commit (5 min)

```sh
git reflog                    # find "adding file 4"
git cherry-pick <SHA>
git log --oneline             # is the SHA the same as the original? Why not?
git reset --hard <SHA-WHERE-FILE-6-WAS-CREATED>   # restore everything using the reflog
```

## 6. Merge strategies and `rebase -i` (15 min)

- **Fast-forward:** `main` hasn't moved, so the pointer simply slides forward.
- **Merge commit** (the "ort" strategy, formerly called recursive): both sides moved, so a commit with two parents ties them together.
- **Rebase:** replays your commits on top of `main` for a straight, linear history.

**Set up diverged branches**

```sh
git reset --hard <SHA-OF-README-COMMIT>
git switch -c rebase-me
git cherry-pick <file4-SHA> <file5-SHA> <file6-SHA>   # SHAs from git reflog
git switch main
git cherry-pick <file1-SHA> <file2-SHA> <file3-SHA>
git log --oneline --graph --all     # two diverging lines
```

**Rebase, and squash while you're at it**

```sh
git switch rebase-me
git rebase -i main
#   pick   aaa adding file 4
#   squash bbb adding file 5     ← change "pick" to "squash" (or "s")
#   squash ccc adding file 6
# save and close, then write one combined message
git log --oneline --graph --all     # now one straight line
git switch main
git merge rebase-me                 # fast-forward!
```

> 💡 GitHub offers the same choice on every pull request: **Create a merge commit**, **Squash and merge**, or **Rebase and merge**. Teams usually pick one in the repository settings.

✅ **Done?** React 👍 in Teams. Bonus: try `git stash`, `git switch -` and `git restore --staged <file>` from the [cheat sheet](cheatsheet.md).
