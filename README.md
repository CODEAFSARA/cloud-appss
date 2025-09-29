# Node.js Cloud App with CI/CD Pipeline

This project demonstrates a full end-to-end DevOps workflow: a Node.js application containerized with Docker, deployed to a Kubernetes cluster on AWS EKS, with automated CI/CD using GitHub Actions. The infrastructure is provisioned using Terraform.

## Features

- **Node.js Application**: Easily extensible starter app.
- **Dockerized**: Runs in a container for portability.
- **CI/CD Pipeline**: Automated build, test, Docker image push, and Kubernetes deployment on every push to `main`.
- **Kubernetes Deployment**: Uses AWS EKS for production-grade orchestration.
- **Infrastructure as Code**: AWS resources (like EKS) are provisioned using Terraform.

## CI/CD WORKFLOW

The GitHub Actions workflow performs the following steps automatically on every push to main:

1. Checkout Code – Clones the repository.
2. Set Up Node.js – Uses Node.js 18.
3. Install Dependencies – Runs npm install.
4. Build Docker Image – Builds and tags the Docker image with the commit SHA.
5. Push to Docker Hub – Authenticates and pushes the image to Docker Hub.
6. Deploy to Kubernetes – Updates the image in the EKS cluster deployment automatically.



## Project Structure

```
cloud-app/
├── src/ # Node.js application source code
├── K8S/
│ └── deployment.yaml # Kubernetes Deployment & Service manifests
├── .github/
│ └── workflows/
│ └── deploy.yaml # GitHub Actions CI/CD workflow
├── Dockerfile
├── package.json
├── terraform-eks/ # Terraform configuration for AWS EKS cluster
│ ├── main.tf
│ ├── variables.tf
│ ├── outputs.tf
│ └── provider.tf
└── README.md
```


## Prerequisites

- AWS EKS cluster set up
- GitHub repository secrets:
  - `DOCKER_USERNAME`
  - `DOCKER_PASSWORD`
  - `AWS_ACCESS_KEY_ID`
  - `AWS_SECRET_ACCESS_KEY` 
  - `AWS_REGION`
  - `EKS_CLUSTER_NAME`
  


## Usage

1. **Provision Infrastructure with Terraform:**
   ```sh
   cd terraform-eks
   terraform init
   terraform apply
   ```

2. **Clone the repository:**
   ```sh
   git clone https://github.com/CODEAFSARA/cloud-appss.git
   cd cloud-app
   ```

3. **Build and run locally:**
   ```sh
   docker build -t codeafsara/node-app:latest .
   docker run -p 3000:3000 codeafsara/node-app:latest
   ```

4. **Push to GitHub:**
   - On every push to `main`, the workflow will build, push, and deploy automatically.

4. **Access the app**
   kubectl get svc node-app-service

## License
MIT

---

