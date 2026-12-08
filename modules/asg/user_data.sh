#!/bin/bash
# Runs once when each instance boots.
set -euxo pipefail

# Web server + MySQL client (for testing the DB connection)
dnf install -y nginx mariadb105

# Read instance details from the metadata service (IMDSv2 needs a token)
TOKEN=$(curl -s -X PUT "http://169.254.169.254/latest/api/token" \
  -H "X-aws-ec2-metadata-token-ttl-seconds: 21600")
INSTANCE_ID=$(curl -s -H "X-aws-ec2-metadata-token: $TOKEN" \
  http://169.254.169.254/latest/meta-data/instance-id)
AZ=$(curl -s -H "X-aws-ec2-metadata-token: $TOKEN" \
  http://169.254.169.254/latest/meta-data/placement/availability-zone)

cat > /usr/share/nginx/html/index.html <<HTML
<!DOCTYPE html>
<html>
<head><title>3-Tier App on AWS</title>
<style>
  body { font-family: Arial, sans-serif; background:#0f172a; color:#e2e8f0;
         display:flex; justify-content:center; align-items:center; height:100vh; margin:0; }
  .card { background:#1e293b; padding:40px; border-radius:12px; text-align:center; }
  h1 { color:#38bdf8; } code { color:#facc15; font-size:1.2em; }
</style></head>
<body><div class="card">
  <h1>Highly Available 3-Tier App</h1>
  <p>Served by instance: <code>${INSTANCE_ID}</code></p>
  <p>Availability Zone: <code>${AZ}</code></p>
  <p>Refresh the page to see the load balancer switch instances.</p>
</div></body></html>
HTML

# Health check endpoint used by the ALB target group
echo "OK" > /usr/share/nginx/html/health

systemctl enable --now nginx
