# AWS Infrastructure Automation using Terraform

## Project Overview

This project demonstrates the automation of AWS infrastructure using **Terraform (Infrastructure as Code)**. It provisions a secure and scalable AWS environment using reusable Terraform modules and automates infrastructure validation and deployment through GitHub Actions.

The project uses an Amazon S3 remote backend to store Terraform state and GitHub Actions with OpenID Connect (OIDC) for secure AWS authentication.

## Architecture

The infrastructure includes:

- Custom Amazon VPC
- Two public subnets across different Availability Zones
- Internet Gateway
- Public route table and subnet associations
- Security group
- Ubuntu 24.04 EC2 instance
- Elastic IP
- IAM role and instance profile for EC2
- Amazon S3 application bucket

The EC2 instance hosts a basic Nginx website configured through EC2 User Data.

## AWS Services Used

| AWS Service | Purpose |
|---|---|
| Amazon VPC | Isolated network environment |
| Public Subnets | Host the EC2 instance |
| Internet Gateway | Internet connectivity |
| Route Table | Controls network traffic routing |
| Security Groups | Instance-level network security |
| Amazon EC2 | Hosts the web application |
| Elastic IP | Static public IPv4 address |
| AWS IAM | Role-based access management |
| Amazon S3 | Application storage and Terraform remote state |

## Terraform Configuration

The project uses reusable Terraform modules to organize infrastructure resources.

```text
AWS-Infrastructure-Automation/
│
├── main.tf
├── variables.tf
├── terraform.tfvars
├── outputs.tf
├── backend.hcl
├── .terraform.lock.hcl
├── README.md
│
├── modules/
│   ├── networking/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   │
│   └── compute/
│       ├── main.tf
│       ├── variables.tf
│       └── outputs.tf
│
└── .github/
    └── workflows/
        └── terraform.yml
```

### Module Description

**Networking Module**
- Creates the VPC.
- Creates two public subnets.
- Configures the Internet Gateway.
- Creates the public route table and associations.
- Configures the security group.

**Compute Module**
- Creates the EC2 instance.
- Configures EC2 User Data to install and start Nginx.
- Allocates and associates an Elastic IP.
- Creates the IAM role and instance profile.

## Remote Terraform State Management

Terraform state is stored remotely in an Amazon S3 bucket.

The backend configuration uses:

- S3 bucket for remote state storage.
- State file key: `project03/dev/terraform.tfstate`.
- AWS region: `ap-south-1`.
- S3 native state locking using `use_lockfile`.
- Server-side encryption.
- S3 bucket versioning.

The backend configuration is maintained separately in `backend.hcl`.

The actual Terraform state file is not committed to this GitHub repository.

## CI/CD Automation using GitHub Actions

The project uses GitHub Actions to automate Terraform workflows.

Workflow file:

`.github/workflows/terraform.yml`

### Pipeline Stages

1. **Checkout:** Retrieves the repository source code.
2. **AWS Authentication:** Authenticates with AWS using GitHub OIDC.
3. **Terraform Setup:** Installs the required Terraform version.
4. **Initialization:** Initializes Terraform with the S3 backend.
5. **Validation:** Validates the Terraform configuration.
6. **Plan:** Generates and reviews the infrastructure execution plan.
7. **Apply:** Applies the saved Terraform plan after manual approval through the configured GitHub Environment.

### Workflow Trigger

- Push to the `main` branch: Runs the Terraform Plan workflow.
- Manual workflow dispatch: Runs the Plan and Apply workflow, subject to the configured approval requirement.

AWS access keys are not stored in the GitHub repository. GitHub OIDC is used for temporary AWS credentials.

## Security Measures

The project incorporates the following security practices:

- EC2 Instance Metadata Service Version 2 (IMDSv2) is required.
- EC2 root EBS volume encryption is enabled.
- S3 bucket encryption is enabled using AES256.
- S3 public access is blocked.
- S3 bucket versioning is enabled.
- S3 Object Ownership uses BucketOwnerEnforced.
- EC2 uses an IAM role rather than embedded AWS credentials.
- GitHub Actions uses OIDC authentication.
- GitHub Environment approval protects the deployment stage.

## Deployment Details

| Component | Deployed Configuration |
|---|---|
| AWS Region | ap-south-1 |
| VPC CIDR | 10.30.0.0/16 |
| EC2 Instance Type | t3.micro |
| Operating System | Ubuntu 24.04 |
| Web Server | Nginx |
| Root Volume | 10 GB gp3, encrypted |
| Application Storage | Amazon S3 |

### Deployment Outputs

- **Application URL:** http://13.203.51.10
- **Elastic IP:** 13.203.51.10
- **VPC ID:** `vpc-01f1fd83501acb1a9`
- **EC2 Instance ID:** `i-0632b75dfd17170f3`
- **S3 Application Bucket:** `project03-dev-750026323300-ap-south-1`

## Prerequisites

- AWS account
- Terraform CLI
- AWS CLI
- Git
- GitHub account
- Appropriate AWS IAM permissions

## Running Terraform Locally

Clone the repository:

```bash
git clone https://github.com/pranithathatikonda92/AWS-Infrastructure-Automation.git
cd AWS-Infrastructure-Automation
```

Initialize Terraform with the remote backend:

```bash
terraform init -backend-config=backend.hcl
```

Validate the configuration:

```bash
terraform validate
```

Review the execution plan:

```bash
terraform plan
```

**Important:** Review the Terraform plan carefully before applying any infrastructure changes. An unexpected resource replacement or destruction should be investigated before proceeding.

## Project Outcomes

Through this project, the following practical skills were demonstrated:

- Infrastructure as Code using Terraform.
- Modular Terraform configuration.
- AWS networking and compute provisioning.
- Remote state management using Amazon S3.
- IAM role and policy configuration.
- Secure AWS authentication using GitHub OIDC.
- Infrastructure automation using GitHub Actions.
- Controlled deployment using manual approval.
- AWS infrastructure security and verification.

## Repository

GitHub: https://github.com/pranithathatikonda92/AWS-Infrastructure-Automation