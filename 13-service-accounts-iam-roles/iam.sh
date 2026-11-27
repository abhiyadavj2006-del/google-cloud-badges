#!/bin/bash
# Configure Service Accounts and IAM Roles — recreated lab commands.
set -euo pipefail

PROJECT_ID="${PROJECT_ID:-my-project}"
SA_NAME="lab-service-account"
SA_EMAIL="$SA_NAME@$PROJECT_ID.iam.gserviceaccount.com"

# 1. Create a service account
gcloud iam service-accounts create "$SA_NAME" \
  --project="$PROJECT_ID" \
  --display-name="Lab service account"

# 2. Create a custom role (least privilege: read-only on Compute Engine)
cat > custom-role.yaml <<'EOF'
title: "Lab Compute Viewer"
description: "Read-only access to Compute Engine resources"
stage: "GA"
includedPermissions:
- compute.instances.get
- compute.instances.list
- compute.zones.get
- compute.zones.list
EOF

gcloud iam roles create labComputeViewer \
  --project="$PROJECT_ID" \
  --file=custom-role.yaml

# 3. Bind the custom role to the service account
gcloud projects add-iam-policy-binding "$PROJECT_ID" \
  --member="serviceAccount:$SA_EMAIL" \
  --role="projects/$PROJECT_ID/roles/labComputeViewer"

# 4. Test: list VMs while impersonating the service account
#    (needs the Service Account Token Creator role on the SA for your user)
gcloud compute instances list \
  --project="$PROJECT_ID" \
  --impersonate-service-account="$SA_EMAIL" \
  --limit=5

# 5. Key guidance: create a key ONLY if a workload needs one, download it
#    once, store it in a secret manager, and NEVER commit it to git:
#    gcloud iam service-accounts keys create key.json \
#      --iam-account="$SA_EMAIL"

echo "Service account $SA_EMAIL now holds the custom labComputeViewer role."
