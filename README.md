# Terraform on AWS: static site and two-tier VPC

Built for the Route Academy MLOps course assessment.

- `part1-s3-website/`: public S3 static website.
- `part2-vpc-stack/`: root project calling the local module `modules/vpc_stack/` (VPC, public/private subnets, 3 EC2).

Authenticate with `aws configure` or environment variables; no credentials live in this repo.

```
cd part1-s3-website   # or part2-vpc-stack
terraform init && terraform apply
terraform destroy     # when done
```
