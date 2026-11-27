#!/bin/bash
# Served by every instance in the managed instance group.
apt-get update
apt-get install -y apache2
systemctl start apache2
systemctl enable apache2
HOSTNAME=$(hostname)
echo "Hello from $HOSTNAME — served behind a Google Cloud load balancer" > /var/www/html/index.html
