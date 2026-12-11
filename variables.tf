variable "aws_region" {
  description = "AWS region for the project"
  type        = string
  default     = "ap-south-1"
}

variable "my_ip_cidr" {
  description = "Your public IP address with /32"
  type        = string
}

variable "key_name" {
  description = "Existing EC2 key pair name"
  type        = string
}

variable "windows_instance_type" {
  type    = string
  default = "t3.micro"
}

variable "linux_instance_type" {
  type    = string
  default = "t3.micro"
}
