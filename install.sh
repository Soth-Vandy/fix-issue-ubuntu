#!/bin/bash

echo "Make by: Soth Vandy"
echo "Starting installation..."

sudo apt update
sudo apt install open-vm-tools open-vm-tools-desktop -y

sudo systemctl start vmtoolsd
sudo systemctl enable vmtoolsd

echo "============= installed successfully ============="
echo "=============== Fixed issue ubuntu ==============="

echo "Credit: Vandy.soth@student.cadt.edu.kh"
