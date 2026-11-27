#!/bin/bash
# Develop Your Google Cloud Network — recreated lab commands.
# Builds a custom VPC with two subnets, firewall rules and two VMs.
set -euo pipefail

PROJECT_ID="${PROJECT_ID:-my-project}"
REGION="us-central1"
ZONE="us-central1-a"

# Custom VPC network (no auto subnets)
gcloud compute networks create managementnet \
  --project="$PROJECT_ID" \
  --subnet-mode=custom

# Two subnets in different regions
gcloud compute networks subnets create managementsubnet-us \
  --project="$PROJECT_ID" \
  --network=managementnet \
  --region="$REGION" \
  --range=10.130.0.0/20

gcloud compute networks subnets create managementsubnet-eu \
  --project="$PROJECT_ID" \
  --network=managementnet \
  --region=europe-west1 \
  --range=10.132.0.0/20

# Firewall rules: internal traffic + SSH + ICMP
gcloud compute firewall-rules create managementnet-allow-internal \
  --project="$PROJECT_ID" \
  --network=managementnet \
  --allow=tcp,udp,icmp \
  --source-ranges=10.130.0.0/20,10.132.0.0/20

gcloud compute firewall-rules create managementnet-allow-ssh \
  --project="$PROJECT_ID" \
  --network=managementnet \
  --allow=tcp:22 \
  --source-ranges=0.0.0.0/0

# A VM in each subnet, then check connectivity between them
gcloud compute instances create managementnet-us-vm \
  --project="$PROJECT_ID" \
  --zone="$ZONE" \
  --machine-type=e2-micro \
  --subnet=managementsubnet-us \
  --image-family=debian-12 \
  --image-project=debian-cloud

gcloud compute instances create managementnet-eu-vm \
  --project="$PROJECT_ID" \
  --zone=europe-west1-b \
  --machine-type=e2-micro \
  --subnet=managementsubnet-eu \
  --image-family=debian-12 \
  --image-project=debian-cloud

echo "Network ready. SSH into managementnet-us-vm and ping the EU VM's internal IP."
