#!/bin/bash

# setup_chat.sh - Set up InspIRCd in Docker and secure the system

echo "---- Step 1: Installing Docker ----"
# Update and install Docker if not already installed
if ! command -v docker &> /dev/null; then
	sudo apt update
	sudo apt install -y docker.io
	sudo systemctl start docker
	sudo systemctl enable docker
	echo "Docker installed."
else
	echo "Docker is already installed."
fi

echo "---- Step 2: Pulling InspIRCd Docker Image ----"
docker pull inspircd/inspircd-docker

echo "---- Step 3: Running IRC Server ----"
docker run -d --name ircd -p 6667:6667 inspircd/inspircd-docker

echo "---- Step 4: Configuring UFW Firewall ----"
# Allow SSH (port 22) and IRC (port 6667)
sudo ufw allow 22
sudo ufw allo 6667
sudo ufw enable

echo "---- Step 5: Docker Container Status ----"
docker ps

echo "---- Setup Complete! ----"
echo "IRC server is running on port 6667. Connect using an IRC client."
