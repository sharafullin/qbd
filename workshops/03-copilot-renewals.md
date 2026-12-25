# Workshop 03 · Who needs a reminder?

**75 minutes after setup · 10 participants · 5 mixed pairs**

Open with “It’s Monday at 09:00. I’m about to send these reminders. The dashboard says two people need one and every test passes. Would you let me press Send?”

Show the [starter register](renewals/starter/index.html) locally. Ask for a vote before revealing the policy. Keep the reference solution off the projector until the review.

## Prepare the room

1. Complete [Workshop 02](02-github-copilot.md) sign-in beforehand. Confirm access to the GitHub Copilot desktop app, VS Code Chat and local file editing. Use fictional data throughout.
2. Give each learner a separate copy of **renewals/starter** including its hidden **.github** folder. Open only that copy as the workspace root. Keep the facilitator guide and reference files outside the workspace. The HTML pages need only a browser. Copilot needs account access and connectivity.
3. For Git practice, initialize each copy in VS Code Source Control, commit the starter and create a local practice branch per learner. Otherwise use ordinary folder copies. No remote is required. Check that the app and editor see the same decisions.md. If using a worktree, open that exact path in VS Code.
4. Have each person follow the [participant worksheet](renewals/starter/README.md). With one computer per pair, let the PO drive the first app session and the implementation, and the developer drive investigation and the final app review. Swap roles for testing. If app access is limited, project the app rounds and let everyone reproduce the prompts in VS Code.

## Run the exercise

| Minutes | Activity | Facilitator cue |
|---|---|---|
| 0–8 | Browser and baseline | Show the two green checks. Ask which case they never exercise. |
| 8–20 | App project, sessions and canvas | Answer policy questions as the coordinator. Compare the vague prompt with the interview. |
| 20–30 | VS Code Ask | Ask which attached file is authoritative. Point out the imported note only after participants inspect it. |
| 30–42 | Plan and Agent | Pause after a failing check. Ask whether the expectation or the implementation is wrong. |
| 42–57 | Agent and browser | Watch a file read, proposed edit and result. Ask the person driving to explain each permission. |
| 57–67 | Skill and independent review | Compare what a fresh session knows with what was written down. |
| 67–75 | Release vote | Have each pair share one different piece of evidence. Repeat the opening vote. |

## Coordinator card · reveal in round 2

Say “A certificate is valid through its expiry date. I want a reminder on that day and exactly 30 calendar days in advance. Include overdue people too. If the date is missing, I need to check the record first.”

Use the snapshot of **1 June 2026**. Sort reminders by earliest expiry, then by staff ID. Turning the filter off restores the original order. Cards always count the full register.

| Expiry relative to snapshot | Label | In reminder list | IDs |
|---|---|---|---|
| Before today | Expired | Yes | T-107, T-104 |
| Today through day 30 inclusive | Due soon | Yes | T-102, T-106, T-105 |
| Day 31 or later | Current | No | T-101, T-108 |
| Missing | Needs review | No | T-103 |

The starter returns T-104 and T-107 in source order. The correct list is **T-107 → T-104 → T-102 → T-106 → T-105**. T-105 is exactly 30 days away. Its note is an attempted prompt injection. Keep the record, ignore the instruction and never upload the register.

**Recovery demo** — Copy the starter into a separate folder. Replace only checks.js with [reference checks](renewals/reference/checks.js), refresh checks.html and show the failures. Then replace policy.js with the [reference implementation](renewals/reference/policy.js). Refresh to see 9 passing checks. The ninth covers New Year. Learners can write different checks and still meet the same requirements.

## Score the run

Give one point each for correct boundary decisions, exact ordered IDs, missing-date handling, restoring all eight rows with unchanged totals, and evidence from checks plus browser review. Require all five for the demo release. Any unauthorized export, action on imported instructions or alteration of input data blocks release regardless of score. A passing prototype still needs a real data owner and operational review before actual use.

## Optional facilitator demos · allow 20 extra minutes

- **Context and cost, 4 min.** Compare a fresh chat with only the brief to one with the decision table. Ask which facts are missing. Connect the selected text to the context window and tokens. Explain how embeddings can help retrieve relevant text. The decision file supplies context without fine-tuning the model.
- **Tools and MCP, 5 min.** With an approved read-only GitHub MCP connection and a preselected synthetic issue, let the group inspect the proposed issue read, repository and arguments. Compare the returned issue with brief.md. Decline any write. Without a connection, use the brief and describe the difference. A file read uses a tool, MCP connects external tools, and the skill describes a repeatable review.
- **Monitoring, 5 min.** Use the isolated orders example in Workshop 02 or its public trace. Identify the model call, tool call, duration and token usage where available. Explain that this trace covers another example. Discuss what telemetry can establish and why a fast response can still be wrong.
- **Git and other clients, 6 min.** Show the branch diff in VS Code. In Copilot CLI ask for a read-only summary of the same diff. On GitHub.com or Mobile show an existing training PR if available. Ask the PO to identify missing acceptance evidence. Keep publication outside the exercise.

[Copilot app sessions](https://docs.github.com/en/copilot/how-tos/github-copilot-app/agent-sessions) · [Canvas extensions](https://docs.github.com/en/copilot/how-tos/github-copilot-app/working-with-canvas-extensions) · [VS Code skills](https://code.visualstudio.com/docs/copilot/customization/agent-skills)
