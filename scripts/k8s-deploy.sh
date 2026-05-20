#!/bin/bash
set -e

echo "========================================================"
echo "DevOps Automation: Running Cluster Manifest Deployment..."
echo "========================================================"

# Apply the namespace baseline layout first
kubectl apply -f kubernetes/namespace.yaml

# Install the NGINX Ingress Routing Infrastructure Controller layer
echo "Deploying NGINX Ingress Engine..."
kubectl apply -f https://raw.githubusercontent.com/kubernetes/ingress-nginx/main/deploy/static/provider/kind/deploy.yaml

echo "Giving the cluster API 5 seconds to process resource creation..."
sleep 5

echo "Waiting for Ingress routing pod layers to spin up..."
kubectl wait --namespace ingress-nginx \
  --for=condition=ready pod \
  --selector=app.kubernetes.io/component=controller \
  --timeout=120s

# Deploy MongoDB data layer components
echo "Deploying Storage Data components..."
kubectl apply -f kubernetes/mongodb/

# Deploy Backend application microservices
echo "Deploying API compute components..."
kubectl apply -f kubernetes/backend/

# Deploy edge ingress traffic path mappings
echo "Deploying Traffic Route Maps..."
kubectl apply -f kubernetes/ingress.yaml

echo "========================================================"
echo "Deployment Complete! Checking Current Active Component Pod Matrix:"
echo "========================================================"
kubectl get pods -n muchtodo-apps