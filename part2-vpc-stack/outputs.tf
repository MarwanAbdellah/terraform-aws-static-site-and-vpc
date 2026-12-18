output "public_ec2_ip" {
  value = module.vpc_stack.public_ip
}

output "private_ec2_ips" {
  value = module.vpc_stack.private_ips
}
