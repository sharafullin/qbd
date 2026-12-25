#!/usr/bin/env bash
set -euo pipefail

if ! command -v code >/dev/null 2>&1; then
    printf '%s\n' 'Install the VS Code code command before running this demo.' >&2
    exit 1
fi

read -r -p 'EU Langfuse project ID: ' project_id
read -r -s -p 'Langfuse secret key: ' secret_key
printf '\n'
if [[ ! "$project_id" =~ ^[[:alnum:]_-]+$ || ! "$secret_key" =~ ^sk-lf-[[:alnum:]_-]+$ ]]; then
    printf '%s\n' 'Enter your project ID and its sk-lf- secret key.' >&2
    exit 1
fi

umask 077
demo_dir=$(mktemp -d "${TMPDIR:-/tmp}/copilot-langfuse.XXXXXX")
mkdir -p "$demo_dir/vscode/User" "$demo_dir/sample"
cat > "$demo_dir/vscode/User/settings.json" <<'JSON'
{
  "chat.agentHost.otel.enabled": true,
  "chat.agentHost.otel.exporterType": "otlp-http",
  "chat.agentHost.otel.otlpEndpoint": "https://cloud.langfuse.com/api/public/otel",
  "chat.agentHost.otel.captureContent": false,
  "github.copilot.chat.otel.enabled": true,
  "github.copilot.chat.otel.exporterType": "otlp-http",
  "github.copilot.chat.otel.otlpEndpoint": "https://cloud.langfuse.com/api/public/otel",
  "github.copilot.chat.otel.captureContent": false,
  "github.copilot.chat.otel.captureIdentity": false
}
JSON

cat > "$demo_dir/sample/orders.py" <<'PY'
def total_quantity(orders):
    return sum(order["quantity"] for order in orders)
PY

# Give this instance a clean exporter configuration and keep credentials out of its settings.
while IFS= read -r name; do
    case "$name" in
        OTEL_* | COPILOT_OTEL_*) unset "$name" ;;
    esac
done < <(compgen -e)
export OTEL_EXPORTER_OTLP_HEADERS="Authorization=Bearer $secret_key,langfuse-project-id=$project_id,x-langfuse-ingestion-version=4"
unset secret_key

printf 'Opening VS Code with a synthetic workspace at %s\n' "$demo_dir/sample"
exec code --new-window --user-data-dir "$demo_dir/vscode" "$demo_dir/sample"
