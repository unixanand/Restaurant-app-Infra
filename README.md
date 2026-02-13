# Restaurant CI/CD Infrastructure

Fully automated Jenkins setup on AWS using Infrastructure as Code.

This project provisions a Jenkins server on EC2 and configures it automatically to build a Docker image from GitHub and push it to Amazon ECR.

No manual Jenkins UI configuration is required.

---

## Architecture

GitHub → Jenkins (EC2) → Docker Build → Amazon ECR

Infrastructure provisioning is handled by Terraform.
Server configuration is handled by Ansible.
Jenkins is configured using Configuration as Code (JCasC).

---

## Repository Structure

.
├── ansible/
│ ├── files/
│ │ ├── jenkins.yaml # Jenkins Configuration as Code
│ │ ├── job.groovy # Auto-create pipeline job
│ │ └── plugins.txt # Required Jenkins plugins
│ ├── inventory.ini
│ └── jenkins-install.yml # Jenkins automated setup
│
└── infra/
├── main.tf
├── ecr.tf
├── iam-role.tf
├── variables.tf
├── terraform.tfvars
└── outputs.tf


---

## Prerequisites

Control machine (Ubuntu recommended):

- Terraform
- Ansible
- AWS CLI
- SSH key for EC2 access
- AWS account with permissions to create:
  - EC2
  - IAM roles
  - ECR

---

## Infrastructure Provisioning

Navigate to Terraform directory:

```bash
cd infra
terraform init
terraform apply


