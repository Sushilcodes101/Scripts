#!/bin/bash

# Update package list
sudo apt update

# Install required dependencies
sudo apt install -y curl apt-transport-https

# Option 1: Install VirtualBox (default driver)
sudo apt install -y virtualbox virtualbox-ext-pack

# Option 2: If you prefer Docker as driver, uncomment below:
# sudo apt install -y docker.io

# Install kubectl
echo "Installing kubectl..."
curl -LO "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl"
sudo install -o root -g root -m 0755 kubectl /usr/local/bin/kubectl
rm kubectl

# Verify kubectl installation
kubectl version --client

# Install Minikube
echo "Installing Minikube..."
curl -LO https://storage.googleapis.com/minikube/releases/latest/minikube-linux-amd64
sudo install minikube-linux-amd64 /usr/local/bin/minikube
rm minikube-linux-amd64

# Verify Minikube installation
minikube version

# Set Minikube driver (default: VirtualBox)
echo "Setting Minikube driver to VirtualBox..."
minikube config set driver virtualbox

# If you want Docker instead, run:
# minikube config set driver docker

echo "✅ Installation complete!"
echo "➡️ To start Minikube, run: minikube start"
echo "➡️ To check cluster status, run: kubectl get nodes"
