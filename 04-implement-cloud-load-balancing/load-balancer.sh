#!/bin/bash
# Implementing Cloud Load Balancing — recreated lab commands.
set -euo pipefail

PROJECT_ID="${PROJECT_ID:-my-project}"
REGION="us-central1"
ZONE="us-central1-a"

# Instance template using the startup script
gcloud compute instance-templates create web-server-template \
  --project="$PROJECT_ID" \
  --machine-type=e2-micro \
  --image-family=debian-12 --image-project=debian-cloud \
  --metadata-from-file=startup-script=startup-script.sh \
  --tags=web-server

# Managed instance group of 2 instances
gcloud compute instance-groups managed create web-server-group \
  --project="$PROJECT_ID" \
  --base-instance-name=web-server \
  --size=2 \
  --template=web-server-template \
  --zone="$ZONE"

# Firewall rule so the load balancer can reach the instances
gcloud compute firewall-rules create www-rule \
  --project="$PROJECT_ID" \
  --allow=tcp:80 \
  --target-tags=web-server

# --- Network (TCP) load balancer ---
gcloud compute addresses create network-lb-ip \
  --project="$PROJECT_ID" --region="$REGION"

gcloud compute target-pools create www-pool \
  --project="$PROJECT_ID" --region="$REGION"

# --- HTTP(S) load balancer ---
gcloud compute instance-groups managed set-named-ports web-server-group \
  --project="$PROJECT_ID" --zone="$ZONE" \
  --named-ports=http:80

gcloud compute health-checks create http http-basic-check \
  --project="$PROJECT_ID" --port=80

gcloud compute backend-services create web-backend-service \
  --project="$PROJECT_ID" \
  --protocol=HTTP --port-name=http \
  --health-checks=http-basic-check --global

gcloud compute backend-services add-backend web-backend-service \
  --project="$PROJECT_ID" \
  --instance-group=web-server-group \
  --instance-group-zone="$ZONE" --global

gcloud compute url-maps create web-map-http \
  --project="$PROJECT_ID" \
  --default-service=web-backend-service

gcloud compute target-http-proxies create http-lb-proxy \
  --project="$PROJECT_ID" --url-map=web-map-http

gcloud compute forwarding-rules create http-content-rule \
  --project="$PROJECT_ID" \
  --target-http-proxy=http-lb-proxy \
  --ports=80 --global

echo "HTTP load balancer forwarding rule created. Test the global IP:"
gcloud compute forwarding-rules describe http-content-rule --global --format="value(IPAddress)"
