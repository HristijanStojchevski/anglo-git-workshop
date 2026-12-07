# GitHub for Developers · Anglo American

**Mon 7 and Tue 8 December 2026 · 12:00–15:30 SAST** · Microsoft Teams · delivered by Microsoft (GitHub Expert Services)

Over two hands-on afternoons, you'll learn Git and GitHub by doing: GitHub Flow, pull requests, merge conflicts, finding bugs with `git bisect`, and safely rewriting history. Day 2 builds on Day 1, so please join both days.

| Region | Local time (both days) |
|---|---|
| South Africa · Ukraine | 12:00–15:30 |
| UK | 10:00–13:30 |
| Central Europe | 11:00–14:30 |
| Brazil · Chile | 07:00–10:30 |
| Peru | 05:00–08:30 |
| Singapore · Malaysia | 18:00–21:30 |
| Australia (Sydney) | 21:00–00:30 |

## Step 0: be ready before class (about 15 minutes)

1. **A GitHub.com account.** Sign up free at <https://github.com/signup>, or use your existing personal account. We practise in throw-away public repositories, so please don't use a company-managed `_anglo`-style enterprise account. Those can't fork public repositories.
2. **Git 2.40 or later.** Windows: <https://git-scm.com/download/win> (keep the default *Git Credential Manager* option). macOS: `xcode-select --install` or `brew install git`.
3. **A text editor.** [VS Code](https://code.visualstudio.com) is recommended, but any editor works.
4. **Run the readiness check** and keep the result for your check-in:
   - Windows: download [`check/check-ready.ps1`](check/check-ready.ps1) and run `powershell -ExecutionPolicy Bypass -File .\check-ready.ps1`
   - macOS, Linux or Git Bash: `curl -sL https://raw.githubusercontent.com/WernerRall147/anglo-git-workshop/main/check/check-ready.sh | bash`
5. If a check fails because of the corporate network or proxy, send the output to your IT team **before Monday**. If you're still blocked on the day, use a **Codespace** (below) or follow along in the browser. Project 1 works without local Git.

> 💻 **Can't install Git, or blocked by a proxy? Use a Codespace.** A Codespace is VS Code plus a terminal with Git, running in your browser on GitHub's servers. It's free for personal accounts (up to 60 hours a month on the smallest machine), and nothing gets installed on your laptop. In **your fork** of a lab repository, click **Code → Codespaces → Create codespace on main**, then run the lab commands in its terminal (**Ctrl+`**). Your work saves straight back to your fork. Stop it afterwards at <https://github.com/codespaces>. It needs `github.com` and `*.github.dev` to be reachable.
>
> 🔒 **Your company account stays untouched.** A personal github.com account is completely separate from any company GitHub account. You can delete the practice forks, or the whole account, after the workshop.

## During class: how to get help (300 people, one trainer, several helpers)

| You want to… | Do this |
|---|---|
| Ask a question about the topic | Post it in the Teams **Q&A** tab. Upvote questions you also want answered. |
| Get unstuck on a lab | Open an [**🆘 I'm stuck** issue](../../issues/new?template=2-help.yml). A helper replies there, or invites you to the Teams help room. |
| Signal progress | React in Teams when asked: 👍 done · ❤️ still working · 😮 stuck |
| Parking-lot topic | Add it to the Q&A tab with the word **"parking lot"**. We go through these at the end of each day. |

Please keep your microphone muted and your camera off unless you're invited to speak. It keeps the call usable for everyone.

## Labs

| Day | Project | What you'll practise |
|---|---|---|
| 1 | [Check in](../../issues/new?template=1-check-in.yml) | Your first GitHub issue |
| 1 | [Project 1: Caption this](labs/project-1-caption-this.md) | Fork, clone, branch, commit, push, pull request, review, merge |
| 1 | [Project 2: Merge conflicts](labs/project-2-merge-conflicts.md) | Why conflicts happen; resolving them on GitHub and on the command line |
| 2 | [Project 3: GitHub Games](labs/project-3-github-games.md) | `git bisect`, `git revert`, protected branches, CODEOWNERS, tags and releases |
| 2 | [Project 4: Rewriting local history](labs/project-4-local-history.md) | `amend`, `reset`, `reflog`, `cherry-pick`, `rebase -i`, squash |
| — | [Cheat sheet](labs/cheatsheet.md) | Commands, aliases, and how to get out of trouble |

🖼️ **Class gallery:** <https://wernerrall147.github.io/anglo-git-workshop/>. Every card is a merged pull request.

## After the workshop: questions and take-aways

- 💬 **Questions after the session?** Ask in [**Discussions → Q&A**](../../discussions/categories/q-a). Sign in with your GitHub account; no access request is needed. Answers stay searchable for everyone, and unanswered questions from the Teams Q&A are copied there after each day.
- 📚 **Everything from the class:** the lab guides and the [cheat sheet](labs/cheatsheet.md) stay here. Bookmark this page, or [⭐ star the repository](https://github.com/WernerRall147/anglo-git-workshop) so you can find it again.
- 🎥 **Recording and slides:** shared through your Anglo workshop organiser (they aren't published here).
- 🧭 **Keep going:** [GitHub Skills](https://skills.github.com) (free courses that run inside GitHub) · [Microsoft Learn: GitHub training](https://learn.microsoft.com/training/github/) · [Pro Git book](https://git-scm.com/book)

---
<sub>Based on the GitHub for Developers training manual (GitHub Expert Services) and the public [githubtraining](https://github.com/githubtraining) repositories. These repositories are temporary and will be archived after the workshop.</sub>
