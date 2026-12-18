output "vpc_id" {
  value = aws_vpc.this.id
}

output "public_ip" {
  value = aws_instance.web.public_ip
}

output "private_ips" {
  value = [aws_instance.backend.private_ip, aws_instance.db.private_ip]
}
