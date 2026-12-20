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

### Install the GitHub Copilot extension and sign in

1. In VS Code, open **Extensions** from the left sidebar.
2. Search for `@id:GitHub.copilot`. Select **GitHub Copilot** by **GitHub** and click **Install**. If it is already installed, check that it is enabled.
3. Check that **GitHub Copilot Chat** is also installed and enabled. If it is missing, search for `@id:GitHub.copilot-chat` and install the GitHub extension.
4. Open **Accounts** in VS Code and select **Sign in to use GitHub Copilot**. You can also open **Chat** and select **Sign In**.
5. In your browser, sign in with the GitHub account that has Copilot access for this workshop. Approve access and return to VS Code.

### Verify your setup

Open **Chat** and send this prompt.

> What does `git status --short` show? Explain it without running any commands.

**Check** — Copilot replies that the command gives a compact list of changed and untracked files. Once you get a reply, open your practice worktree with **File → Open Folder** if you have it available.

If you see a sign-in or access error, check the active account in **Accounts** and confirm that it has Copilot access. If your organization manages access, ask the workshop facilitator to help verify your account and policy settings.

### References

- [Set up GitHub Copilot in VS Code](https://code.visualstudio.com/docs/setup/copilot)
- [GitHub Copilot extension](https://marketplace.visualstudio.com/items?itemName=GitHub.copilot)
- [GitHub Copilot Chat extension](https://marketplace.visualstudio.com/items?itemName=GitHub.copilot-chat)
