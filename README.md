# AWS Multi-AZ Highly Available Infrastructure with Terraform

Designed and deployed a highly available AWS infrastructure across two Availability Zones using Terraform (Infrastructure as Code).

### Project Overview
Built a fault-tolerant web application architecture with an internet-facing Application Load Balancer distributing HTTP traffic across EC2 instances deployed in private subnets. An Auto Scaling Group maintains instance capacity and automatically replaces unhealthy or terminated instances.

<img width="1251" height="748" alt="aws-multi-az-infrastructure-diagram" src="https://github.com/user-attachments/assets/ef922899-9d6a-4e2c-bdf5-0d11ef4f5e89" />

## [Click here to view a less than 1 min long Demo of this Project](#project-demo)

### Architecture & Implementation
- **Networking:** Created a custom VPC with two public and two private subnets across two Availability Zones.
- **Internet Connectivity:** Configured an Internet Gateway and two NAT Gateways, providing AZ-specific outbound internet connectivity for private instances.
- **Load Balancing:** Deployed an Application Load Balancer across both public subnets with target groups and HTTP health checks.
- **Compute:** Configured an EC2 Launch Template and Auto Scaling Group with a minimum capacity of 2, desired capacity of 2, and maximum capacity of 4.
- **Security:** Implemented separate security groups for the ALB and EC2 instances, restricting backend HTTP access to traffic originating from the ALB.
- **IAM & Access Management:** Configured an EC2 IAM role with AmazonSSMManagedInstanceCore for secure access through AWS Systems Manager Session Manager, without requiring public SSH access.
- **Automation:** Used EC2 User Data to install Apache and dynamically display instance IDs and Availability Zones.
- **Infrastructure as Code:** Provisioned and managed the infrastructure using modular Terraform configuration files.

### Testing & Validation
- Verified ALB traffic distribution across instances in different Availability Zones.
- Tested automatic EC2 replacement after manual instance termination.
- Verified application accessibility during instance replacement.
- Validated private subnet isolation and NAT Gateway outbound connectivity.
- Inspected security group rules and ALB target health.
- Tested Auto Scaling capacity adjustments.

### Project Demo

This is a 1min video which demonstrates the working of this project :)

<img width="1150" height="526" alt="Untitled design (1)" src="https://github.com/user-attachments/assets/013d9285-a33a-489a-a09c-611b89762a52" />

