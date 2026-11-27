#!/bin/bash
# Getting Started with Google Kubernetes Engine — recreated lab commands.
set -euo pipefail

PROJECT_ID="${PROJECT_ID:-my-project}"
ZONE="us-central1-a"
CLUSTER="my-cluster"

# Create a GKE cluster (2 nodes)
gcloud container clusters create "$CLUSTER" \
  --project="$PROJECT_ID" \
  --zone="$ZONE" \
  --num-nodes=2

# Get credentials for kubectl
gcloud container clusters get-credentials "$CLUSTER" \
  --project="$PROJECT_ID" --zone="$ZONE"

# Deploy the sample app
kubectl apply -f deployment.yaml
kubectl apply -f service.yaml

# Watch the pods and the external IP
kubectl get pods
kubectl get service hello-server

# Scale up, then clean up when done
# kubectl scale deployment hello-server --replicas=5
# gcloud container clusters delete "$CLUSTER" --zone="$ZONE" --quiet
