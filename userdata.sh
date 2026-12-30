
#!/bin/bash

# Update packages and install Apache
apt-get update -y
apt-get install -y apache2 curl

# Retrieve EC2 instance ID using IMDSv2
TOKEN=$(curl -s -X PUT \
  "http://169.254.169.254/latest/api/token" \
  -H "X-aws-ec2-metadata-token-ttl-seconds: 21600")

INSTANCE_ID=$(curl -s \
  -H "X-aws-ec2-metadata-token: $TOKEN" \
  "http://169.254.169.254/latest/meta-data/instance-id")

# Create portfolio webpage
cat &lt;&lt;EOF > /var/www/html/index.html
&lt;!DOCTYPE html>
&lt;html lang="en">
&lt;head>
    &lt;meta charset="UTF-8">
    &lt;meta name="viewport" content="width=device-width, initial-scale=1.0">
    &lt;title>Terraform AWS Web Server&lt;/title>

    &lt;style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: Arial, sans-serif;
            background: linear-gradient(135deg, #0f172a, #172554);
            color: #f8fafc;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }

        .container {
            width: 100%;
            max-width: 650px;
            text-align: center;
            padding: 40px 25px;
            background: rgba(30, 41, 59, 0.85);
            border: 1px solid #334155;
            border-radius: 18px;
            box-shadow: 0 15px 40px rgba(0, 0, 0, 0.35);
        }

        .tag {
            display: inline-block;
            background: #1e3a8a;
            color: #bfdbfe;
            padding: 8px 16px;
            border-radius: 20px;
            font-size: 12px;
            letter-spacing: 1px;
            margin-bottom: 22px;
        }

        h1 {
            font-size: 32px;
            margin-bottom: 15px;
            color: #60a5fa;
        }

        .description {
            color: #cbd5e1;
            line-height: 1.7;
            margin-bottom: 28px;
        }

        .server-card {
            background: #0f172a;
            padding: 22px;
            border-radius: 12px;
            border: 1px solid #2563eb;
            margin-bottom: 25px;
        }

        .server-card h2 {
            font-size: 17px;
            margin-bottom: 12px;
            color: #93c5fd;
        }

        .instance-id {
            color: #e2e8f0;
            font-size: 14px;
            overflow-wrap: anywhere;
        }

        .status {
            display: inline-block;
            color: #86efac;
            background: #14532d;
            padding: 7px 14px;
            border-radius: 20px;
            font-size: 12px;
            margin-top: 15px;
        }

        footer {
            color: #94a3b8;
            font-size: 13px;
            line-height: 1.6;
        }

        @media (max-width: 480px) {
            h1 {
                font-size: 25px;
            }

            .container {
                padding: 30px 18px;
            }
        }
    &lt;/style>
&lt;/head>

&lt;body>
    &lt;div class="container">

        &lt;span class="tag">AWS + TERRAFORM PROJECT&lt;/span>

        &lt;h1>Cloud Infrastructure Deployment&lt;/h1>

        &lt;p class="description">
            Welcome to Dhananjay Khaire's Cloud &amp; DevOps project.
            This web server is deployed automatically using
            Terraform on Amazon Web Services.
        &lt;/p>

        &lt;div class="server-card">
            &lt;h2>EC2 SERVER 1&lt;/h2>

            &lt;p class="instance-id">
                Instance ID: $INSTANCE_ID
            &lt;/p>

            &lt;span class="status">
                ● Apache Web Server Running
            &lt;/span>
        &lt;/div>

        &lt;footer>
            Infrastructure as Code | AWS EC2 | Apache | Terraform
            &lt;br>
            Automated Cloud Deployment
        &lt;/footer>

    &lt;/div>
&lt;/body>
&lt;/html>
EOF

# Enable and start Apache
systemctl enable --now apache2
