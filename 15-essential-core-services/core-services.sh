#!/bin/bash
# Essential Google Cloud Infrastructure: Core Services — recreated lab commands.
set -euo pipefail

PROJECT_ID="${PROJECT_ID:-my-project}"
REGION="us-central1"
ZONE="us-central1-a"

# --- Compute Engine: create a VM ---
gcloud compute instances create core-vm \
  --project="$PROJECT_ID" --zone="$ZONE" \
  --machine-type=e2-micro \
  --image-family=debian-12 --image-project=debian-cloud

# --- Cloud Storage: create a bucket and upload a file ---
gsutil mb -p "$PROJECT_ID" -l "$REGION" "gs://$PROJECT_ID-core-bucket"
echo "hello cloud storage" > hello.txt
gsutil cp hello.txt "gs://$PROJECT_ID-core-bucket/"

# --- Cloud KMS: create a key ring and a key (encryption at rest) ---
gcloud kms keyrings create core-keyring \
  --project="$PROJECT_ID" --location="$REGION"

gcloud kms keys create core-key \
  --project="$PROJECT_ID" \
  --location="$REGION" --keyring=core-keyring \
  --purpose=encryption

# --- IAM: check who can do what ---
gcloud projects get-iam-policy "$PROJECT_ID" \
  --format="table(bindings.role, bindings.members)"

# --- Quotas: view Compute Engine CPU quota in the region ---
gcloud compute regions describe "$REGION" \
  --project="$PROJECT_ID" \
  --format="yaml(quotas)"

echo "Core services provisioned: VM, bucket, KMS key, IAM reviewed, quotas checked."
