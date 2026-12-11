output "windows_public_ip" {
  value = aws_instance.windows.public_ip
}

output "ubuntu_private_ip" {
  value = aws_instance.ubuntu.private_ip
}

output "vpc_id" {
  value = aws_vpc.main.id
}
