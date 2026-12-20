# GitHub Copilot | From a requirement to a reviewed change

Module 03 follows [AI fundamentals](AI-fundamentals.pptx), [Git fundamentals](Git-fundamentals.pptx) and [Workshop 01](../workshops/01-git-dundamentals.md). Use the [QbD template](QbD-training-template.potx) when building the slides.

**Suggested format** — 60 minutes including three live demonstrations and questions, followed by an optional 30-minute paired workshop. The core session requires no programming experience. Use VS Code for the live edits and the terminal for verification. Show the other clients with screenshots to avoid switching accounts mid-session.

**Audience** — Product owners, analysts, QA, developers and architects working together on a migration. By the end, each pair should be able to choose a Copilot client, identify what evidence it can see, constrain a change and defend a review decision.

## Opening question

“Your colleague reads the draft PR and says the example for quantity 1 is missing. You can see it in your editor. Which version should Copilot use to answer each of you?”

Keep the question on screen while the audience votes. The original rule already implies that 1 passes. The explicit example is only in the working folder. That distinction makes this a test of evidence even if both answers sound correct.

## Slide sequence

Use a short question or claim as the title and one visual per slide. Put the prompts and expected answers in presenter notes. Times include discussion and demonstration.

| # | Minutes | Slide title | Visual and presenter direction |
|---|---:|---|---|
| 1 | 2 | Where did the example go? | Put the draft PR beside the local file. Cover the last line until the vote. Ask what a push would change if nothing had been committed. |
| 2 | 2 | What will we deliver? | Show the finished artifact, a three-row acceptance table and a reviewer’s decision. Assign one person to defend the requirement and one to challenge the output. |
| 3 | 3 | How does Copilot answer a question? | Draw prompt and selected context flowing to a model, then a proposed answer or tool call. Use a file read to show how a tool result enters the next turn. Ask which step can change a file. |
| 4 | 4 | Where should I start? | Use the client guide below. Ask for the best starting point when reviewing a PR from a browser, editing a file, or investigating terminal output. |
| 5 | 3 | What can this session see? | Label three snapshots, working file, local commit and pushed branch. Explain that attaching a file, reading a diff and opening a PR supply different evidence. Ask for a quotation and its source. |
| 6 | 5 | Demo 1 · Compare the two versions | Follow the first script below. Reveal the uncommitted example. Ask whether the PR contains the rule, the example, or both. |
| 7 | 3 | How much work should I delegate? | Show inline completion, Ask, Plan and Agent in VS Code. Complete one table cell, explain a rule, propose steps, then discuss which action needs write access. Show the actual permissions before running anything. |
| 8 | 3 | What makes a request testable? | Replace “Improve validation” with the scoped prompt from Demo 2. Highlight the source, allowed edit, expected output and stopping point. Let QA predict an unsupported assumption. |
| 9 | 3 | Which behavior is actually specified? | Display inputs −1, 0, 1, 1.5 and blank. Ask the product owner to distinguish an explicit rule from an unresolved input-type decision. Record questions separately. |
| 10 | 6 | Demo 2 · Turn a rule into examples | Generate the table in the feature worktree. Pause before accepting the change. Compare the first two rules and the existing example against the diff. |
| 11 | 3 | What can an agent do on my machine? | Show a proposed file read, file edit, test command and push. Have participants decide which are needed for this exercise. Explain the effect of working directory, credentials and tool permissions. |
| 12 | 4 | Demo 3 · Check the change in Copilot CLI | Run the review script below. Compare the response to raw Git output. Ask which evidence would be needed to claim that the application passes validation. |
| 13 | 3 | When would we use desktop or cloud agents? | Contrast a local session with a cloud session starting from pushed content. Show a separate worktree for an independent task and a second session in the Copilot app. Ask who reconciles conflicting changes. |
| 14 | 4 | What should the team reuse? | Show the repository instruction, prompt, skill and MCP examples below. Ask where a recurring review rule belongs and when a tool connection would be unnecessary. |
| 15 | 3 | How can each role contribute to a migration? | Trace one legacy rule through the role handoffs below. Ask who can resolve a missing requirement and who can demonstrate behavior in the target application. |
| 16 | 4 | Would you approve this pull request? | Show a prepared faulty table with 0 marked accepted and a claim that tests passed. Collect two review comments. Reveal the corrected table and a truthful PR summary. Discuss optional Copilot review and human approval. |
| 17 | 5 | What will you check next time? | Revisit the opening question. Ask for one source, one permission boundary and one verification step. Take questions and hand over the worktree to pairs. |

## Client guide for slide 4

| Starting point | Good first task | What to show |
|---|---|---|
| GitHub.com and mobile | Understand a shared change | Open the draft PR and identify its base, head and published diff. |
| VS Code or another supported IDE such as Visual Studio or JetBrains | Work beside the source | Show an inline suggestion and a chat request with an explicit file reference. Use VS Code labels only for the VS Code demo. |
| GitHub Copilot CLI | Investigate a local diff or failing command | Start `copilot` in the feature worktree. Distinguish it from `git` for version control and `gh` for GitHub operations. |
| GitHub Copilot app | Coordinate several agent sessions | Show task status, environment and the changed files for one session. Distinguish this app from GitHub Desktop, the Git client. |
| Cloud agent | Delegate a bounded task based on published work | Show a prepared task, branch, checks and review. Explain where the work runs separately from where the user starts it. |

Check the organization’s enabled features before presenting. If the team uses Azure DevOps, label the GitHub PR as a practice example. Verify the actual repository and work-item integration before promising an equivalent workflow.

## Live demonstration scripts

Replace `your-name` everywhere with the pair’s suffix. Start inside `qbd-validation-your-name`. Keep the original local change throughout all three demos.

### Demo 1 · What is the source?

1. Run `git status --short --branch` and `git diff -- validation-your-name.md`. Confirm the branch is `fix/validation-your-name`. Show the draft PR’s Files changed tab beside it.
2. In a fresh chat, supply only the published file text. Repeat in a second chat with the saved working file attached. Use the same prompt both times.

> Use only the supplied text. Does quantity 1 pass? Quote the exact sentence that supports your answer. Is there a separate example explicitly mentioning a quantity of 1? Do not edit anything.

3. Both versions justify acceptance. Only the local version includes “An order with a quantity of 1 passes validation.” If the model invents a quotation, ask a participant to locate it in the supplied text.

### Demo 2 · Plan, edit, inspect

Ask for a plan first. Pause for a decision on ambiguous cases.

> Read validation-your-name.md. Propose the smallest set of examples covering a negative quantity, zero and the minimum accepted quantity. List any unresolved input rules separately. Do not edit files.

Then allow the scoped edit.

> Append a Markdown table to validation-your-name.md with columns Quantity, Expected result and Reason. Use exactly −1, 0 and 1. Preserve every existing line. Base each reason on the file. Change only this file. Stop before staging, committing or pushing.

Keep this answer key off the audience slide until review.

| Quantity | Expected result | Reason |
|---:|---|---|
| −1 | Reject | Negative quantities are rejected. |
| 0 | Reject | Zero is explicitly rejected. |
| 1 | Accept | The lower bound is inclusive. |

Check `git diff --stat` and the file diff. The earlier example and the generated table both appear. Ask participants to attribute each addition. If the agent rewrites the original lines, reject only that edit and retry with a narrower selection. Avoid resetting the worktree.

### Demo 3 · Review from the terminal

Start `copilot` in the same folder. Keep command approval prompts enabled. If CLI access is unavailable, paste the diff into the IDE chat.

> Review the unstaged diff for validation-your-name.md against the original rules. Report contradictions, unsupported assumptions and unrelated changes. Quote the relevant lines. Use only read-only Git inspection. Do not edit files or run tests. State what remains unverified.

Independently run `git diff --check`, `git diff -- validation-your-name.md` and `git status --short`. Explain that the first command checks whitespace issues and conflict markers. A correct table provides examples. Application behavior still needs executable tests.

## Reuse and migration discussion

| Mechanism | Example for this team |
|---|---|
| Repository instructions in `.github/copilot-instructions.md` | “Preserve requirement wording. Flag unclear behavior as an open question. Never claim a test passed without its result.” |
| Reusable prompt in `.github/prompts/review-validation.prompt.md` | Ask for a source quotation, boundary cases and unanswered questions for a selected rule. |
| Skill in `.github/skills/validation-review/SKILL.md` | Package the review steps, a sample table and a checklist for repeated use across modules. |
| MCP server | Retrieve a work item through an approved connection when the requirement lives outside the repository. Check access and scope before sending data. |

Use the simplest mechanism that meets the need. A supplied Markdown file is sufficient today. Check support in the selected client before demonstrating customization.

**Migration discussion** — The analyst locates the legacy rule. The product owner resolves whether fractions are valid. QA prepares boundary cases. A developer runs equivalent tests against the old and new implementations. The architect checks whether the API and UI enforce the same rule. The reviewer links each conclusion to evidence and records differences requiring a decision.

**Prepared review challenge** — Show “0 | Accept | Zero is non-negative” and “All automated tests passed.” Ask for a correction grounded in the requirement and a request for test output. A defensible PR summary is “Added examples for −1, 0 and 1. Reviewed the Markdown diff. No application tests were run. Fractional and missing inputs remain open questions.”

## Optional Workshop 02 · 30 minutes

| Time | Pair activity | Evidence to collect |
|---|---|---|
| 0–5 min | Confirm the worktree, branch and prior edit. Explain the difference between the PR and local file. | One quoted line present only locally. |
| 5–10 min | Have Copilot propose cases. Decide which ones the source supports. | Three outcomes and one question for the product owner. |
| 10–18 min | Append the table. Swap keyboard control. Review the change from the other person’s perspective. | A diff limited to the intended file with all original lines preserved. |
| 18–25 min | Review the faulty example from slide 16. Correct any errors in the local table and verify the diff. | A review comment citing the source and an honest test status. |
| 25–30 min | In the practice repository, stage the named file, inspect the staged diff, commit and push to the existing branch. Refresh the draft PR. | The same PR now shows the explicit example and table. Leave it in draft. |

**Exit criterion** — Each pair explains why 1 passes, why 0 fails, what changed since the previous push and what evidence is still missing before approving an implementation.

## Facilitator preparation

- Rehearse with a separate practice branch and synthetic data. Confirm Copilot sign-in, client versions, policies, model availability and permissions. Keep credentials and customer records out of the examples.
- Prepare the published and local file snapshots, a correct diff, the faulty review example and screenshots for unavailable clients. Use a prepared response if a live request takes longer than one minute.
- If the Git workshop was skipped, create the two-line rule file from Workshop 01, commit and push it, open a draft PR, then add the quantity-1 example locally without committing.
- Use the existing QbD layouts. Keep terminal captures large enough to read from the back of the room. Include the sources below in presenter notes or an untimed reference slide.

## Presenter references

- [GitHub Copilot agents and clients](https://docs.github.com/en/copilot/concepts/agent-capabilities/about-agents/about-github-copilot-agents)
- [GitHub Copilot app](https://docs.github.com/en/copilot/concepts/copilot-surfaces/github-copilot-app)
- [GitHub Copilot CLI](https://docs.github.com/en/copilot/concepts/copilot-surfaces/copilot-cli)
- [Planning in VS Code](https://code.visualstudio.com/docs/agents/run/planning)
- [VS Code customization](https://code.visualstudio.com/docs/copilot/customization/overview)
- [Copilot code review](https://docs.github.com/en/copilot/concepts/agent-capabilities/agent-powered-workflows-and-operations/code-review)
