# Secure 2-VM Network on AWS using Terraform

## Project Overview

This project demonstrates how to build a secure two-VM network architecture on AWS using Terraform.

The architecture contains:
- One public subnet with a Windows EC2 instance.
- One private subnet with an Ubuntu EC2 instance.
- The Windows instance acts as a jump server.
- The Ubuntu instance has no public IP address and is accessible only through the Windows jump server.

## Technologies Used

- Amazon Web Services (AWS)
- Terraform
- Windows Server 2022
- Ubuntu 24.04 LTS
- AWS VPC, EC2, Subnets, Route Tables
- Internet Gateway
- Security Groups

## Architecture

| Component | Configuration |
|---|---|
| Region | ap-south-1 (Mumbai) |
| VPC CIDR | 10.0.0.0/16 |
| Public Subnet | 10.0.1.0/24 |
| Private Subnet | 10.0.2.0/24 |
| Windows VM | Public EC2 instance |
| Ubuntu VM | Private EC2 instance |
| Public Access | RDP from allowed IP only |
| Private Access | SSH from Windows Security Group only |

## Network Security

### Windows Jump Server
- Deployed in the public subnet.
- Has a public IP address.
- RDP access is allowed only from the configured personal IP address (/32).

### Ubuntu Private Server
- Deployed in the private subnet.
- Does not have a public IP address.
- SSH access is allowed only from the Windows jump server Security Group.
- The private subnet has no direct internet route.

## Connectivity

The intended access flow is:

Laptop → RDP → Windows Jump Server → SSH → Ubuntu Private Server

Direct access from the laptop to the private Ubuntu server is blocked.

## Terraform Deployment

Terraform was used to provision the AWS infrastructure.

Commands used:

```bash
terraform init
terraform validate
terraform plan
terraform apply
```

To preview resource deletion:

```bash
terraform plan -destroy
```

## Project Screenshots

### 1. VPC Overview
![VPC Overview](screenshots/VPC.png)

### 2. Subnets
![Subnets](screenshots/subnets.png)

### 3. Public Subnet
![Public Subnet](screenshots/vpc-public-subnet.png)

### 4. Private Subnet
![Private Subnet](screenshots/vpc-private-subnet.png)

### 5. Internet Gateway
![Internet Gateway](screenshots/IGW.png)

### 6. Route Tables
![Route Tables](screenshots/route-tables.png)

### 7. EC2 Instances
![EC2 Instances](screenshots/EC2-Instances.png)

### 8. Security Groups
![Security Groups](screenshots/Security-Groups.png)

### 9. RDP Connection
![RDP Connection](screenshots/rdp-connection.jpeg)

### 10. Terraform Apply
![Terraform Apply](screenshots/terraform-apply.png)

### 11. Terraform Plan
![Terraform Plan](screenshots/terraform-plan.png)

### 12. Final Cleanup

Successfully destroyed all Terraform-managed AWS resources after project completion.

![Final Cleanup](screenshots/final-cleanup.png)

## Project Status

- AWS infrastructure provisioned using Terraform.
- Public and private subnet architecture configured.
- Security Groups configured to restrict inbound access.
- Connectivity verification performed.
