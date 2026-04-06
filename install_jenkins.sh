#!/usr/bin/env bash

set -e

echo "Updating system..."
sudo apt update -y

echo "Installing Java (required for Jenkins)..."
sudo apt install -y openjdk-21-jdk

echo "Adding Jenkins repository key..."
curl -fsSL https://pkg.jenkins.io/debian-stable/jenkins.io-2023.key | \
sudo tee /usr/share/keyrings/jenkins-keyring.asc > /dev/null

echo "Adding Jenkins repository..."
echo "deb [signed-by=/usr/share/keyrings/jenkins-keyring.asc] \
https://pkg.jenkins.io/debian-stable binary/" | \
sudo tee /etc/apt/sources.list.d/jenkins.list > /dev/null

echo "Updating package list..."
sudo apt update -y

echo "Installing Jenkins..."
sudo apt install -y jenkins

echo "Starting Jenkins service..."
sudo systemctl enable jenkins
sudo systemctl start jenkins

echo "Jenkins installed successfully."

echo "Check status:"
sudo systemctl status jenkins

echo "Access Jenkins at:"
echo "http://localhost:8080"

echo "Initial admin password:"
sudo cat /var/lib/jenkins/secrets/initialAdminPassword
