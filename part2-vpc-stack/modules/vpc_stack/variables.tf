variable "env_name" {
  type = string
}

variable "vpc_cidr" {
  type = string
}

variable "public_subnet_cidr" {
  type    = string
  default = "10.0.1.0/24"
}

variable "private_subnet_cidr" {
  type    = string
  default = "10.0.2.0/24"
}

variable "instance_type" {
  type = string
}

variable "ami_id" {
  type        = string
  default     = null
  description = "Override AMI; null means latest Ubuntu 22.04 LTS."
}
