# Healthcare Appointment Platform – AWS & Terraform

A simple healthcare demonstration website deployed on Amazon Web Services (AWS) using Terraform Infrastructure as Code (IaC).

This project demonstrates how to provision AWS networking infrastructure, deploy an EC2 instance, configure Apache, and host a static website.

## Project Overview

The objective of this project is to build and deploy a basic web application using AWS infrastructure provisioned entirely through Terraform.

**Key features:**
- AWS infrastructure provisioned using Terraform
- Custom VPC and public subnet
- Internet Gateway and public route table
- Security Group with restricted SSH access
- Amazon EC2 running Amazon Linux 2023
- Apache web server installation using EC2 User Data
- Static healthcare demonstration webpage

## Architecture Diagram

![AWS Architecture](diagrams/aws-architecture.png)

## AWS Infrastructure

| Component | Configuration |
|---|---|
| Cloud Provider | Amazon Web Services |
| Region | Frankfurt (`eu-central-1`) |
| VPC CIDR | `10.0.0.0/16` |
| Public Subnet | `10.0.1.0/24` |
| Internet Gateway | Enabled |
| Route Table | Public route (`0.0.0.0/0`) |
| EC2 Instance | `t3.micro` |
| Operating System | Amazon Linux 2023 |
| Web Server | Apache HTTP Server |
| Storage | 8 GB encrypted gp3 EBS |
| Infrastructure as Code | Terraform |

## Technologies Used

- AWS
- Terraform
- Amazon EC2
- Amazon VPC
- Linux
- Apache
- Git and GitHub
- HTML and CSS
- PowerShell

## Project Structure

```text
healthcare-aws-terraform/
│
├── diagrams/
│   └── aws-architecture.png
│
├── screenshots/
│   ├── 01-healthcare-website.png
│   ├── 02-ec2-instance.png
│   ├── 03-vpc.png
│   ├── 04-public-subnet.png
│   ├── 05-internet-gateway.png
│   └── 06-route-table.png
│
├── .gitattributes
├── .gitignore
├── .terraform.lock.hcl
├── README.md
├── main.tf
├── outputs.tf
├── provider.tf
├── user_data.sh
└── variables.tf
```

## Deployment Screenshots

### 1. Healthcare Website

![Healthcare Website](screenshots/01-healthcare-website.png)

### 2. EC2 Instance

![EC2 Instance](screenshots/02-ec2-instance.png)

### 3. VPC

![VPC](screenshots/03-vpc.png)

### 4. Public Subnet

![Public Subnet](screenshots/04-public-subnet.png)

### 5. Internet Gateway

![Internet Gateway](screenshots/05-internet-gateway.png)

### 6. Route Table

![Route Table](screenshots/06-route-table.png)

## Prerequisites

Before deploying this project, install:

- Terraform
- AWS CLI
- Git
- An AWS account with permissions to create the required resources

Configure AWS CLI credentials using:

```powershell
aws configure
```

Do not store AWS access keys or secrets inside Terraform files or GitHub.

## Deployment Instructions

### Step 1: Clone the repository

```powershell
git clone https://github.com/Fahari04/healthcare-aws-terraform.git

cd healthcare-aws-terraform
```

### Step 2: Configure SSH access

Find your public IP address:

```powershell
(Invoke-RestMethod -Uri "https://checkip.amazonaws.com").Trim()
```

Create a `terraform.tfvars` file in the project root:

```hcl
allowed_ssh_cidr = "YOUR_PUBLIC_IP/32"
```

Replace `YOUR_PUBLIC_IP` with your actual public IP address.

This restricts SSH access to your authorized IP.

### Step 3: Initialize Terraform

```powershell
terraform init
```

### Step 4: Format and validate

```powershell
terraform fmt -recursive

terraform validate
```

### Step 5: Review the deployment plan

```powershell
terraform plan
```

### Step 6: Deploy the infrastructure

```powershell
terraform apply
```

Review the plan and enter `yes` when prompted.

### Step 7: Access the website

Retrieve the website URL:

```powershell
terraform output healthcare_website_url
```

Open the returned URL in your browser.

## Terraform Outputs

The project provides the following outputs:

- VPC ID
- Public subnet ID
- EC2 instance ID
- EC2 public IP
- Healthcare website URL

## Cleanup

To avoid unnecessary AWS charges, destroy the infrastructure when it is no longer needed:

```powershell
terraform destroy
```

Review the destruction plan and enter `yes` when prompted.

**Note:** This removes the Terraform-managed AWS infrastructure. Your GitHub repository remains unchanged.

## Security Considerations

- SSH access is restricted to a specified public IP address.
- HTTP access is permitted through port 80.
- EC2 requires IMDSv2.
- The root EBS volume uses encryption.
- Terraform state files and local variable files are excluded from Git.
- AWS credentials must never be committed to the repository.

## Disclaimer

This is an educational portfolio project. The healthcare webpage is a static demonstration only. It does not provide medical services, process appointments, or store real patient information.

## Author

**Fahari**

GitHub: [@Fahari04](https://github.com/Fahari04)

Project Repository: [healthcare-aws-terraform](https://github.com/Fahari04/healthcare-aws-terraform)