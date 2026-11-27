# Migrate MySQL to Cloud SQL — steps

## Option A: Database Migration Service (the lab's method)

```bash
# 1. Create the Cloud SQL destination instance
gcloud sql instances create migration-target \
  --database-version=MYSQL_8_0 \
  --tier=db-n1-standard-1 \
  --region=us-central1

# 2. Create a connection profile for the source MySQL server
gcloud database-migration connection-profiles create mysql source-profile \
  --region=us-central1 \
  --host=SOURCE_HOST --port=3306 \
  --username=root --password=YOUR_SOURCE_PASSWORD

# 3. Create the migration job and start it
gcloud database-migration migration-jobs create migration-job \
  --region=us-central1 \
  --source=source-profile \
  --destination=migration-target \
  --type=ONE_TIME

gcloud database-migration migration-jobs start migration-job \
  --region=us-central1
```

## Option B: mysqldump (simple, for small databases)

```bash
# Dump from the source
mysqldump -h SOURCE_HOST -u root -p shop > shop-dump.sql

# Load into Cloud SQL (via the proxy or authorized network)
gcloud sql import sql migration-target shop-dump.sql \
  --database=shop
```

## Validate after migration

```bash
# Compare row counts on source and target
gcloud sql connect migration-target --user=root --quiet
# mysql> SELECT COUNT(*) FROM shop.orders;
```
