#!/bin/bash
# Elastic Google Cloud Infrastructure — autoscaling MIG (recreated lab commands).
set -euo pipefail

PROJECT_ID="${PROJECT_ID:-my-project}"
ZONE="us-central1-a"

# Instance template
gcloud compute instance-templates create elastic-template \
  --project="$PROJECT_ID" \
  --machine-type=e2-micro \
  --image-family=debian-12 --image-project=debian-cloud \
  --metadata=startup-script='#!/bin/bash
apt-get update && apt-get install -y apache2
echo "Elastic infrastructure demo" > /var/www/html/index.html'

# Managed instance group
gcloud compute instance-groups managed create elastic-group \
  --project="$PROJECT_ID" \
  --base-instance-name=elastic \
  --size=2 \
  --template=elastic-template \
  --zone="$ZONE"

# Autoscaling: 2 to 5 instances, based on 60% CPU utilization
gcloud compute instance-groups managed set-autoscaling elastic-group \
  --project="$PROJECT_ID" --zone="$ZONE" \
  --max-num-replicas=5 \
  --min-num-replicas=2 \
  --target-cpu-utilization=0.60 \
  --cool-down-period=60s

gcloud compute instance-groups managed describe elastic-group \
  --project="$PROJECT_ID" --zone="$ZONE" \
  --format="yaml(autoscaler)"
