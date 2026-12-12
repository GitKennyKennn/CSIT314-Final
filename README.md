# CSIT314 Final Project
**Author:** Kenneth Aguilar

## Project Overview
This project demonstrates the deployment of a Spring Boot application using Kubernetes, Docker, MySQL, Jenkins, and Sonatype Nexus Repository.

## Technologies Used
- Ubuntu
- Docker
- Kubernetes and Minikube
- Spring Boot
- MySQL
- Jenkins
- Apache Maven
- Sonatype Nexus Repository
- Git and GitHub

## Deployment Instructions

Prerequisites:
- Docker
- Minikube
- kubectl
- Java and Maven
- A locally configured mysql-secret.yaml file

Run the following commands:

```bash
chmod +x deploy.sh
./deploy.sh
```

The deployment script starts Minikube, builds the application, creates the Docker image, configures Kubernetes resources, deploys the services, and tests the application.

## Application Testing

```bash
curl http://$(minikube ip):30080/
curl http://$(minikube ip):30080/db
curl http://$(minikube ip):30080/actuator/health
curl http://$(minikube ip):30080/api/messages
```

## Jenkins Access

```bash
kubectl port-forward svc/jenkins 8083:8080
```

Open http://localhost:8083

## Nexus Access

```bash
kubectl port-forward svc/nexus 8081:8081
```

Open http://localhost:8081

## CI/CD Pipeline
Jenkins retrieves the source code from GitHub, builds and tests the application using Maven, publishes the artifact to Nexus, and archives the generated JAR file.

## Persistent Storage
Persistent Volumes and Persistent Volume Claims are used to retain MySQL, Jenkins, and Nexus data.

MySQL data persistence was successfully verified after restarting the database deployment and restarting the environment.

## Security
Database credentials are stored using Kubernetes Secrets. The mysql-secret.yaml file is excluded from the public GitHub repository.

## GitHub Repository
https://github.com/GitKennyKennn/CSIT314-Final




