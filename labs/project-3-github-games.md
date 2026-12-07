# Project 3: GitHub Games

**Goal:** practise GitHub Flow end to end, hunt down a bug with `git bisect`, undo it safely with `git revert`, then protect `main` and ship a release.

## 1. Fork, enable Pages, and see the broken game (5 min)

1. Fork <https://github.com/WernerRall147/anglo-github-games>. Copying only `main` is fine.
2. In your fork: **Settings → Pages → Build and deployment → Source: Deploy from a branch**, then choose **Branch: `main` / `(root)`** → **Save**.
3. After a minute or two, open `https://YOUR-USERNAME.github.io/anglo-github-games/`. You'll get a **404** or the README instead of the game. Something is broken!

## 2. Workflow review: fix the README link (10 min)

> 💻 **No local Git?** In your fork, click **Code → Codespaces → Create codespace on main**, and skip the `git clone` and `cd` lines. Everything else, including `git bisect`, works in the Codespace terminal.

```sh
git clone https://github.com/YOUR-USERNAME/anglo-github-games.git
cd anglo-github-games
git switch -c readme-update
# edit README.md so the "play the game" link is https://YOUR-USERNAME.github.io/anglo-github-games/
git commit -am "Point README at my copy of the game"
git push -u origin readme-update
```

Open a pull request **in your fork** (base repository: `YOUR-USERNAME/anglo-github-games`, base: `main`), merge it, delete the branch on GitHub, then:

```sh
git switch main
git pull --prune
```

## 3. Find the bug with `git bisect` (10 min)

The game's start page, `index.html`, has gone missing. Which commit removed it?

**The long way (you test each step yourself):**

```sh
git log --oneline | tail -1         # the first commit: the game worked here (good)
git bisect start
git bisect bad HEAD
git bisect good <FIRST-COMMIT-SHA>
ls index.html                       # exists? → git bisect good   missing? → git bisect bad
# repeat until Git prints "<sha> is the first bad commit"
git bisect reset
```

**The short way (Git runs the test for you):**

```sh
git bisect start HEAD <FIRST-COMMIT-SHA>
git bisect run ls index.html
git bisect reset
```

> In PowerShell, use `git log --oneline | Select-Object -Last 1` instead of `tail -1`.

## 4. Undo it safely with `git revert` (5 min)

```sh
git show <BAD-SHA>                  # check what else was in that commit before you reverse it
git revert <BAD-SHA>                # creates a NEW commit that undoes it; save and close the editor
git push
```

After a minute, refresh your game URL. 🎮 It works!

> **Why revert, not reset?** The bad commit is already on GitHub. `revert` adds history, while `reset` rewrites it. Only rewrite commits that you haven't pushed.

## 5. Look around: helpful commands (5 min)

```sh
git diff                 # unstaged changes
git diff --staged        # staged changes
git add -p               # stage part of a file: build small, atomic commits
git show HEAD            # the last commit
git log -p -- README.md  # the history of one file
git blame README.md      # who changed each line, and when
```

## 6. Protect `main` and add CODEOWNERS (10 min)

1. In your fork, go to **Settings → Rules → Rulesets → New ruleset → New branch ruleset**.
2. Name it `protect-main`, set **Enforcement: Active**, and under **Target branches** choose **Include default branch**.
3. Tick **Restrict deletions**, **Block force pushes** and **Require a pull request before merging**, then click **Create**.
4. Create `.github/CODEOWNERS` on a new branch, in a pull request:

   ```text
   *        @YOUR-USERNAME
   *.js     @YOUR-USERNAME
   ```

5. Now try `git push origin main` directly from your computer. It's rejected, which shows the rule works.

## 7. Tag and release (5 min)

```sh
git pull
git tag -a v1.0 -m "First working version"
git push --tags
```

On GitHub, go to **Releases → Draft a new release**, choose tag `v1.0`, click **Generate release notes**, then **Publish release**.

✅ **Done?** React 👍 in Teams, and post your working game link in the chat!
