#!/bin/bash
apt update
apt install -y apache2

TOKEN=$(curl -X PUT "http://169.254.169.254/latest/api/token" -H "X-aws-ec2-metadata-token-ttl-seconds: 21600")
server_ip=$(curl -H "X-aws-ec2-metadata-token: $TOKEN" -s http://169.254.169.254/latest/meta-data/local-ipv4)

cat <<EOF > /var/www/html/index.html
<!DOCTYPE html>
<html>
<head>
<title>Terraform</title>
</head>
<body>
<h1>Deployed from Terraform</h1>
<h3>SERVER IP: $server_ip</h3>
</body>
</html>
EOF

systemctl start apache2
systemctl enable apache2