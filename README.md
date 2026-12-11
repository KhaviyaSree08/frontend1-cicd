# LaunchPad – Frontend CI/CD Starter

A small static frontend application for practising a GitHub → Jenkins → Docker → Docker Hub → AWS EC2 deployment pipeline.

## Files

- `index.html`, `style.css`, `script.js` – frontend application
- `Dockerfile` – packages the site with Nginx
- `.dockerignore` – excludes unnecessary files from the Docker build context
- `Jenkinsfile` – example Jenkins declarative pipeline

## Run locally

Open `index.html` in a browser, or use the VS Code Live Server extension.

## Build and run with Docker

```bash
docker build -t frontend-cicd .
docker run --name frontend-cicd-test -p 8080:80 -d frontend-cicd
```

Open http://localhost:8080.

Stop and remove the test container:

```bash
docker stop frontend-cicd-test
docker rm frontend-cicd-test
```

## Before using the Jenkinsfile

The Jenkinsfile is a teaching template. Update the Docker Hub image name and EC2 host/user placeholders. Configure these Jenkins credentials:

1. `dockerhub-creds` – Username with a Docker Hub access token as the password.
2. `ec2-ssh-key` – SSH private key that can connect to your Ubuntu EC2 instance.

The Jenkins agent needs Docker CLI/daemon access, Git, SSH client and the Jenkins SSH Agent plugin. The EC2 instance needs Docker installed, and its security group must allow inbound HTTP (TCP 80) and SSH (TCP 22) from appropriate source addresses.

For a safer setup, restrict SSH ingress to the Jenkins server's public IP rather than allowing it from everywhere. Do not commit private keys, passwords, access tokens, or other secrets to Git.

The sample pipeline uses a fixed `latest` tag for learning. A production pipeline should also publish a unique tag (for example, the Git commit SHA) and deploy that exact tag.
