# End-to-End DevOps Project: Node.js CI/CD on Microsoft Azure Using Terraform

## 1. Project Overview

This project demonstrates an end-to-end DevOps implementation using Node.js, Docker, Docker Compose, GitHub Actions, GitHub Container Registry (GHCR), Terraform, and Microsoft Azure.

The project automates application testing, Docker image building, vulnerability scanning, image publishing, and deployment to an Azure Virtual Machine.

Terraform provisions the Azure infrastructure, while GitHub Actions automates the application CI/CD pipeline.

## 2. Project Objectives

- Develop a Node.js Express application with API and health-check endpoints.
- Manage application dependencies using NPM.
- Containerise the application using Docker.
- Deploy the application using Docker Compose.
- Implement automated CI/CD using GitHub Actions.
- Build and publish Docker images to GHCR.
- Scan Docker images for vulnerabilities using Trivy.
- Provision Azure infrastructure using Terraform.
- Configure remote Terraform state with Azure Blob Storage.
- Deploy application updates automatically to an Azure VM.
- Implement deployment health checks and rollback handling.

## 3. Technology Stack

| Technology | Purpose |
|---|---|
| Microsoft Azure | Cloud platform |
| Ubuntu 26.04.1 LTS | Virtual machine operating system |
| Terraform | Infrastructure as Code |
| Azure Virtual Machine | Application hosting |
| Azure Virtual Network | Network infrastructure |
| Azure Blob Storage | Remote Terraform state |
| Managed Identity | Azure authentication for Terraform |
| Node.js | JavaScript runtime |
| Express.js | Web application framework |
| NPM | Dependency management |
| Supertest | API testing |
| Docker | Application containerisation |
| Docker Compose | Container deployment |
| Nginx | Reverse proxy |
| Git | Version control |
| GitHub | Source code repository |
| GitHub Actions | CI/CD automation |
| GHCR | Docker image registry |
| Trivy | Container vulnerability scanning |
| SSH | CI/CD remote deployment |

## 4. Architecture

### Application Architecture

```text
                 Internet
                    |
                    v
             Azure Public IP
                    |
                    v
             Nginx (Port 80)
                    |
                    v
        127.0.0.1:3000 (Docker)
                    |
                    v
             Node.js Express
                    |
              API Endpoints
```

The application container is bound to localhost on port 3000. Nginx receives public HTTP traffic on port 80 and forwards requests to the container.

### CI/CD Architecture

```text
Developer
    |
    v
GitHub Repository
    |
    v
GitHub Actions
    |
    v
Install NPM Dependencies
    |
    v
Run Automated Tests
    |
    v
Build Docker Image
    |
    v
Trivy Vulnerability Scan
    |
    v
Publish Image to GHCR
    |
    v
SSH Deployment to Azure VM
    |
    v
Docker Compose Pull and Deploy
    |
    v
Health Check
    |
    v
Deployment Successful
    |
    +---- Failure: Rollback
```

### Terraform Architecture

```text
Terraform Management VM
          |
          v
     Terraform CLI
          |
          v
   Azure Managed Identity
          |
          v
    Azure Resources
          |
          +---- Resource Group
          |
          +---- Virtual Network
          |
          +---- Subnet
          |
          +---- Network Security Group
          |
          +---- Public IP
          |
          +---- Network Interface
          |
          +---- Application VM

Terraform State
          |
          v
 Azure Blob Storage
```

## 5. Application Endpoints

### Main API

`GET /`

Example response:

```json
{
  "message": "Welcome! Automatic CI/CD deployment is working!",
  "application": "Express API",
  "status": "Running"
}
```

### Health Check

`GET /health`

Example response:

```json
{
  "status": "healthy",
  "uptime": 123.45
}
```

## 6. Repository Structure

```text
nodejs-docker-cicd/
|
|-- .github/
|   |-- workflows/
|       |-- ci-cd.yml
|
|-- tests/
|   |-- app.test.js
|
|-- terraform/
|   |-- modules/
|   |   |-- compute/
|   |   |-- network/
|   |
|   |-- state-bootstrap/
|   |
|   |-- main.tf
|   |-- variables.tf
|   |-- outputs.tf
|   |-- providers.tf
|   |-- versions.tf
|   |-- backend.tf
|   |-- terraform.tfvars.example
|   |-- .terraform.lock.hcl
|   |-- .gitignore
|   |-- README.md
|
|-- app.js
|-- package.json
|-- package-lock.json
|-- Dockerfile
|-- .dockerignore
|-- compose.yaml
|-- .gitignore
|-- README.md
```

## 7. Local Application Setup

Clone the repository:

```bash
git clone https://github.com/Amir3786/nodejs-docker-cicd.git
cd nodejs-docker-cicd
```

Install dependencies:

```bash
npm ci
```

Run automated tests:

```bash
npm test
```

Start the application:

```bash
npm start
```

Test the endpoints:

```bash
curl http://localhost:3000/
curl http://localhost:3000/health
```

## 8. Docker Configuration

Build the Docker image:

```bash
docker build -t nodejs-docker-cicd:local .
```

Run the container:

```bash
docker run -d \
  --name nodejs-api \
  -p 3000:3000 \
  nodejs-docker-cicd:local
```

Check running containers:

```bash
docker ps
```

View container logs:

```bash
docker logs nodejs-api
```

The Dockerfile uses a Node.js Alpine base image and configures the application to run as a non-root user.

The `.dockerignore` file excludes unnecessary files from the Docker build context.

## 9. Docker Compose Deployment

The Compose configuration uses GHCR and an environment variable for selecting the image tag.

```yaml
services:
  app:
    image: ghcr.io/amir3786/nodejs-docker-cicd:${IMAGE_TAG:-latest}
    container_name: nodejs-api
    ports:
      - "127.0.0.1:3000:3000"
    environment:
      PORT: 3000
    restart: unless-stopped
```

Validate configuration:

```bash
docker compose config
```

Pull the image:

```bash
docker compose pull
```

Start the application:

```bash
docker compose up -d
```

Check deployment:

```bash
docker compose ps
```

View logs:

```bash
docker compose logs
```

## 10. Terraform Infrastructure as Code

Terraform is used to provision and manage the Azure infrastructure required to host the application.

### Terraform Resources

The infrastructure configuration includes:

- Azure Resource Group
- Virtual Network
- Subnet
- Network Security Group
- Static Public IP
- Network Interface
- Ubuntu 26.04 LTS Virtual Machine
- Docker and Docker Compose
- Nginx reverse proxy

### Reusable Terraform Modules

Two reusable modules are implemented:

**Network module**

Responsible for network-related resources such as the virtual network, subnet, network security group, and public IP.

**Compute module**

Responsible for provisioning and configuring the application virtual machine and its associated network interface.

### Terraform Version Constraints

- Terraform: `~> 1.17.0`
- AzureRM provider: `~> 5.16.0`
- Random provider: `~> 3.7`

The provider lockfiles are committed to GitHub for reproducible provider installation.

### Terraform Remote State

Terraform state is stored remotely using Azure Blob Storage.

The backend configuration uses:

- Azure Storage Account
- Private Blob Container
- Azure AD authentication
- Managed Identity authentication
- Blob state locking
- Azure Storage encryption

The remote backend is configured in `terraform/backend.tf`.

A separate `state-bootstrap/` directory provisions the storage infrastructure used for remote state.

### Terraform Authentication

The Terraform management VM uses its System-Assigned Managed Identity for Azure authentication.

Appropriate Azure RBAC permissions are assigned for infrastructure management and remote state access.

No Azure client secret or password is stored in the Terraform configuration.

### Terraform Workflow

Run commands from the `terraform/` directory.

Initialize:

```bash
terraform init
```

Format:

```bash
terraform fmt -recursive
```

Validate:

```bash
terraform validate
```

Generate an execution plan:

```bash
terraform plan
```

Apply infrastructure changes after reviewing the plan:

```bash
terraform apply
```

View outputs:

```bash
terraform output
```

Never commit actual sensitive variable files or Terraform state files.

## 11. CI/CD Pipeline Using GitHub Actions

The workflow is located at:

`.github/workflows/ci-cd.yml`

It runs automatically when code is pushed to the `main` branch. It can also be triggered manually using `workflow_dispatch`.

### Job 1: Build and Publish

1. Checkout source code.
2. Configure Node.js 26.
3. Install dependencies using `npm ci`.
4. Execute automated tests using `npm test`.
5. Configure Docker Buildx.
6. Authenticate with GitHub Container Registry using `GITHUB_TOKEN`.
7. Build and publish the Docker image.
8. Scan the image using Trivy.

The Trivy scan checks operating-system and library vulnerabilities with HIGH and CRITICAL severity. Unfixed vulnerabilities are ignored by the configured scan.

### Job 2: Deploy to Azure

The deployment job runs only after the build-and-publish job succeeds.

1. Configure SSH authentication.
2. Verify the SSH host key.
3. Connect to the Azure application VM.
4. Update the Docker image tag.
5. Pull the new image from GHCR.
6. Start the application using Docker Compose.
7. Verify application health.
8. Attempt rollback if deployment fails.

### Docker Image Tags

The workflow publishes two tags:

- `latest`
- Git commit SHA

Using a commit SHA makes it possible to identify the exact application version deployed.

### Container Registry

`ghcr.io/amir3786/nodejs-docker-cicd`

## 12. GitHub Actions Secrets

The deployment workflow uses the following repository secrets:

| Secret | Purpose |
|---|---|
| VM_HOST | Azure VM public IP |
| VM_USER | Remote VM username |
| VM_SSH_KEY | SSH private deployment key |
| VM_KNOWN_HOSTS | Trusted SSH host key |

GitHub Actions also uses the automatically provided `GITHUB_TOKEN` to publish images to GHCR.

Secrets are stored in GitHub repository settings and are not committed to the repository.

## 13. Azure Application Deployment

The application is hosted on an Azure Ubuntu 26.04.1 LTS virtual machine.

Deployment components:

- Docker
- Docker Compose
- Nginx
- GHCR
- GitHub Actions

Nginx listens on port 80 and forwards requests to the application at `127.0.0.1:3000`.

Port 3000 is not publicly exposed.

The SSH inbound rule is restricted to an approved source CIDR rather than allowing SSH from the entire Internet.

### Application URLs

Main API:

`http://40.80.95.211/`

Health check:

`http://40.80.95.211/health`

The public IP may change if the Azure infrastructure is recreated.

## 14. Deployment Health Checks and Rollback

The deployment script performs application health checks after starting the new container.

It retries health checks before declaring deployment successful.

If deployment fails:

- The previous image tag is restored when available.
- Docker Compose attempts to pull the previous image.
- The previous application version is restarted.
- Another health check verifies the rollback.

This helps reduce downtime caused by unsuccessful application updates.

## 15. Security Practices

- Terraform uses Azure Managed Identity.
- Terraform state is stored remotely in Azure Blob Storage.
- Azure RBAC permissions follow least-privilege principles.
- Terraform provider lockfiles are committed.
- Actual Terraform variable files and state files are excluded from Git.
- Docker application runs as a non-root user.
- Production dependencies are separated from development dependencies.
- `.dockerignore` excludes unnecessary build files.
- GitHub deployment credentials are stored as repository secrets.
- SSH host-key verification is enabled.
- SSH access is restricted by source CIDR.
- Application port 3000 is bound to localhost.
- Trivy scans container images for HIGH and CRITICAL vulnerabilities.

For production use, HTTPS should be configured with a valid TLS certificate.

## 16. Verification Results

The following project components were successfully tested during implementation:

- Node.js Express application started successfully.
- Main API endpoint returned the expected response.
- Health-check endpoint returned a healthy status.
- Automated application tests passed.
- Docker image built successfully.
- Docker container started successfully.
- Docker Compose deployment worked.
- Docker image was published to GHCR.
- Trivy vulnerability scanning was included in the pipeline.
- GitHub Actions build-and-publish job succeeded.
- GitHub Actions deployment job succeeded.
- Application was accessible through the Azure public IP.
- A new image was deployed automatically.
- Running container image tag matched the expected Git commit SHA.
- Terraform configuration and remote state were implemented.

## 17. Troubleshooting

| Problem | Possible solution |
|---|---|
| Docker permission denied | Check Docker permissions and use sudo where required. |
| GHCR image pull fails | Verify image name, tag, and package visibility. |
| NPM tests fail | Check dependencies and application test output. |
| SSH deployment fails | Verify SSH secrets, host key, source CIDR, and credentials. |
| Application inaccessible | Check Nginx, Docker port mapping, and Azure NSG rules. |
| Container fails to start | Inspect Docker Compose logs. |
| Terraform initialization fails | Verify backend access and Managed Identity permissions. |
| Terraform state access fails | Check Azure Blob Data Contributor permissions. |
| Terraform deployment fails | Review the Terraform plan and Azure resource permissions. |

## 18. GitHub Repository and Resources

**Source code repository**

https://github.com/Amir3786/nodejs-docker-cicd

**GitHub Actions**

https://github.com/Amir3786/nodejs-docker-cicd/actions

**GitHub Container Registry**

https://github.com/Amir3786?tab=packages

## 19. Learning Outcomes

This project provided practical experience with:

- Linux and Ubuntu administration.
- Git and GitHub version control.
- Node.js application development.
- Docker image creation and container management.
- Docker Compose deployment.
- CI/CD pipeline implementation.
- GitHub Actions automation.
- Container vulnerability scanning.
- GitHub Container Registry.
- Azure Virtual Machine provisioning.
- Azure networking and security.
- Terraform modules and variables.
- Terraform remote state management.
- Azure Managed Identity and RBAC.
- Nginx reverse proxy configuration.
- Automated deployment health checks and rollback.

## 20. Conclusion

This project demonstrates a practical end-to-end DevOps workflow combining Infrastructure as Code, containerisation, CI/CD automation, vulnerability scanning, and cloud deployment.

Terraform manages Azure infrastructure, while GitHub Actions automates application testing, Docker image publishing, and deployment to the Azure Virtual Machine.

The project demonstrates how infrastructure provisioning and application delivery can be managed using modern DevOps tools and practices.
