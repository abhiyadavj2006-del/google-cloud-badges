# Essential Google Cloud Infrastructure: Foundation

## Cloud Shell basics

- Cloud Shell is a browser-based terminal with `gcloud`, `kubectl` and
  Terraform pre-installed, tied to your project.
- Set the project once: `gcloud config set project PROJECT_ID`
- Check what is configured: `gcloud config list`

## The cloud architect's approach

1. Understand the requirements (users, data, scale, budget).
2. Pick services, not servers — managed services first.
3. Design for failure: multiple zones, health checks, autoscaling.
4. Secure by default: least-privilege IAM, private networks where possible.

## VPC networking commands

```bash
# List networks and subnets
gcloud compute networks list
gcloud compute networks subnets list --network=default

# Create a custom-mode VPC and a subnet
gcloud compute networks create foundation-vpc --subnet-mode=custom
gcloud compute networks subnets create foundation-subnet \
  --network=foundation-vpc --region=us-central1 --range=10.0.0.0/24

# Firewall rule: allow SSH from anywhere, internal traffic within the VPC
gcloud compute firewall-rules create foundation-allow-ssh \
  --network=foundation-vpc --allow=tcp:22 --source-ranges=0.0.0.0/0
gcloud compute firewall-rules create foundation-allow-internal \
  --network=foundation-vpc --allow=tcp,udp,icmp --source-ranges=10.0.0.0/24
```

## Resource hierarchy (top to bottom)

Organization > Folder > Project > Resource. IAM policies can be set at
any level and are inherited downwards.
