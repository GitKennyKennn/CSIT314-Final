

#!/bin/bash
set -e

cd "$(dirname "$0")"

echo "Starting Kubernetes deployment..."

echo "Starting Minikube cluster..."
minikube start

echo "Checking Kubernetes cluster..."
kubectl get nodes

echo "Checking MySQL secret..."
test -f mysql-secret.yaml

echo "Building Spring Boot application..."
mvn clean package

echo "Building Docker image..."
docker build -t webapp:1.0 .

echo "Loading image into Minikube..."
minikube image load webapp:1.0 --overwrite=true

echo "Configuring persistent storage..."
kubectl apply -f pv.yaml
kubectl apply -f pvc.yaml
kubectl apply -f jenkins-pvc.yaml
kubectl apply -f nexus-pvc.yaml

echo "Applying database configuration..."
kubectl apply -f mysql-configmap.yaml
kubectl apply -f mysql-secret.yaml

echo "Configuring Kubernetes services..."
kubectl apply -f service.yaml

echo "Deploying MySQL..."
kubectl apply -f mysql-deployment.yaml
kubectl rollout status deployment/mysql --timeout=300s

echo "Deploying Jenkins..."
kubectl apply -f jenkins-deployment.yaml

echo "Deploying Nexus..."
kubectl apply -f nexus-deployment.yaml

echo "Deploying Spring Boot application..."
kubectl apply -f webapp-deployment.yaml
kubectl rollout restart deployment/webapp

echo "Waiting for deployments..."
kubectl rollout status deployment/jenkins --timeout=300s
kubectl rollout status deployment/nexus --timeout=300s
kubectl rollout status deployment/webapp --timeout=300s

echo "Verifying Kubernetes resources..."
kubectl get configmap
kubectl get deployments
kubectl get pods
kubectl get svc
kubectl get pv
kubectl get pvc

echo "Testing application..."
curl --fail --retry 10 --retry-delay 5 http://$(minikube ip):30080/
echo

curl --fail http://$(minikube ip):30080/db
echo

curl --fail http://$(minikube ip):30080/actuator/health
echo

echo "Deployment completed successfully!"




