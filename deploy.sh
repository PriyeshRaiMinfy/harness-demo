#!/bin/bash

# Build and push Docker image
docker build -t harness-demo:latest .
docker tag harness-demo:latest your-registry/harness-demo:latest
docker push your-registry/harness-demo:latest

# Deploy to EKS
kubectl apply -f k8s-deployment.yaml

# Check deployment status
kubectl get pods -l app=harness-demo
kubectl get service harness-demo-service