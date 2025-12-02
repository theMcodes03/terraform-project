# Terraform AWS Auto-Deploy Project

A simple and clean Infrastructure-as-Code setup that automatically builds a full AWS environment using Terraform.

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
