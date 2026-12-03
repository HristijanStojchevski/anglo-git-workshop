# Project 1: Caption this

**Goal:** get one change all the way through GitHub Flow, from fork to merged pull request, and see it appear in the [class gallery](https://wernerrall147.github.io/anglo-git-workshop/).

```mermaid
flowchart LR
  A[Fork] --> B[Clone] --> C[Branch] --> D[Commit] --> E[Push] --> F[Pull request] --> G[Review + checks] --> H[Merge]
```

> In the examples below, replace `YOUR-USERNAME` with your GitHub username, exactly as it appears at the top right of github.com.

## 1. Fork the class repository (2 min)

1. Open <https://github.com/WernerRall147/anglo-git-workshop> and click **Fork** → **Create fork**.
2. You now have `github.com/YOUR-USERNAME/anglo-git-workshop`. It's your own copy, so you can't break anything for anyone else.

## 2. Set up Git (once per computer)

```sh
git config --global user.name "Your Name"
git config --global user.email "you@example.com"
git config --global init.defaultBranch main
git config --global core.editor "code --wait"   # optional: VS Code for commit messages
git config --global --list                       # check what you've set
```

> 💡 To keep your email private, use the `…@users.noreply.github.com` address from <https://github.com/settings/emails>.

## 3. Clone your fork and create a branch (3 min)

```sh
git clone https://github.com/YOUR-USERNAME/anglo-git-workshop.git
cd anglo-git-workshop
git switch -c add-YOUR-USERNAME
git status
```

## 4. Make your slide (5 min)

1. Pick an image name from the [image list](https://wernerrall147.github.io/anglo-git-workshop/images.html), for example `minertocat`.
2. Create the file `_slides/YOUR-USERNAME.md`. The filename must be your username exactly. Put this in it:

   ```markdown
   ---
   caption: "Your funny caption for the picture"
   image: minertocat
   ---
   ```

3. Stage and commit it:

   ```sh
   git status
   git add _slides/YOUR-USERNAME.md
   git commit -m "Add YOUR-USERNAME's slide"
   ```

> 🌐 **Browser-only?** In your fork, click **Add file → Create new file**, name it `_slides/YOUR-USERNAME.md`, choose **Create a new branch** when you commit, and then skip to step 6.

## 5. Push your branch (2 min)

```sh
git push -u origin add-YOUR-USERNAME
```

The first push opens a browser window so you can sign in to GitHub. That's normal.

## 6. Open a pull request (3 min)

1. On your fork, click the yellow **Compare & pull request** banner.
2. Check the arrows: **base repository** `WernerRall147/anglo-git-workshop`, **base** `main` ← **head** `YOUR-USERNAME/anglo-git-workshop`, **compare** `add-YOUR-USERNAME`.
3. Give it a title and click **Create pull request**.
4. Watch the **Slide check** run. ✅ means it's ready. ❌ means you should click **Details**; the summary tells you exactly what to fix.

## 7. Review and edit on GitHub (5 min)

- A helper may leave a **suggestion** on your pull request. Click **Commit suggestion**, and the check runs again.
- To fix something yourself: in the PR, go to **Files changed** → **⋯** → **Edit file**, then commit to the same branch.
- Then bring those commits back to your computer: `git pull`

## 8. Merge (trainer) and see the gallery

The trainer merges approved pull requests in batches. Refresh the [class gallery](https://wernerrall147.github.io/anglo-git-workshop/) to see your slide.

## 9. Look at the history and tidy up

```sh
git switch main
git remote add upstream https://github.com/WernerRall147/anglo-git-workshop.git
git pull upstream main          # get everyone's merged slides
git log --oneline --graph --decorate -15
git branch -d add-YOUR-USERNAME  # the branch is merged, so it's safe to delete
```

### Bonus: aliases

```sh
git config --global alias.lg "log --oneline --graph --decorate --all"
git config --global alias.s "status -sb"
git lg
```

✅ **Done?** React 👍 in Teams. Then try a bonus: improve the `README.md` in a new branch and open a second pull request. Don't merge it; just compare the two PRs.
