# 🌐 Part 1: Public Static Website on S3

[![Terraform](https://img.shields.io/badge/Terraform-1.x-7B42BC.svg)](https://www.terraform.io/)
[![Amazon S3](https://img.shields.io/badge/Amazon-S3-569A31.svg)](https://aws.amazon.com/s3/)

Deploys a single-page website (`index.html`, a centered Cairo "Hello World" with the author's name) to a public **S3 static website**, entirely from Terraform.

---

## 🧩 Resources Created

| Resource | Purpose |
|---|---|
| `random_id.suffix` | Makes the bucket name globally unique |
| `aws_s3_bucket.site` | Holds the website files |
| `aws_s3_bucket_website_configuration.site` | Turns on static hosting, index document `index.html` |
| `aws_s3_bucket_public_access_block.site` | Sets all four block flags to `false` so a public policy is allowed |
| `aws_s3_bucket_policy.public_read` | Allows anonymous `s3:GetObject` on every object |
| `aws_s3_object.index` | Uploads `index.html` with `content_type = "text/html"` |

```mermaid
graph LR
    R[random_id] --> B[S3 bucket]
    B --> W[Website config]
    B --> P[Public access block]
    P -->|depends_on| POL[Bucket policy]
    B --> O[index.html object]
```

> The bucket policy has `depends_on` the public access block. Without it AWS rejects the policy on the first apply.

---

## ⚙️ Inputs and Outputs

| Variable | Default | Description |
|---|---|---|
| `region` | `eu-central-1` | AWS region |
| `bucket_prefix` | `hello-world-site` | Bucket name prefix; a random hex suffix is appended |

| Output | Description |
|---|---|
| `website_url` | `http://<bucket>.s3-website.<region>.amazonaws.com` |

---

## 🚀 Usage

```bash
terraform init
terraform apply
# open the website_url output in an incognito window
terraform destroy
```

Check: the page renders in the browser (no download prompt and no 403).
