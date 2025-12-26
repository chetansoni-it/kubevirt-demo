#!/bin/bash

# Create Kind cluster
kind create cluster --config "./kind-cluster-config.yaml"

# # Get KubeVirt Latest version
# export VERSION=$(curl -s https://storage.googleapis.com/kubevirt-prow/release/kubevirt/kubevirt/stable.txt)

# Manually set KubeVirt version
export VERSION="v1.7.0"

echo "Installing KubeVirt version: $VERSION"

# Create KubeVirt operator
kubectl create -f "https://github.com/kubevirt/kubevirt/releases/download/${VERSION}/kubevirt-operator.yaml"

# Create KubeVirt Custom Resource
kubectl create -f "https://github.com/kubevirt/kubevirt/releases/download/${VERSION}/kubevirt-cr.yaml"

# Check KubeVirt status phase
kubectl get kubevirt.kubevirt.io/kubevirt -n kubevirt -o=jsonpath="{.status.phase}"

# Wait for KubeVirt to be ready
kubectl wait --for=condition=Ready -n kubevirt kubevirt/kubevirt --timeout=5m

# Get all resources in kubevirt namespace
kubectl get all -n kubevirt

# Create namespace for VMs
kubectl create namespace vms

# Create VM
kubectl --namespace vms apply \
    --filename vm.yaml

# Wait for VM to be ready
kubectl wait --for=condition=Ready -n vms vm/my-vm --timeout=5m

# Check VM status
