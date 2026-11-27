output "instance_name" {
  description = "Name of the created Compute Engine instance"
  value       = google_compute_instance.vm_instance.name
}

output "instance_external_ip" {
  description = "External IP of the created instance"
  value       = google_compute_instance.vm_instance.network_interface[0].access_config[0].nat_ip
}

output "network_name" {
  description = "Name of the created VPC network"
  value       = google_compute_network.vpc_network.name
}
