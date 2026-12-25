# Workshop 02 · GitHub Copilot

Use the [GitHub Copilot slides](../presentations/GitHub-Copilot.pptx) as a reference. If you completed [Workshop 01](01-git-dundamentals.md), keep your practice worktree available for the exercises.

## 1. Install VS Code and GitHub Copilot · 10 minutes

**Goal** — Open GitHub Copilot Chat in VS Code and get a response using the GitHub account you will use for the workshop.

### Install Visual Studio Code

1. Open the [VS Code download page](https://code.visualstudio.com/download) and select the download for your operating system.
2. Install and launch **Visual Studio Code**.

| Operating system | Installation |
|---|---|
| Windows | Run the **User Installer** for your system and follow the setup wizard. |
| macOS | Open the downloaded disk image and drag **Visual Studio Code** into **Applications**. Launch it from there. |
| Linux | Download and install the package for your distribution, such as a `.deb` for Debian or Ubuntu or an `.rpm` for Fedora. |

If VS Code is already installed, update it to the latest version available to you.

### Enable GitHub Copilot and sign in

GitHub Copilot Chat comes built into VS Code 1.116 and later. It provides chat, inline suggestions, and agents. If your version is older, update VS Code before starting the workshop.

1. Open **Chat** in VS Code and select **Sign In**. You can also choose **Sign in to use GitHub Copilot** from the **Accounts** menu.
2. In your browser, sign in with the GitHub account that has Copilot access for this workshop. Approve access and return to VS Code.
3. If Chat is missing, open **Extensions**, search for `@builtin copilot`, and check that **GitHub Copilot Chat** is enabled.

### Verify your setup

Open **Chat** and send this prompt.

> What does `git status --short` show? Explain it without running any commands.

**Check** — Copilot replies that the command gives a compact list of changed and untracked files. Once you get a reply, open your practice worktree with **File → Open Folder** if you have it available.

If you see a sign-in or access error, check the active account in **Accounts** and confirm that it has Copilot access. If your organization manages access, ask the workshop facilitator to help verify your account and policy settings.

### References

- [Set up GitHub Copilot in VS Code](https://code.visualstudio.com/docs/setup/copilot)
- [VS Code 1.116 release notes](https://code.visualstudio.com/updates/v1_116)

## 2. Monitor a Copilot session with Langfuse

1. In [Langfuse Cloud EU](https://cloud.langfuse.com), create a demo project. Copy its project ID and create a secret key under **Settings → API Keys**.
2. From the repository root on macOS or Linux, run:

   ```bash
   bash workshops/launch-copilot-langfuse.sh
   ```

   Enter the project ID and secret key in your terminal. The launcher passes the key to the isolated VS Code process through `OTEL_EXPORTER_OTLP_HEADERS` and keeps it out of the repository and VS Code settings. The demo window exports OpenTelemetry traces over HTTP to `https://cloud.langfuse.com/api/public/otel`. Prompt, response and identity capture are off in the demo configuration. Organization-managed settings can override the local settings.
3. In the new VS Code window, sign in to GitHub Copilot and start a local **Copilot** session. Ask it to read `orders.py` and explain what the function returns for an empty list. Ask it to use the file-reading tool and skip shell commands or file changes.
4. Open **Tracing** in the Langfuse project. Find the new trace by time and expand it to show the model call and any file-read span. Compare their durations and check the model call for token counts. If no trace appears, check the project region, credentials, the session target, and whether organization policy controls the telemetry destination.
5. Close the demo VS Code instance when finished. Revoke the demo-only key in Langfuse when you no longer need it.

- [VS Code agent monitoring settings](https://code.visualstudio.com/docs/agents/guides/monitoring-agents)
- [Langfuse OpenTelemetry authentication](https://langfuse.com/integrations/native/opentelemetry)
- [Public example trace](https://cloud.langfuse.com/project/cmpy5u3fb06o5ad0j04xohhmz/traces/3c52df03622a6327ea8893f465bebbe1?observation=3e4ecedc1e42b364&timestamp=2026-06-15T09%3A09%3A54.208Z)
