#!/bin/bash
set -euxo pipefail

# Install Apache (curl-minimal is already available)
dnf install -y httpd

# Retrieve EC2 metadata using IMDSv2
TOKEN=$(curl --fail --silent --show-error --retry 5 \
  -X PUT \
  "http://169.254.169.254/latest/api/token" \
  -H "X-aws-ec2-metadata-token-ttl-seconds: 21600")

INSTANCE_ID=$(curl --fail --silent --show-error \
  -H "X-aws-ec2-metadata-token: $TOKEN" \
  http://169.254.169.254/latest/meta-data/instance-id)

AZ=$(curl --fail --silent --show-error \
  -H "X-aws-ec2-metadata-token: $TOKEN" \
  http://169.254.169.254/latest/meta-data/placement/availability-zone)

# Create webpage
cat > /var/www/html/index.html <<EOF
<html>
<head>
  <title>Multi-AZ Application</title>
</head>
<body>
  <h1>Application Running Successfully!</h1>
  <h2>Instance ID: $INSTANCE_ID</h2>
  <h2>Availability Zone: $AZ</h2>
</body>
</html>
EOF

# Start Apache
systemctl enable --now httpd

# Verify website
curl --fail http://localhost/
