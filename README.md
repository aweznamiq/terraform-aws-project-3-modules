## Step 1: Create VPC Module

Created a reusable Terraform VPC module.

Module Structure:
- modules/vpc/main.tf
- modules/vpc/variables.tf
- modules/vpc/outputs.tf

Purpose:
The module creates a reusable AWS VPC with configurable CIDR and project naming.

## Step 2: Create Subnets Module

Created a reusable Terraform subnets module.

Module Structure:
- modules/subnets/main.tf
- modules/subnets/variables.tf
- modules/subnets/outputs.tf

Purpose:
The module creates 2 public subnets and 2 private subnets across two Availability Zones.

## Step 3: Create Security Groups Module

Created a reusable Terraform security groups module.

Module Structure:
- modules/security-groups/main.tf
- modules/security-groups/variables.tf
- modules/security-groups/outputs.tf

Purpose:
The module creates security groups for the ALB, private application server, and RDS database using a layered security model.

## Internet Gateway and Public Routing

Created and attached an Internet Gateway to the VPC.

Configuration:
- Internet Gateway: `proj3-igw`
- Public Route Table: `proj3-public-rt`
- Route:
  - `0.0.0.0/0 -> Internet Gateway`

Associated:
- public-subnet-a
- public-subnet-b

Purpose:
The Internet Gateway enables internet connectivity for public-facing resources such as the Application Load Balancer.
The public route table allows internet-bound traffic to leave the VPC through the Internet Gateway.

## Step 5: Create ALB Module

Created a reusable Terraform Application Load Balancer module.

Module Structure:
- modules/alb/main.tf
- modules/alb/variables.tf
- modules/alb/outputs.tf

Resources Created:
- Application Load Balancer (`proj3-alb`)
- Target Group (`proj3-tg`)
- HTTP Listener
- Target Group Attachment

Configuration:
- Internet-facing ALB
- Deployed across public subnets
- Listener configured on HTTP port 80
- Default action forwards traffic to the target group

Purpose:
The ALB module acts as the public entry point to the application while forwarding traffic securely to the private backend EC2 instance.

## Architecture Validation

Validated the Terraform modular AWS architecture successfully.

Checks completed:
- Internet Gateway attached correctly
- Public subnets associated with public route table
- Application Load Balancer created successfully
- Target group attached to backend EC2
- Private EC2 remained without public IP access

Result:
The infrastructure now supports secure public-to-private traffic flow using a modular Terraform architecture.

## Step 6: Create RDS Module

Created a reusable Terraform RDS module.

Module Structure:
- modules/rds/main.tf
- modules/rds/variables.tf
- modules/rds/outputs.tf

Resources Created:
- DB Subnet Group (`proj3-db-subnet-group`)
- Private MySQL RDS Instance (`proj3-db`)

Configuration:
- Private subnet placement
- MySQL engine
- Security group restricted to backend EC2 traffic
- Public access disabled

Purpose:
The RDS module provides the private managed database layer for the modular multi-tier AWS architecture.

## Database Security Design

The RDS database is deployed inside private subnets and is not publicly accessible.

Security Controls:
- Database deployed in private subnets only
- Public access disabled
- Security group allows MySQL access only from the private application server security group
- Database traffic restricted to internal VPC communication

Purpose:
This layered security model protects backend data resources from direct internet exposure.

## Final Modular Architecture

Internet
   ↓
Application Load Balancer
   ↓
Public Subnets
   ↓
Private EC2 App Server
   ↓
Private RDS Database

Terraform Modules:
- vpc
- subnets
- security-groups
- ec2
- alb
- rds

Architecture Features:
- Modular Terraform structure
- Public/private subnet separation
- Secure backend application layer
- Private managed database
- Session Manager administration
- Layered security controls