# Secure 2-VM Network on AWS using Terraform

## 1. Project Overview

This project demonstrates a secure two-VM network architecture on AWS using Terraform.

The architecture contains:
- A public Windows EC2 instance used as a jump server.
- A private Ubuntu EC2 instance accessible only through the Windows jump server.
- A custom VPC with separate public and private subnets.
- Security groups that restrict access between resources.

**Objective:** Allow the user's laptop to connect to the Windows jump server while preventing direct access to the private Ubuntu server.

## 2. AWS Architecture

- Cloud Provider: AWS
- Region: ap-south-1 (Mumbai)
- VPC CIDR: 10.0.0.0/16
- Public Subnet CIDR: 10.0.1.0/24
- Private Subnet CIDR: 10.0.2.0/24
- Public VM: Windows Server 2022
- Private VM: Ubuntu 24.04
- Infrastructure as Code: Terraform

## 3. Network Configuration

### VPC
A custom VPC provides network isolation for both EC2 instances.

### Public Subnet
- Contains the Windows jump server.
- Has a route to the Internet Gateway.
- Supports public IPv4 assignment.

### Private Subnet
- Contains the Ubuntu server.
- Does not assign a public IPv4 address.
- Has no direct internet gateway route.

### Routing
- Public route table: Local VPC route and default route through the Internet Gateway.
- Private route table: Local VPC route only.

## 4. Security Configuration

### Windows Security Group
- Allows RDP (TCP 3389) only from the administrator's public IP address.
- Does not allow unrestricted RDP access.

### Ubuntu Security Group
- Allows SSH (TCP 22) only from the Windows jump server's security group.
- Does not allow direct SSH access from the public internet.

## 5. Connectivity Testing

The following tests were performed:

| Test | Expected Result | Status |
|---|---|---|
| Laptop to Windows via RDP | Allowed from authorized IP | Passed |
| Windows to Ubuntu via SSH | Allowed | Passed |
| Laptop directly to Ubuntu via SSH | Blocked | Passed |

These tests demonstrate that the private Ubuntu server can be accessed only through the Windows jump server.

## 6. Terraform

Terraform is used to provision and manage the AWS infrastructure.

### Commands

Initialize Terraform:

```bash
terraform init
