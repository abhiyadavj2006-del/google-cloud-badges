#!/bin/bash
# The Basics of Google Cloud Compute — recreated lab commands.
set -euo pipefail

PROJECT_ID="${PROJECT_ID:-my-project}"
ZONE="us-central1-a"

# 1. Create a VM
gcloud compute instances create my-vm \
  --project="$PROJECT_ID" \
  --zone="$ZONE" \
  --machine-type=e2-micro \
  --image-family=debian-12 \
  --image-project=debian-cloud \
  --tags=http-server

# 2. Create a persistent disk and attach it
gcloud compute disks create my-disk \
  --project="$PROJECT_ID" \
  --zone="$ZONE" \
  --size=10GB \
  --type=pd-standard

gcloud compute instances attach-disk my-vm \
  --project="$PROJECT_ID" \
  --zone="$ZONE" \
  --disk=my-disk

# 3. SSH in, format + mount the disk, install a web server
#    (run these inside the VM)
cat <<'EOF'
sudo mkfs.ext4 -m 0 -E lazy_itable_init=0,lazy_journal_init=0,discard /dev/sdb
sudo mkdir -p /mnt/disks/my-disk
sudo mount -o discard,defaults /dev/sdb /mnt/disks/my-disk
sudo apt-get update && sudo apt-get install -y apache2
sudo systemctl start apache2
echo "Hello from my first Compute Engine VM" | sudo tee /var/www/html/index.html
EOF

# 4. Allow HTTP traffic to the VM
gcloud compute firewall-rules create allow-http \
  --project="$PROJECT_ID" \
  --allow=tcp:80 \
  --target-tags=http-server \
  --description="Allow HTTP traffic"

echo "Open http://$(gcloud compute instances describe my-vm --project=$PROJECT_ID --zone=$ZONE --format='value(networkInterfaces[0].accessConfigs[0].natIP)')"
