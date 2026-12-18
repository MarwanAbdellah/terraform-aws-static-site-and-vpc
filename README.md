# ☁️ Terraform on AWS: Static Site and Two-Tier VPC

[![Terraform](https://img.shields.io/badge/Terraform-1.x-7B42BC.svg)](https://www.terraform.io/)
[![AWS Provider](https://img.shields.io/badge/AWS%20Provider-~%3E5.0-FF9900.svg)](https://registry.terraform.io/providers/hashicorp/aws/latest)
[![Amazon S3](https://img.shields.io/badge/Amazon-S3-569A31.svg)](https://aws.amazon.com/s3/)
[![Amazon EC2](https://img.shields.io/badge/Amazon-EC2-FF9900.svg)](https://aws.amazon.com/ec2/)
[![Amazon VPC](https://img.shields.io/badge/Amazon-VPC-8C4FFF.svg)](https://aws.amazon.com/vpc/)

**Terraform on AWS** provisions two real AWS architectures with Infrastructure as Code and no console clicking: a **public static website on S3**, and a **reusable two-tier VPC module** with one public web server and two private backend servers. Built for the Route Academy MLOps course assessment.

---

## ✨ Key Features

### 🌐 1. Public Static Website (Part 1)
- S3 bucket with a globally unique name (random suffix), website hosting and a public-read policy.
- `index.html` is uploaded by Terraform with `content_type = "text/html"`.
- The live URL is printed as an output after `terraform apply`.

### 🏗️ 2. Modular Two-Tier VPC (Part 2)
- Local module `modules/vpc_stack/` builds the VPC (`10.0.0.0/16`), one public and one private subnet, an Internet Gateway and route tables.
- 1 public EC2 (web) and 2 private EC2 (backend and database), all on a dynamically looked-up Ubuntu 22.04 AMI.

### 🔒 3. Security Group Chaining
- The private tier accepts traffic only from the public tier's security group, never from a CIDR range.

### 🧼 4. Production Hygiene
- `terraform fmt` and `terraform validate` clean, `.gitignore` for state and `.terraform/`, no credentials in code.

---

## 🏛️ Architecture

```mermaid
graph TD
    U[Internet] -->|HTTP| S3[Part 1: S3 static website]
    U -->|HTTP 80 / SSH 22| W
    subgraph V["VPC 10.0.0.0/16"]
        IGW[Internet Gateway] --- W
        subgraph PU["Public subnet 10.0.1.0/24"]
            W[EC2 web]
        end
        subgraph PR["Private subnet 10.0.2.0/24"]
            B[EC2 backend]
            D[EC2 database]
        end
        W -->|8080| B
        W -->|3306| D
    end
    U --- IGW
```

---

## 🛠️ Technology Stack

- **IaC**: Terraform, HashiCorp AWS provider `~> 5.0`, HashiCorp random provider `~> 3.0`
- **Storage / hosting**: Amazon S3 (static website hosting)
- **Network / compute**: Amazon VPC, EC2 (Ubuntu 22.04 LTS, `t3.micro`)
- **Region**: `eu-central-1` (Frankfurt), changeable with the `region` variable

---

## 📁 Repository Map

```text
.
├── part1-s3-website/            Part 1: S3 static website
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   └── index.html
├── part2-vpc-stack/             Part 2: root project
│   ├── main.tf                  calls the module
│   ├── variables.tf
│   ├── outputs.tf
│   └── modules/
│       └── vpc_stack/           VPC, subnets, IGW, routes, SGs, 3 EC2
├── .gitignore
└── README.md
```

Each folder has its own README with details.

---

## 🚀 Getting Started

**Prerequisites:** [Terraform CLI](https://developer.hashicorp.com/terraform/install), [AWS CLI](https://aws.amazon.com/cli/), Git, and an AWS account.

### 🔑 Setting Up AWS Credentials

Credentials never live in this repo. Terraform's AWS provider reads them from your machine, so no `.tf` file contains a key.

1. In the AWS console, create an **IAM user** (not the root user) with programmatic access and an access key.
2. Store the key with the AWS CLI:
   ```bash
   aws configure
   ```
   It asks for the access key ID, secret access key, default region (`eu-central-1`) and output format, and saves them to `~/.aws/credentials` (outside the repo).
3. Check that it works:
   ```bash
   aws sts get-caller-identity
   ```

**Alternative: environment variables** (last for the current terminal session only):

```powershell
$env:AWS_ACCESS_KEY_ID     = "<your-access-key-id>"
$env:AWS_SECRET_ACCESS_KEY = "<your-secret-access-key>"
$env:AWS_DEFAULT_REGION    = "eu-central-1"
```

> 🔒 Never commit keys, `*.tfvars` or `*.tfstate` files. The `.gitignore` already excludes them. State files can contain sensitive values in plain text.

### ▶️ Deploy


```bash
cd part1-s3-website        # or part2-vpc-stack
terraform init
terraform apply
terraform destroy          # tear everything down when finished
```

> ⚠️ Part 2 creates 3 EC2 instances that cost money while running. Destroy after taking screenshots.
