
# Node.js Docker CI/CD Project

## 1. Project Overview

This project demonstrates an end-to-end DevOps workflow using a Node.js Express application, Docker, Docker Compose, GitHub Actions, GitHub Container Registry (GHCR), and an Azure Ubuntu Virtual Machine.

The application is automatically tested, containerised, published to GHCR, and deployed to Azure whenever changes are pushed to the main branch.

## 2. Project Objectives

- Develop a Node.js Express API.
- Implement API and health-check endpoints.
- Manage dependencies using NPM.
- Create and test a Docker image.
- Configure Docker Compose.
- Store source code in GitHub.
- Implement CI/CD using GitHub Actions.
- Publish Docker images to GHCR.
- Automatically deploy the application to an Azure VM.

## 3. Technology Stack

| Technology | Purpose |
|---|---|
| Ubuntu 26.04.1 LTS | Cloud operating system |
| Azure Virtual Machine | Cloud hosting |
| Node.js 22 | JavaScript runtime |
| Express.js | Web application framework |
| NPM | Dependency management |
| Supertest | API testing |
| Docker | Application containerisation |
| Docker Compose | Container deployment |
| Git | Version control |
| GitHub | Source code repository |
| GitHub Actions | CI/CD automation |
| GHCR | Docker image registry |
| SSH | Secure remote deployment |

## 4. Application Endpoints

### Main API

GET /

Returns the application welcome message.

Example response:

```json
{
  "message": "Welcome! Automatic CI/CD deployment is working!",
  "application": "Express API",
  "status": "Running"
}
```

### Health Check

GET /health

Checks application health.

Example response:

```json
{
  "status": "healthy",
  "uptime": 123.45
}
```

## 5. Project Structure

```text
nodejs-docker-cicd/
├── .github/
│   └── workflows/
│       └── ci-cd.yml
├── tests/
│   └── app.test.js
├── app.js
├── package.json
├── package-lock.json
├── Dockerfile
├── .dockerignore
├── .gitignore
├── compose.yaml
└── README.md
```

## 6. Installation and Local Testing

Clone the repository:

```bash
git clone git@github.com:Amir3786/nodejs-docker-cicd.git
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

Test endpoints:

```bash
curl http://localhost:3000/
curl http://localhost:3000/health
```

## 7. Docker Configuration

Build the Docker image:

```bash
sudo docker build -t nodejs-docker-cicd:local .
```

Run the container:

```bash
sudo docker run -d \
  --name nodejs-api \
  -p 3000:3000 \
  nodejs-docker-cicd:local
```

Check running containers:

```bash
sudo docker ps
```

View container logs:

```bash
sudo docker logs nodejs-api
```

The Dockerfile uses Node.js Alpine, installs production dependencies, and runs the application as a non-root user.

The `.dockerignore` file excludes unnecessary files such as node_modules, Git metadata, environment files, and test files from the Docker build context.

## 8. Docker Compose Deployment

The Compose configuration uses the published GHCR image:

```yaml
services:
  app:
    image: ghcr.io/amir3786/nodejs-docker-cicd:latest
    container_name: nodejs-api
    ports:
      - "3000:3000"
    environment:
      PORT: 3000
    restart: unless-stopped
```

Validate the configuration:

```bash
sudo docker compose config
```

Pull the latest image:

```bash
sudo docker compose pull
```

Start the application:

```bash
sudo docker compose up -d
```

Check deployment:

```bash
sudo docker compose ps
```

View logs:

```bash
sudo docker compose logs
```

## 9. CI/CD Pipeline

GitHub Actions automates the build and deployment process.

The workflow is located at:

`.github/workflows/ci-cd.yml`

### Pipeline stages

1. Developer pushes code to the GitHub main branch.
2. GitHub Actions checks out the repository.
3. Node.js environment is configured.
4. NPM dependencies are installed.
5. Automated tests execute using `npm test`.
6. Docker Buildx builds the Docker image.
7. GitHub Actions authenticates with GHCR.
8. Docker image is published to GHCR.
9. Deployment job connects to the Azure VM through SSH.
10. Docker Compose pulls the latest image.
11. Docker Compose starts the updated application.

The deployment job depends on successful completion of the build-and-publish job.

### Container Registry

Image repository:

`ghcr.io/amir3786/nodejs-docker-cicd`

Image tags:

- `latest`
- Git commit SHA

## 10. GitHub Actions Secrets

The following repository secrets are configured:

| Secret | Purpose |
|---|---|
| VM_HOST | Azure VM public IP |
| VM_USER | Azure VM SSH username |
| VM_SSH_KEY | Private SSH deployment key |
| VM_KNOWN_HOSTS | Trusted SSH host key |

Secrets are stored in GitHub repository settings and are not included in the source code.

## 11. Azure Deployment

Application hosting environment:

- Cloud provider: Microsoft Azure
- Operating system: Ubuntu 26.04.1 LTS
- Deployment method: GitHub Actions over SSH
- Container runtime: Docker
- Deployment manager: Docker Compose
- Application port: 3000

Application URL:

`http://20.228.159.156:3000/`

Health-check URL:

`http://20.228.159.156:3000/health`

The Azure Network Security Group must allow the required inbound traffic.

## 12. Verification

The following checks were successfully completed:

- Node.js application started successfully.
- Both API endpoints returned HTTP 200.
- Both automated tests passed.
- Docker image built successfully.
- Docker container ran successfully.
- Docker Compose deployment succeeded.
- Image was published to GHCR.
- GitHub Actions CI pipeline succeeded.
- GitHub Actions deployed the application to Azure.
- Application was accessible through the public IP.
- A subsequent code change was automatically deployed and verified.

## 13. Troubleshooting

| Problem | Solution |
|---|---|
| Port 3000 was not in use | added port 3000 in inbound rule. |
| Docker permission denied | Use sudo for Docker commands. |
| GHCR image pull fails | Verify image name, tag, and package visibility. |
| Automated test fails | Check whether expected test output matches application output. |
| SSH deployment fails | Verify SSH secrets, host key, credentials, and network access. |
| Application inaccessible externally | Check Docker port mapping and Azure NSG inbound rules. |
| Container fails to start | Inspect logs using `sudo docker compose logs`. |

## 14. Security Practices

- Application runs as a non-root Docker user.
- Production dependencies are installed separately from development dependencies.
- `.dockerignore` excludes unnecessary build files.
- SSH authentication uses a dedicated deployment key.
- SSH host-key verification is enabled.
- Deployment credentials are stored in GitHub Secrets.
- Docker commands in the deployment workflow use non-interactive sudo.

For a production environment, HTTPS should be configured using a reverse proxy and TLS certificate.

## 15. Repository

GitHub Repository:

https://github.com/Amir3786/nodejs-docker-cicd

GitHub Actions:

https://github.com/Amir3786/nodejs-docker-cicd/actions

GitHub Container Registry:

https://github.com/Amir3786?tab=packages

## 16. Conclusion

This project demonstrates an end-to-end DevOps implementation using Node.js, Docker, Docker Compose, GitHub Actions, GHCR, and Microsoft Azure.

The CI/CD pipeline automatically tests application code, builds and publishes Docker images, and deploys updated versions to an Azure Virtual Machine whenever changes are pushed to the main branch.
