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
2. On macOS, use the device-wide Copilot policy at `/Library/Application Support/GitHubCopilot/managed-settings.json`. From Terminal, create the directory if needed and open the file with administrator access.

   ```bash
   sudo mkdir -p "/Library/Application Support/GitHubCopilot"
   sudoedit "/Library/Application Support/GitHubCopilot/managed-settings.json"
   ```

   If the file exists, preserve its other settings and review any existing `telemetry` configuration before merging this example. If your organization manages Copilot telemetry, check with your administrator before changing its destination.

   ```json
   {
     "telemetry": {
       "enabled": true,
       "endpoint": "https://cloud.langfuse.com/api/public/otel",
       "protocol": "http/protobuf",
       "headers": {
         "Authorization": "Bearer YOUR_LANGFUSE_SECRET_KEY",
         "langfuse-project-id": "YOUR_LANGFUSE_PROJECT_ID",
         "x-langfuse-ingestion-version": "4"
       },
       "captureContent": true
     }
   }
   ```

   - Replace `YOUR_LANGFUSE_SECRET_KEY` with the `sk-lf-…` key, keeping the `Bearer` prefix. Replace `YOUR_LANGFUSE_PROJECT_ID` with the project ID from step 1. Keep the ingestion version set to `"4"`.
   - `enabled` turns on export. `endpoint` is the OTLP endpoint for Langfuse Cloud EU, and `protocol` selects HTTP with Protocol Buffers.
   - `captureContent` includes prompts, responses, and tool content in the trace. Use synthetic workshop data. Set it to `false` for the demo if you only want metadata such as timing and token counts.
   - Keep the policy file out of Git. The file should be owned by `root`, readable by the intended Copilot users, and writable only by its owner.

3. Fully quit and reopen VS Code, then start a local session using the **Copilot** agent harness. In a scratch folder, create `orders.py` with the following sample function.

   ```python
   def total_quantity(orders):
       return sum(order["quantity"] for order in orders)
   ```

   Ask Copilot to read `orders.py` with its file-reading tool and explain what the function returns for an empty list. Ask it to skip shell commands and file changes. To verify the same policy in Copilot CLI or the GitHub Copilot desktop app, restart that client, start a local session, and send a distinct test prompt.
4. Open **Tracing** in the Langfuse project. Find the new trace by time and expand the model call and any file-read span. Check the model call for duration, token counts, and **Input** and **Output**. If no trace appears, check the project region, credentials, session target, and whether a higher-priority policy controls the telemetry destination.
5. After the demo, remove the telemetry settings you added or restore the previous telemetry configuration. Restart the clients and revoke the demo-only key when you no longer need it.

- [Deploy file-based Copilot managed settings](https://docs.github.com/en/copilot/how-tos/administer-copilot/manage-for-enterprise/use-managed-settings/deploy-managed-settings#deploying-file-based-settings)
- [VS Code agent monitoring settings](https://code.visualstudio.com/docs/agents/guides/monitoring-agents)
- [Langfuse OpenTelemetry authentication](https://langfuse.com/integrations/native/opentelemetry)
- [Public example trace](https://cloud.langfuse.com/project/cmpy5u3fb06o5ad0j04xohhmz/traces/3c52df03622a6327ea8893f465bebbe1?observation=3e4ecedc1e42b364&timestamp=2026-06-15T09%3A09%3A54.208Z)
