output "vpc_id" {
  value = aws_vpc.main_vpc.id
}

output "public_ip" {
  value = aws_instance.app_server.public_ip
}

output "private_ip" {
  value = aws_instance.client.private_ip
}