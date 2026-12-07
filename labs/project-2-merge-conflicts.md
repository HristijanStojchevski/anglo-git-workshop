# Project 2: Merge conflicts

**Goal:** understand why conflicts happen, and resolve three of them: two on GitHub, and one on the command line.

A merge conflict happens when two branches change **the same lines** of a file, or when one branch **deletes** a file that the other branch changed. Git can't guess which change you want, so it asks you to decide.

```text
<<<<<<< HEAD          ← what's on your current branch
your version
=======
their version
>>>>>>> main          ← what's coming in from the other branch
```

## 1. Fork with all branches (2 min)

1. Open <https://github.com/WernerRall147/anglo-conflict-practice> and click **Fork**.
2. ⚠️ **Untick "Copy the `main` branch only".** You need the `readme-update`, `css-changes` and `manual` branches.
3. Click **Create fork**.

> Already forked with only `main`? Run these commands in a clone of your fork:
> ```sh
> git remote add upstream https://github.com/WernerRall147/anglo-conflict-practice.git
> git fetch upstream
> git push origin upstream/readme-update:refs/heads/readme-update upstream/css-changes:refs/heads/css-changes upstream/manual:refs/heads/manual
> ```

## 2. Open three pull requests *in your fork* (3 min)

For each branch (`readme-update`, `css-changes` and `manual`):

1. In **your fork**, go to **Pull requests** → **New pull request**.
2. ⚠️ Set **base repository** to **`YOUR-USERNAME/anglo-conflict-practice`** (GitHub suggests the class repository first). Set **base** to `main`, and **compare** to the branch.
3. Click **Create pull request**. Each one shows *"This branch has conflicts that must be resolved."*

> If you open one against the class repository by mistake, a bot closes it and explains what to do. No harm done.

## 3. Resolve `readme-update` on GitHub (5 min)

1. Click **Resolve conflicts**.
2. Decide what the README should say, and delete the `<<<<<<<`, `=======` and `>>>>>>>` lines.
3. Click **Mark as resolved** → **Commit merge** → **Merge pull request**.

## 4. Resolve `css-changes` on GitHub (5 min)

This file has **several** conflict markers, including some that an earlier careless merge left behind. Remove **every** marker, and keep CSS that still makes sense. For example:

```css
a {
    color: #000;
}
```

Then **Mark as resolved** → **Commit merge** → **Merge pull request**.

## 5. Resolve `manual` on the command line (10 min)

The web editor can't resolve this one: the `manual` branch **deleted** `play/manual/manual.html`, while `main` **edited** it.

> 💻 **No local Git?** In your fork, click **Code → Codespaces → Create codespace on main**. The repository is already cloned there, so skip the `git clone` and `cd` lines.

```sh
git clone https://github.com/YOUR-USERNAME/anglo-conflict-practice.git
cd anglo-conflict-practice
git switch manual
git merge main
git status                      # lists "both modified" and "deleted by us"
```

1. Open `play/mini/mini_bored.html`, pick the content you want, and delete the markers.
2. Decide the fate of `play/manual/manual.html`:
   - Keep it (with main's edits): `git add play/manual/manual.html`
   - Delete it (as the branch intended): `git rm play/manual/manual.html`
3. Finish the merge and push:

```sh
git add play/mini/mini_bored.html
git commit                      # keep the default "Merge branch 'main' into manual" message
git push
```

Back on GitHub, the pull request is now conflict-free. Click **Merge pull request**.

## Why did that work?

`git merge main` brought `main` *into your feature branch*, so the conflict was resolved where you own the code, and the final merge into `main` was clean. Pulling `main` into your branch regularly keeps conflicts small.

✅ **Done?** React 👍 in Teams. Try `git log --oneline --graph --all` and find your merge commits.
