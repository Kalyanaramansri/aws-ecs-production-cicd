# AWS ECS Fargate Deployment with Terraform & GitHub Actions

A Flask application deployed on AWS ECS Fargate using modular Terraform infrastructure, Docker, and GitHub Actions CI automation.

## Architecture

### AWS Infrastructure

![AWS Infrastructure](architecture/architecture.jpg)

### GitHub Actions OIDC Authentication

![OIDC Architecture](architecture/architecture_oidc.jpg)

### CI/CD Workflow

![Deployment Workflow](architecture/architecture_stage.jpg)

## Technology Stack

- **Cloud:** AWS
- **Infrastructure as Code:** Terraform
- **Containerization:** Docker
- **Container Registry:** Amazon ECR
- **Container Orchestration:** ECS Fargate
- **CI/CD:** GitHub Actions
- **Authentication:** AWS IAM OIDC
- **Networking:** VPC, Subnets, Security Groups, ALB
- **Monitoring:** CloudWatch
- **Application:** Python Flask

## CI/CD Pipeline

1. Push application code to GitHub.
2. GitHub Actions runs application checks.
3. Build and test the Docker image.
4. Authenticate with AWS using OIDC.
5. Push the image to Amazon ECR.

**Current status:** ECR image publishing is automated. Automatic ECS service deployment is a planned enhancement.

## Application Verification

![Application Health](screenshots/health_status.png)

The Flask `/health` endpoint was verified through the Application Load Balancer, returning HTTP 200 OK.

## Screenshots

| Component | Screenshot |
|---|---|
| ECS Cluster | ![ECS Cluster](screenshots/ecs-cluster.png) |
| ECS Service / ALB | ![ECS ALB](screenshots/ecs-alb.png) |
| ECR Application | ![ECR](screenshots/ecs-flask-app.png) |
| CloudWatch Logs | ![Logs](screenshots/ecs-logs.png) |
| GitHub Actions | ![GitHub Actions](screenshots/github_actions.png) |

## Key Implementations

- Modular Terraform infrastructure.
- Multi-AZ VPC networking.
- ECS Fargate container hosting.
- GitHub Actions CI automation.
- AWS OIDC authentication.
- Automated Docker image publishing to ECR.
- ALB health checks and CloudWatch logging.

## Future Enhancements

- Automated ECS deployments.
- HTTPS using AWS Certificate Manager.
- Deployment rollback and monitoring improvements.

## Author

**Kalyan Araman S**

[GitHub](https://github.com/Kalyanaramansri) · [LinkedIn](https://linkedin.com/in/kalyanaramansri-cloud)
