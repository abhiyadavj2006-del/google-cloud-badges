# Elastic Google Cloud Infrastructure — the same autoscaling setup in Terraform.
# Equivalent to autoscaling.sh, written as code.

resource "google_compute_instance_template" "elastic" {
  name         = "elastic-template"
  machine_type = "e2-micro"

  disk {
    source_image = "debian-cloud/debian-12"
    auto_delete  = true
    boot         = true
  }

  network_interface {
    network = "default"
  }

  metadata_startup_script = <<-EOT
    #!/bin/bash
    apt-get update && apt-get install -y apache2
    echo "Elastic infrastructure demo" > /var/www/html/index.html
  EOT
}

resource "google_compute_instance_group_manager" "elastic" {
  name               = "elastic-group"
  base_instance_name = "elastic"
  zone               = var.zone
  target_size        = 2

  version {
    instance_template = google_compute_instance_template.elastic.id
  }
}

resource "google_compute_autoscaler" "elastic" {
  name   = "elastic-autoscaler"
  zone   = var.zone
  target = google_compute_instance_group_manager.elastic.id

  autoscaling_policy {
    max_replicas    = 5
    min_replicas    = 2
    cooldown_period = 60

    cpu_utilization {
      target = 0.6
    }
  }
}

variable "zone" {
  type    = string
  default = "us-central1-a"
}
