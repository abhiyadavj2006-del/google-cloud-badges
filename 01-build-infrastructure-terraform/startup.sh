#!/bin/bash
# Startup script for the Terraform-provisioned instance: install Apache
# and serve a simple page.
apt-get update
apt-get install -y apache2
systemctl start apache2
systemctl enable apache2
echo "Hello from Terraform on Google Cloud" > /var/www/html/index.html
