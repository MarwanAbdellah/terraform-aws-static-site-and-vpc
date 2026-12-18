# 📦 Module: `vpc_stack`

Reusable module that builds the whole Part 2 environment: network core, public tier and private tier.

---

## 🏛️ Architecture

```mermaid
graph TD
    IGW[Internet Gateway] --> PRT[Public route table 0.0.0.0/0]
    PRT --> PUB[Public subnet 10.0.1.0/24]
    PUB --> WEB[EC2 web + public IP]
    PRIV[Private subnet 10.0.2.0/24] --> BE[EC2 backend]
    PRIV --> DB[EC2 database]
    WEB -->|SG chain: 8080, 3306| BE
    WEB -->|SG chain: 8080, 3306| DB
```

- **Public subnet:** `map_public_ip_on_launch = true`, route table sends `0.0.0.0/0` to the Internet Gateway.
- **Private subnet:** route table has no internet route (local only).
- **Public security group:** HTTP 80 and SSH 22 from `0.0.0.0/0`. SSH is open because the assignment asks for it; restrict it in real use.
- **Private security group:** ports 8080 (backend) and 3306 (database) allowed only from the public security group (`security_groups`, not a CIDR).
- **AMI:** latest Ubuntu 22.04 LTS from Canonical (`099720109477`) via `data "aws_ami"`, unless `ami_id` is set.

---

## ⚙️ Inputs

| Name | Type | Default | Description |
|---|---|---|---|
| `env_name` | string | none | Prefix for resource `Name` tags |
| `vpc_cidr` | string | none | VPC CIDR block |
| `public_subnet_cidr` | string | `10.0.1.0/24` | Public subnet range |
| `private_subnet_cidr` | string | `10.0.2.0/24` | Private subnet range |
| `instance_type` | string | none | EC2 instance type |
| `ami_id` | string | `null` | Override AMI; `null` uses the Ubuntu 22.04 lookup |

## 📤 Outputs

| Name | Description |
|---|---|
| `vpc_id` | ID of the VPC |
| `public_ip` | Public IP of the web instance |
| `private_ips` | List: backend and database private IPs |

---

## 🧪 Example

```hcl
module "vpc_stack" {
  source        = "./modules/vpc_stack"
  env_name      = "demo"
  vpc_cidr      = "10.0.0.0/16"
  instance_type = "t3.micro"
}
```
