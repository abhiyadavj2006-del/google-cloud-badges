# Google Cloud Fundamentals: Core Infrastructure

## Core concepts

- **Project** — the base unit: owns resources, billing and IAM.
- **Region** — a geographic area (e.g. us-central1); **zone** — a single
  deployment area inside a region (e.g. us-central1-a).
- **Resource hierarchy:** Organization > Folder > Project > Resource.

## Compute services

| Service | Use it for |
| --- | --- |
| Compute Engine | Virtual machines you manage |
| Google Kubernetes Engine | Container orchestration |
| App Engine | Platform-as-a-service apps |
| Cloud Run | Serverless containers |
| Cloud Functions | Serverless event-driven code |

## Storage services

| Service | Use it for |
| --- | --- |
| Cloud Storage | Object storage (blobs, static assets) |
| Persistent Disk | Block storage for VMs |
| Cloud SQL | Managed MySQL / PostgreSQL |
| Firestore / Bigtable | NoSQL data |
| BigQuery | Data warehouse and analytics |

## Handy commands

```bash
gcloud projects list
gcloud compute instances list
gsutil ls
bq ls
gcloud services list --enabled
```
