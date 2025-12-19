#!/bin/bash

# Deploy EKS cluster
cd terraform
terraform init
terraform plan
terraform apply -auto-approve

# Configure kubectl
aws eks update-kubeconfig --region us-west-2 --name harness-demo-cluster

# Deploy application
cd ..
kubectl apply -f k8s-deployment.yaml

# Wait for LoadBalancer
echo "Waiting for LoadBalancer..."
kubectl get service harness-demo-service -w