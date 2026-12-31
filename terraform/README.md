# Node.js CI/CD - Azure Infrastructure with Terraform

## Overview

This directory contains Terraform configuration for provisioning
Azure infrastructure to host the Node.js Docker application.

The infrastructure is designed to integrate with the GitHub Actions
CI/CD pipeline in the root of this repository.

## Architecture

The Terraform configuration provisions:

- Azure Resource Group
- Virtual Network and Subnet
- Network Security Group
- Static Public IP Address
- Network Interface
- Ubuntu 26.04 LTS Virtual Machine
- Docker and Docker Compose
- Nginx reverse proxy

Nginx accepts HTTP traffic on port 80 and forwards requests to the
Node.js application running on port 3000.

Port 3000 is bound to localhost and is not publicly exposed.

## Directory Structure

- `main.tf` - Main infrastructure configuration
- `variables.tf` - Input variables
- `outputs.tf` - Infrastructure outputs
- `providers.tf` - Azure provider configuration
- `versions.tf` - Terraform and provider version constraints
- `backend.tf` - Azure remote state backend
- `terraform.tfvars.example` - Example variable values
- `modules/network/` - Network resources
- `modules/compute/` - Virtual machine resources
- `state-bootstrap/` - Remote state storage bootstrap configuration

## Prerequisites

- Azure subscription
- Ubuntu Linux management machine
- Terraform CLI
- Azure CLI
- Git
- SSH key pair
- Appropriate Azure permissions

## Authentication

The Terraform management VM uses its Azure System-Assigned Managed
Identity for authentication.

The Managed Identity requires appropriate permissions for:

- Managing the application infrastructure
- Accessing the remote Terraform state storage

No client secret or password is stored in the Terraform configuration.

## Remote State

Terraform state is stored in an Azure Storage Account.

The backend uses:

- Azure Blob Storage
- Private blob container
- Azure AD authentication
- Managed Identity
- Blob state locking
- Storage encryption
- Blob versioning

The `state-bootstrap/` directory contains the configuration used
to create the remote state storage resources.

## Configuration

Create the actual variable file from the example:

    cp terraform.tfvars.example terraform.tfvars

Edit `terraform/terraform.tfvars` and provide the required values,
including the SSH public key and allowed SSH source CIDR.

Do not commit the actual `terraform.tfvars` file.

## Terraform Workflow

Run these commands from the `terraform/` directory.

Initialize Terraform:

    terraform init

Format the configuration:

    terraform fmt -recursive

Validate the configuration:

    terraform validate

Generate an execution plan:

    terraform plan -out=tfplan

Review the plan before applying:

    terraform show tfplan

Apply the reviewed plan:

    terraform apply tfplan

Display infrastructure outputs:

    terraform output

## Security

- SSH access is restricted to an allowed source CIDR.
- HTTP traffic is permitted on port 80.
- Node.js port 3000 is not publicly exposed.
- SSH password authentication is disabled.
- SSH public-key authentication is used.
- Azure Managed Identity is used for authentication.
- Terraform state files and sensitive variable files are excluded
  from Git.
- Terraform provider lockfiles are committed for reproducible
  provider installation.

## CI/CD Integration

The GitHub Actions workflow builds and tests the Node.js application,
creates a Docker image, publishes it to GitHub Container Registry,
and deploys it to the Azure Virtual Machine.

The deployment process includes application health checks and
rollback handling.

GitHub repository secrets are used for SSH deployment credentials.

## Cleanup

Review the Terraform resources before destroying infrastructure.

To destroy the application infrastructure:

    terraform destroy

The remote state storage is managed separately through the
`state-bootstrap/` configuration and should not be destroyed
as part of routine application cleanup.
