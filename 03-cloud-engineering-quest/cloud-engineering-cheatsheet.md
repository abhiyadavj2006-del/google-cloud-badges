# Cloud Engineering — quest cheat sheet

## IAM

```bash
# List the project's IAM policy
gcloud projects get-iam-policy $PROJECT_ID

# Grant a role to a member
gcloud projects add-iam-policy-binding $PROJECT_ID \
  --member="user:teammate@example.com" \
  --role="roles/compute.viewer"

# Create a service account
gcloud iam service-accounts create my-sa --display-name="My service account"
```

## Networking

```bash
gcloud compute networks create mynetwork --subnet-mode=custom
gcloud compute firewall-rules create allow-ssh --network=mynetwork --allow=tcp:22
```

## Compute Engine

```bash
gcloud compute instances create my-vm --zone=us-central1-a \
  --machine-type=e2-micro --image-family=debian-12 --image-project=debian-cloud
```

## Kubernetes Engine

```bash
gcloud container clusters create my-cluster --zone=us-central1-a --num-nodes=2
gcloud container clusters get-credentials my-cluster --zone=us-central1-a
kubectl create deployment hello --image=gcr.io/google-samples/hello-app:1.0
kubectl expose deployment hello --type=LoadBalancer --port=8080
kubectl get service hello
```
