# AWS Infrastructure and CI/CD Automation using Terraform and Jenkins

## Project Overview

I created this project to gain practical experience in AWS infrastructure provisioning and CI/CD automation using Terraform and Jenkins.

The project involves hosting an Employee Management application on AWS EC2 and automating the application deployment process using Jenkins and GitHub.

Whenever application code is updated in GitHub, Jenkins detects the changes, validates the code and deploys it to the application server.

## Technologies Used

- AWS - EC2, VPC, Subnets, Security Groups, Internet Gateway
- Terraform - Infrastructure as Code
- Jenkins - CI/CD Automation
- Git and GitHub - Version Control
- Linux - Server Administration
- Python and Flask - Application
- MariaDB - Database
- Nginx - Reverse Proxy
- Gunicorn - Application Server
- Shell Scripting - Deployment Automation

## AWS Infrastructure

I used Terraform to provision the application infrastructure with reusable modules.

Resources created using Terraform:

- VPC
- Public and private subnets
- Internet Gateway
- Route tables
- Security groups
- EC2 instance
- SSH key pair

Three EC2 instances were used for this project:

| Instance         | Purpose                                  |
| ---------------- | ---------------------------------------- |
| Terraform-DevOps | Hosts the application and database       |
| Jenkins-Master   | Manages and schedules CI/CD jobs         |
| Jenkins-Slave    | Performs build validation and deployment |

The Jenkins Master and Slave instances were configured separately.

### EC2 Instances

![AWS EC2 Instances](screenshots/AWS_ec2_Instance_dashboard.png)

### VPC Infrastructure

![AWS VPC](screenshots/aws-vpc.png)

## Application Setup

I deployed a Flask-based Employee Management application on Amazon Linux.

The application allows users to add and view employee records stored in MariaDB.

Nginx is configured as a reverse proxy, and Gunicorn runs the Flask application. A systemd service is configured to start the application automatically when the EC2 instance starts.

## Jenkins Configuration

I configured Jenkins using a Master-Slave setup.

The Master manages the pipeline, while the Slave executes the build and deployment tasks.

SSH key-based authentication is used for communication between the servers.

### Jenkins Nodes

![Jenkins Nodes](screenshots/jenkins-nodes.png)

## CI/CD Pipeline

I created a declarative Jenkinsfile and integrated it with the GitHub repository.

The pipeline consists of four main stages:

1. Checkout - Pull the latest source code from GitHub.
2. Build and Validate - Install Python dependencies and validate the application code.
3. Deploy - Transfer the application code to EC2 using SCP and restart the application service.
4. Health Check - Verify that the application is responding successfully.

Poll SCM is configured to check GitHub for changes every two minutes and trigger the pipeline automatically when changes are detected.

### Jenkins Pipeline Execution

![Jenkins Pipeline](screenshots/jenkins-pipeline.png)

### Successful Build

![Jenkins Build](screenshots/jenkins-build.png)

## Security Configuration

- Used SSH key-based authentication between servers.
- Configured security groups for server communication.
- Created separate users for Jenkins and application deployment.
- Used private IP addresses for internal deployment communication.
- Configured restricted sudo permissions for the deployment script.
- Kept database credentials and private keys outside the GitHub repository.

## Repository Structure

    terraform-aws-infrastructure-project/
    |-- modules/
    |-- employee-app/
    |   |-- app.py
    |   |-- requirements.txt
    |-- screenshots/
    |-- Jenkinsfile
    |-- main.tf
    |-- provider.tf
    |-- variables.tf
    |-- outputs.tf
    |-- README.md

## Project Result

The Jenkins pipeline successfully builds, validates and deploys the application to AWS EC2.

I tested the deployment by updating the application heading to Version 2 and pushing the changes to GitHub.

The updated application was successfully deployed without losing the existing employee records in MariaDB.

### Application After Deployment

![Employee Management Application](screenshots/application-v2.png)

## Key Learnings

- Provisioning AWS infrastructure using Terraform modules.
- Managing Linux servers and application services.
- Configuring Jenkins Master-Slave architecture.
- Writing declarative Jenkins pipelines.
- Automating application deployment using SSH and shell scripting.
- Troubleshooting infrastructure, application and pipeline issues.

## Future Improvements

- Containerize the application using Docker.
- Deploy containers using AWS ECS.
- Implement application monitoring.
- Improve deployment rollback and dependency management.

## Author

Midhran Nagabooshanam

Hands-on AWS and DevOps Project
