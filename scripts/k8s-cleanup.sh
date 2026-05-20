#!/bin/bash
echo "Tearing down Kubernetes Application Architecture..."
kubectl delete -f kubernetes/namespace.yaml --ignore-not-found=true
echo "Teardown complete."