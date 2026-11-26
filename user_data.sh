#!/bin/bash

# Update system packages
dnf update -y

# Install Apache web server
dnf install -y httpd

# Start and enable Apache
systemctl start httpd
systemctl enable httpd

# Create healthcare demonstration webpage
cat <<'EOF' > /var/www/html/index.html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Healthcare Appointment Platform</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            background: #f4f8fb;
            color: #333;
            text-align: center;
        }

        header {
            background: #087f8c;
            color: white;
            padding: 35px 20px;
        }

        .container {
            max-width: 750px;
            margin: 50px auto;
            padding: 30px;
            background: white;
            border-radius: 10px;
        }

        .status {
            color: #16834a;
            font-weight: bold;
        }

        footer {
            margin-top: 40px;
            color: #777;
        }
    </style>
</head>

<body>

<header>
    <h1>Healthcare Appointment Platform</h1>
    <p>AWS Infrastructure Demonstration</p>
</header>

<div class="container">
    <h2>Welcome to Healthcare Services</h2>

    <p>
        This is a demonstration healthcare webpage
        hosted on Amazon EC2.
    </p>

    <p class="status">
        Application Status: Running
    </p>

    <p>
        Infrastructure provisioned using Terraform.
    </p>

    <p>
        Cloud Platform: Amazon Web Services
    </p>
</div>

<footer>
    <p>Educational DevOps Portfolio Project</p>
</footer>

</body>
</html>
EOF
