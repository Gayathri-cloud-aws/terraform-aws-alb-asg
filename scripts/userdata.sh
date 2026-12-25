#!/bin/bash
set -euo pipefail

exec > /var/log/userdata.log 2>&1

echo "Starting automated deployment"

# Install required packages
dnf install -y nginx amazon-cloudwatch-agent

# Retrieve instance metadata using IMDSv2
TOKEN=$(curl -fsS -X PUT \
  "http://169.254.169.254/latest/api/token" \
  -H "X-aws-ec2-metadata-token-ttl-seconds: 21600")

INSTANCE_ID=$(curl -fsS \
  -H "X-aws-ec2-metadata-token: $TOKEN" \
  http://169.254.169.254/latest/meta-data/instance-id)

AZ=$(curl -fsS \
  -H "X-aws-ec2-metadata-token: $TOKEN" \
  http://169.254.169.254/latest/meta-data/placement/availability-zone)

# Deploy application
cat > /usr/share/nginx/html/index.html <<EOF
<!DOCTYPE html>
<html>
<head>
<title>CloudOps DevOps Project 04</title>
<style>
body {
  background: #0f172a;
  color: white;
  font-family: Arial, sans-serif;
  text-align: center;
  padding: 60px;
}
.container {
  background: #1e293b;
  padding: 40px;
  border-radius: 15px;
}
h1 { color: #38bdf8; }
.success { color: #4ade80; }
</style>
</head>
<body>
<div class="container">
<h1>CloudOps DevOps Project 04</h1>
<h2>Highly Available AWS Application</h2>
<p>Instance ID: $INSTANCE_ID</p>
<p>Availability Zone: $AZ</p>
<p>Web Server: Nginx</p>
<p>Infrastructure: Terraform</p>
<p>Application Load Balancer + Auto Scaling</p>
<h2 class="success">Deployment Successful</h2>
<p>Developed by Gayathri P.</p>
</div>
</body>
</html>
EOF

# Create health check endpoint
echo "healthy" > /usr/share/nginx/html/health

# Validate and start Nginx
nginx -t
systemctl enable --now nginx

# Verify application health
curl --fail --silent --show-error \
  http://localhost/health

echo "Deployment completed: $(date)"