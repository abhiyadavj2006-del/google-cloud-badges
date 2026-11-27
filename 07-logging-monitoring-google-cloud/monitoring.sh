#!/bin/bash
# Logging and Monitoring in Google Cloud — recreated lab commands.
set -euo pipefail

PROJECT_ID="${PROJECT_ID:-my-project}"

# --- Log-based metric: count 5xx responses in the load balancer logs ---
gcloud logging metrics create error_count_5xx \
  --project="$PROJECT_ID" \
  --description="Count of HTTP 5xx responses" \
  --log-filter='resource.type="http_load_balancer" AND httpRequest.status>=500'

# --- Uptime check against a web service ---
gcloud monitoring uptime-checks create http my-uptime-check \
  --project="$PROJECT_ID" \
  --resource-type=uptime-url \
  --host=example.com \
  --path=/ \
  --port=80 \
  --check-interval=60s \
  --timeout=10s

# --- Sample Logs Explorer query (run in the console or via gcloud logging read) ---
# Show error-severity entries from the last hour:
#   gcloud logging read 'severity>=ERROR' --project="$PROJECT_ID" --limit=20 --freshness=1h
#   --format="table(timestamp, resource.type, textPayload)"

echo "Log-based metric and uptime check created. View them in Cloud Monitoring."
