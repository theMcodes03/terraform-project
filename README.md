# Terraform AWS Auto-Deploy Project

A simple and clean Infrastructure-as-Code setup that automatically builds a full AWS environment using Terraform.


# VPC Public & Private Subnet Setup Using Terraform

## Prerequisites

- **Terraform**: Make sure Terraform is installed on your system. You can download it from [here](https://www.terraform.io/downloads).
- **AWS CLI**: Ensure AWS CLI is configured with the appropriate credentials. You can configure it using `aws configure` command.


### This repository contains Terraform code for creating an AWS VPC (Virtual Private Cloud) with the following configuration:

- **VPC**: A new VPC.
- **Subnets**: Two public subnet and two private subnet.
- **Internet Gateway**: Allows public subnet to access the internet.
- **NAT Gateway**: Allows the private subnet to access the internet.
- **Route Tables**: Routes for public and private subnets to access the internet via respective gateways.
- **Auto Scaling Groups**: Automatically scale your infrastructure based on traffic.
- **Security Groups**: Control traffic to and from resources within your VPC.
- **Load Balancers**: Ensure that the traffic is evenly distributed across your instances.

## Steps to Set Up

1. Clone the repository to your local machine:

   ```bash
   git clone repo-name
   cd vpc-terraform
   ```

2. Initialize the Terraform configuration:

   ```bash
   terraform init
   ```

3. Review the Terraform plan to ensure everything is configured as expected:

   ```bash
   terraform plan
   ```

4. Apply the Terraform configuration to create the VPC and subnets:

   ```bash
   terraform apply
   ```

   You will be prompted to confirm. Type `yes` and press Enter.

5. To destroy the resources when you are done, run:

   ```bash
   terraform destroy
   ```

## Notes

- This setup assumes you're using AWS as the cloud provider.
- Be cautious when running `terraform destroy`, as it will remove all the resources created by Terraform.

## What This Project Does

This project creates a complete cloud architecture on AWS, including:

VPC (network layer)

Subnets and routing

Security Groups (firewall rules)

Launch Template for EC2

Auto Scaling Group

Application Load Balancer

A web server that displays its own IP address	

### In short:

Run three commands → a full AWS environment is deployed and serving a webpage.

### How It Works

Terraform
   ↓
AWS Provider
   ↓
VPC + Security
   ↓
Launch Template → Auto Scaling Group → Load Balancer
   ↓
Live Web Application

### Breakdown

Terraform connects to AWS

Creates VPC + subnets

Configures routing and security

Creates EC2 Launch Template

Auto Scaling Group launches instances

Load Balancer routes traffic

Each EC2 instance installs Apache and shows its private IP

### What script.sh Does

Each EC2 instance automatically runs this script at startup. It:

Updates packages

Installs Apache

Retrieves its private IP

Creates an HTML page showing: “Deployed from Terraform — Server IP: X.X.X.X”

Starts the Apache service

### How to Deploy

If your AWS CLI is configured:

		terraform init
		terraform plan
		terraform apply 


Terraform will output a Load Balancer DNS URL.
Open that URL in your browser to see your deployed webpage.

## Project Files Overview

File	Description
providers.tf	AWS provider configuration
vpc.tf	VPC, subnets, routing setup
sg.tf	Security Groups
launch_temp.tf	EC2 Launch Template with user-data
autoscale.tf	Auto Scaling Group setup
lb.tf	Load Balancer configuration
script.sh	Bootstrap script run on EC2 startup
outputs.tf	Useful outputs after deployment

## Final Notes

This project demonstrates how to build a fully automated, scalable cloud environment using Terraform. Everything is created, configured, and connected through code—no manual AWS console steps required.
