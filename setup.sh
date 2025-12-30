#!/bin/bash

# --- Defensive Cybersecurity Lab Setup Script ---

LAB_NAME="defensive-cyber-lab"
LAB_PORT="8888"

echo "Starting setup for the secure, educational cybersecurity lab: $LAB_NAME"

# 1. Check for Docker installation
if ! command -v docker &> /dev/null
then
    echo "Error: Docker is not installed. Please install Docker to continue."
    exit 1
fi

# 2. Build the Docker image
echo "Building Docker image..."
docker build -t $LAB_NAME .

if [ $? -ne 0 ]; then
    echo "Error: Docker image build failed."
    exit 1
fi

# 3. Run the Docker container
echo "Starting container and mounting current directory as /home/analyst/workspace..."
echo "The container will run in interactive mode. Type 'exit' to stop it."

# The command mounts the current directory for persistence, exposes a port (e.g., for a web server),
# and runs in interactive mode to give the user a shell inside the lab.
docker run -it --rm \
    --name $LAB_NAME-instance \
    -v "$(pwd)":/home/analyst/workspace \
    -p $LAB_PORT:$LAB_PORT \
    $LAB_NAME

echo "Container stopped. Lab environment is shut down."
