# Observability in Google Cloud — logging + a custom metric.
#
# Requires: pip install google-cloud-logging google-cloud-monitoring
# Runs against your own project; no credentials are stored here — the
# client libraries use Application Default Credentials (gcloud auth).


import os
import time

from google.cloud import logging as cloud_logging
from google.cloud import monitoring_v3
from google.protobuf.timestamp_pb2 import Timestamp

PROJECT_ID = os.environ.get("GOOGLE_CLOUD_PROJECT", "my-project")


def write_log() -> None:
    '''Send a structured log entry to Cloud Logging.'''
    client = cloud_logging.Client(project=PROJECT_ID)
    logger = client.logger("observability-demo")
    logger.log_struct(
        {
            "message": "Checkout request completed",
            "latency_ms": 142,
            "status": "ok",
        },
        severity="INFO",
    )
    print("Log entry written to Cloud Logging.")


def write_custom_metric(value: float) -> None:
    '''Write a point to a custom metric in Cloud Monitoring.'''
    client = monitoring_v3.MetricServiceClient()
    project_name = f"projects/{PROJECT_ID}"

    series = monitoring_v3.TimeSeries()
    series.metric.type = "custom.googleapis.com/checkout_latency_ms"
    series.resource.type = "global"
    series.resource.labels["project_id"] = PROJECT_ID

    point = monitoring_v3.Point()
    point.value.double_value = value
    point.interval.end_time.CopyFrom(Timestamp(seconds=int(time.time())))
    series.points.append(point)

    client.create_time_series(name=project_name, time_series=[series])
    print(f"Custom metric point written: checkout_latency_ms={value}")


if __name__ == "__main__":
    write_log()
    write_custom_metric(142.0)
