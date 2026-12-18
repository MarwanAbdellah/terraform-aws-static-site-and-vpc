# 🏗️ Part 2: Modular Two-Tier VPC

[![Terraform](https://img.shields.io/badge/Terraform-1.x-7B42BC.svg)](https://www.terraform.io/)
[![Amazon VPC](https://img.shields.io/badge/Amazon-VPC-8C4FFF.svg)](https://aws.amazon.com/vpc/)
[![Amazon EC2](https://img.shields.io/badge/Amazon-EC2-FF9900.svg)](https://aws.amazon.com/ec2/)

Root project that calls the local module [`modules/vpc_stack`](modules/vpc_stack/README.md) to build an isolated network with a **public web tier** and a **private backend/database tier**.

---

## 🧩 What the Root Does

- Configures the AWS provider from `var.region`.
- Calls the module with `env_name = "demo"`, the VPC CIDR and the instance type.
- Re-exports the module outputs so they print after `terraform apply`.

| Variable | Default | Description |
|---|---|---|
| `region` | `eu-central-1` | AWS region |
| `vpc_cidr` | `10.0.0.0/16` | VPC address range |
| `instance_type` | `t3.micro` | Size of all 3 EC2 instances |

| Output | Description |
|---|---|
| `public_ec2_ip` | Public IP of the web instance |
| `private_ec2_ips` | Private IPs of the backend and database instances |

---

## 🚀 Usage

```bash
terraform init        # run again whenever the module folder is added or renamed
terraform plan
terraform apply
terraform destroy
```

Check in the AWS console: 1 public subnet, 1 private subnet, 3 instances in the right subnets, and no public IP on the two private instances.

> ⚠️ 3 EC2 instances cost money while running. Run `terraform destroy` when you are finished.
