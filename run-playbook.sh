#!/bin/bash
set -e

echo "=================================="
echo "Container Deployment Playbook"
echo "=================================="
echo ""

# Check if Ansible is installed
if ! command -v ansible-playbook &> /dev/null; then
    echo "Error: Ansible is not installed."
    echo "Install it with: sudo apt install ansible  # or pip install ansible"
    exit 1
fi

# Check if inventory file exists
if [ ! -f "inventory.yml" ]; then
    echo "Error: inventory.yml not found!"
    exit 1
fi

echo "Running Ansible playbook..."
echo ""

# Run the playbook
ansible-playbook -i inventory.yml playbook.yml "$@"

echo ""
echo "=================================="
echo "Deployment completed!"
echo "=================================="
