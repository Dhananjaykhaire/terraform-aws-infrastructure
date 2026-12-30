# ☁️ Terraform AWS Infrastructure Deployment

<p align="center">
  <strong>Infrastructure as Code | AWS | Terraform | EC2 | Apache | Application Load Balancer</strong>
</p>

<p align="center">
  A hands-on DevOps project demonstrating automated AWS infrastructure provisioning using Terraform.
</p>

---

## 📌 Project Overview

This project demonstrates how to provision and manage AWS cloud infrastructure using **Terraform (Infrastructure as Code)**.

Instead of manually creating AWS resources through the AWS Management Console, Terraform configuration files are used to automate the deployment of networking components, EC2 instances, security groups, an S3 bucket, and an Application Load Balancer.

Two Ubuntu EC2 instances are configured with Apache web servers and custom HTML pages. An Application Load Balancer distributes incoming HTTP traffic between the two instances.

The infrastructure was successfully deployed, tested, and subsequently destroyed using Terraform to avoid unnecessary AWS charges.

## 🏗️ Architecture

```text
                   Internet
                      |
                      |
             Application Load
                 Balancer
                      |
              Target Group
               /          \
              /            \
       EC2 Instance 1    EC2 Instance 2
         Ubuntu             Ubuntu
         Apache             Apache
              \            /
               \          /
                AWS VPC
              10.0.0.0/16
                /      \
               /        \
        Public Subnet  Public Subnet
        ap-south-1a    ap-south-1b

              Internet Gateway

              S3 Bucket
```

## 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| AWS | Cloud infrastructure |
| Terraform | Infrastructure as Code |
| AWS EC2 | Virtual server provisioning |
| Amazon VPC | Network isolation |
| Public Subnets | Instance networking |
| Internet Gateway | Internet connectivity |
| Security Groups | Network access control |
| Application Load Balancer | Traffic distribution |
| Target Group | EC2 instance health monitoring |
| Amazon S3 | Object storage |
| Ubuntu | Server operating system |
| Apache2 | Web server |
| Bash | User-data automation |
| Git & GitHub | Version control |

## ⚙️ AWS Resources Created

The Terraform configuration provisions:

- 1 Virtual Private Cloud (VPC)
- 2 Public Subnets across separate Availability Zones
- 1 Internet Gateway
- 1 Route Table with public routing
- 2 Security Groups
- 2 Ubuntu EC2 instances
- 1 Amazon S3 bucket
- 1 Application Load Balancer
- 1 Target Group
- 1 HTTP Listener
- 2 Target Group Attachments

## 🚀 Implementation Steps

### 1. Configure AWS Provider

Configured the AWS provider to deploy infrastructure in the Mumbai region:

```hcl
region = "ap-south-1"
```

### 2. Create Networking Infrastructure

- Created a VPC with CIDR `10.0.0.0/16`.
- Created two public subnets in separate Availability Zones.
- Attached an Internet Gateway.
- Configured route table associations.

### 3. Configure Security Groups

Implemented separate security groups for the ALB and EC2 instances.

- ALB: Allows inbound HTTP traffic on port 80.
- EC2: Allows HTTP traffic from the ALB security group.
- SSH: Restricted to a specified trusted public IP address.

### 4. Provision EC2 Instances

Created two Ubuntu EC2 instances using Terraform.

Used Bash user-data scripts to:

- Update Ubuntu packages.
- Install Apache2.
- Retrieve the EC2 instance ID through IMDSv2.
- Generate a custom HTML webpage.
- Start and enable the Apache service.

### 5. Configure Application Load Balancer

- Created an internet-facing Application Load Balancer.
- Configured an HTTP listener on port 80.
- Created a target group.
- Registered both EC2 instances.
- Configured health checks.

### 6. Verify Infrastructure

Verified the following:

- EC2 instances reached the running state.
- Application Load Balancer became active.
- Both EC2 targets reported healthy.
- ALB HTTP endpoint was tested.
- Custom web pages displayed the corresponding instance information.

### 7. Infrastructure Cleanup

After completing the practical implementation and verification, Terraform was used to destroy the provisioned infrastructure.

This helped prevent unnecessary AWS resource charges.

## 📂 Project Structure

```text
terraform-aws-infrastructure/
│
├── main.tf
│   └── AWS infrastructure resources
│
├── provider.tf
│   └── AWS provider configuration
│
├── variables.tf
│   └── Input variable definitions
│
├── userdata.sh
│   └── EC2 Instance 1 initialization script
│
├── userdata1.sh
│   └── EC2 Instance 2 initialization script
│
├── .gitignore
│   └── Files excluded from Git
│
└── README.md
    └── Project documentation
```

## 💻 How to Run This Project

### Prerequisites

- AWS account with appropriate non-root deployment permissions.
- AWS CLI installed and configured.
- Terraform installed.
- Git installed.
- Basic knowledge of AWS and Linux.

### Step 1: Clone the Repository

```bash
git clone https://github.com/YOUR-GITHUB-USERNAME/terraform-aws-infrastructure.git
cd terraform-aws-infrastructure
```

### Step 2: Initialize Terraform

```bash
terraform init
```

### Step 3: Format Configuration Files

```bash
terraform fmt -recursive
```

### Step 4: Validate Configuration

```bash
terraform validate
```

### Step 5: Review Infrastructure Plan

Replace the example IP with your current trusted public IP address:

```bash
terraform plan -var="ssh_cidr=YOUR_PUBLIC_IP/32"
```

### Step 6: Deploy Infrastructure

```bash
terraform apply -var="ssh_cidr=YOUR_PUBLIC_IP/32"
```

Review the plan and confirm the deployment when ready.

### Step 7: Verify Resources

```bash
terraform state list
```

Check EC2 instances and ALB target health through AWS CLI.

### Step 8: Destroy Infrastructure

When finished:

```bash
terraform destroy -var="ssh_cidr=YOUR_PUBLIC_IP/32"
```

Review the destruction plan before confirming.

**Note:** The current repository contains the Terraform configuration, not a running AWS environment. Deployment requires your own AWS credentials and may incur charges.

## 📚 Key Learnings

Through this project, I gained practical exposure to:

- Infrastructure as Code using Terraform.
- Terraform initialization, formatting, validation, planning, and application.
- AWS VPC and subnet configuration.
- Internet Gateway and route table configuration.
- EC2 provisioning with Terraform.
- Bash automation using EC2 user-data.
- IMDSv2 for retrieving instance metadata.
- AWS security group configuration.
- Application Load Balancer and target groups.
- Health checks and troubleshooting unhealthy targets.
- Terraform state management and infrastructure cleanup.

## 🔮 Future Improvements

- Introduce reusable Terraform modules.
- Store Terraform state remotely using S3 with state locking.
- Add HTTPS support using AWS Certificate Manager.
- Introduce Auto Scaling Groups.
- Implement monitoring through Amazon CloudWatch.
- Automate infrastructure deployment through GitHub Actions.

## 👨‍💻 Author

**Dhananjay Khaire**

MCA Student | Aspiring Cloud & DevOps Engineer

- GitHub: PS C:\Users\dhana\Downloads\DevOps Learning & Projects\ALL DevOps Projects\terraform-aws-infrastructure> git pull --rebase origin main
From https://github.com/Dhananjaykhaire/terraform-aws-infrastructure
 * branch            main       -> FETCH_HEAD
Successfully rebased and updated refs/heads/main.
PS C:\Users\dhana\Downloads\DevOps Learning & Projects\ALL DevOps Projects\terraform-aws-infrastructure> git push origin main
Enumerating objects: 11, done.
Counting objects: 100% (11/11), done.
Delta compression using up to 12 threads
Compressing objects: 100% (10/10), done.
Writing objects: 100% (10/10), 68.12 KiB | 13.62 MiB/s, done.
Total 10 (delta 1), reused 0 (delta 0), pack-reused 0 (from 0)
remote: Resolving deltas: 100% (1/1), done.
To https://github.com/Dhananjaykhaire/terraform-aws-infrastructure.git
   34bb811..ac33e3c  main -> main
- LinkedIn: https://www.linkedin.com/in/dhananjay-khaire-ab1414255/

---

⭐ If you find this project useful, feel free to explore the repository and share your feedback.

**Learning by building. Growing through DevOps.**
