#!/bin/bash
# Cloud Engineering quest — deploy script: VM + GKE cluster + sample app.
set -euo pipefail

PROJECT_ID="${PROJECT_ID:-my-project}"
ZONE="us-central1-a"

# 1. A Compute Engine VM
gcloud compute instances create quest-vm \
  --project="$PROJECT_ID" --zone="$ZONE" \
  --machine-type=e2-micro \
  --image-family=debian-12 --image-project=debian-cloud

# 2. A GKE cluster
gcloud container clusters create quest-cluster \
  --project="$PROJECT_ID" --zone="$ZONE" --num-nodes=2

gcloud container clusters get-credentials quest-cluster \
  --project="$PROJECT_ID" --zone="$ZONE"

# 3. Deploy the sample app and expose it
kubectl create deployment hello-server \
  --image=gcr.io/google-samples/hello-app:1.0
kubectl expose deployment hello-server \
  --type=LoadBalancer --port=8080
kubectl get service hello-server

echo "Done. Open the EXTERNAL-IP from the service output."
