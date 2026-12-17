# Workshop 01 · Git fundamentals

**Time:** 40 minutes  
**Goal:** Take a small change from your working folder to a draft pull request, then open the same branch in a second working folder.

Use the [Git fundamentals slides](../presentations/Git-fundamentals.pptx) as a reference. Work in pairs if one of you is new to the terminal. Swap who types when you reach pull-request review.

## Before you start

- Install Git and check it with `git --version`.
- Sign in to GitHub and confirm you can push to the facilitator’s practice repository.
- Pick a short, unique suffix for your pair. In the commands and filenames below, replace `your-name` with that suffix. Use the same suffix throughout.

## 1. Clone the practice repository · 5 minutes

From GitHub, copy the practice repository’s clone URL. Replace `PRACTICE_REPO_URL` below with that URL.

```bash
git clone PRACTICE_REPO_URL qbd-git-practice
cd qbd-git-practice
git remote -v
git status --short --branch
```

Find `origin` in the output. It names the remote repository on GitHub. The files you can edit live in your working folder, and Git keeps commit history in your local repository.

## 2. Create a branch and commit a change · 10 minutes

```bash
git switch -c fix/validation-your-name
```

Using your editor, create `validation-your-name.md` in the root of your working folder. Add this Markdown:

```markdown
# Order quantity validation

The order accepts quantities of 1 or more.
An order rejects zero and negative quantities.
```

Inspect the file, stage it, and record a commit.

```bash
git status --short
git add validation-your-name.md
git diff --staged
git commit -m "Document order quantity validation"
git log -1 --oneline
```

**Check:** You can see your commit in the local log. The branch and commit will appear on GitHub after you push.

If Git asks for your identity, set it for this practice repository and retry the commit. Replace the sample values with your own.

```bash
git config user.name "Your Name"
git config user.email "your-email@example.com"
```

## 3. Push and open a draft pull request · 8 minutes

```bash
git push -u origin fix/validation-your-name
```

On GitHub, open a **draft pull request** with `main` as the **base** and `fix/validation-your-name` as the **compare** branch. Use **Document order quantity validation** as the title.

Open **Files changed** with your partner. Confirm that the diff contains the validation rule and that the PR targets the intended branch.

**Check:** Find the same commit message in the PR and in your local Git log. The push made the branch available on GitHub. The PR gives your team a place to review the proposed change.

## 4. Pull the latest changes to `main` · 5 minutes

```bash
git switch main
git pull --ff-only
git log -3 --oneline
```

Compare your local log with the latest commits on GitHub’s `main`. If Git reports that you’re already up to date, ask the facilitator to point out a newly published practice commit, then repeat the pull.

`git pull` fetches changes from the remote and integrates them into the branch you have checked out. `--ff-only` allows the update when Git can move your branch pointer forward directly.

## 5. Open your feature branch in a worktree · 10 minutes

Stay in `qbd-git-practice` on `main`. Check out your existing feature branch into a sibling folder.

```bash
git worktree add ../qbd-validation-your-name fix/validation-your-name
git worktree list
```

Compare the two folders:

```bash
git branch --show-current
git -C ../qbd-validation-your-name branch --show-current
```

**Check:** The first command prints `main`. The second prints `fix/validation-your-name`. Both folders use the same local repository history, and each has its own checked-out files.

Open `qbd-validation-your-name` in your editor. Add this line to `validation-your-name.md` there and save it:

```markdown
An order with a quantity of 1 passes validation.
```

From the original `qbd-git-practice` folder, run:

```bash
git status --short
git -C ../qbd-validation-your-name diff
```

**Check:** The new line appears in the feature worktree diff. The working folder on `main` is clean.

**Finish:** Share your draft PR link with your partner and show the two entries from `git worktree list`. Keep the feature worktree open for the Copilot exercise. When Copilot changes a file, inspect the diff from that folder before committing.

## Facilitator setup

Provide a GitHub practice repository with a `main` branch, an initial commit, and push access for participants. Give each pair a unique suffix. During the pull exercise, publish a small change to `main` in a file separate from the participant validation notes so everyone can observe an incoming commit.

## References

- [Git basics and remotes](https://git-scm.com/book/en/v2/Git-Basics-Working-with-Remotes)
- [Git pull](https://git-scm.com/docs/git-pull)
- [GitHub pull requests](https://docs.github.com/en/pull-requests/get-started/about-pull-requests)
- [Git worktree](https://git-scm.com/docs/git-worktree)
