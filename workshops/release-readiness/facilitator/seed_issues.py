"""Preview synthetic issues, or publish them to an explicitly selected training repository."""
import argparse
import csv
import json
from pathlib import Path
import re
import subprocess

parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("--publish", metavar="OWNER/REPO", help="Create missing issues via authenticated GitHub CLI")
repo = parser.parse_args().publish
if repo and not re.fullmatch(r"[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+", repo):
    parser.error("Provide a GitHub owner and repository name")

def gh(*args):
    return subprocess.check_output(["gh", "issue", *args, "--repo", repo], text=True).strip()

with Path(__file__).with_name("issues-rc1.csv").open(encoding="utf-8", newline="") as stream:
    issues = list(csv.DictReader(stream))

existing = {}
if repo:
    result = json.loads(gh("list", "--state", "all", "--limit", "1000", "--json", "title,url,state"))
    if len(result) >= 1000:
        parser.error("Use a dedicated small workshop repository")
    existing = {item["title"]: item for item in result}

for issue in issues:
    title = f"[LedgerLane {issue['id']}] {issue['title']}"
    lines = ["Synthetic workshop defect", ""]
    for key in ("affected_release", "severity", "owner", "board_decision", "workaround", "target_fix"):
        lines.append(f"- **{key.replace('_', ' ').capitalize()}** — {issue[key]}")
    body = "\n".join(lines) + "\n\n" + issue["description"]
    if not repo:
        print(issue["state"], title, body, sep="\n", end="\n\n")
    elif title in existing:
        item = existing[title]
        print("Skipped existing", item["url"], item["state"], "expected", issue["state"])
    else:
        url = gh("create", "--title", title, "--body", body)
        print(issue["id"], url, flush=True)
        if issue["state"] == "CLOSED":
            gh("close", url)
