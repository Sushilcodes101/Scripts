#!/bin/bash

# Update package list
sudo apt update

# Install required packages
sudo apt install -y python3-pip
sudo apt install -y python3.12-venv

# Create virtual environment
python3 -m venv virtualenv

#check if the ansible listed or not
#pip list ansible

# Activate virtual environment
source ./virtualenv/bin/activate

# Install Ansible inside the virtual environment
python3 -m pip install ansible

echo "Ansible installation complete. Virtual environment created at ./virtualenv"
echo "To activate it again later, run: source ./virtualenv/bin/activate"
