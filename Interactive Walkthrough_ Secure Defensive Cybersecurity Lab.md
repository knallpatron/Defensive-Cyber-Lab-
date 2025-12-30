# Interactive Walkthrough: Secure Defensive Cybersecurity Lab

This guide provides a step-by-step process for setting up a secure, containerized lab environment focused on defensive cybersecurity, network analysis, and malware analysis (safely). The environment is isolated using Docker and includes essential Python libraries and Linux tools.

## Prerequisites

Before starting, ensure you have the following installed on your system:

1.  **Docker:** The containerization platform.
2.  **Git** (Optional, but recommended for managing the lab files).

## Step 1: Prepare the Lab Files

The lab requires three files: `Dockerfile`, `requirements.txt`, and `setup.sh`. These files define the environment, the Python dependencies, and the single-command deployment script, respectively.

### 1.1. Create a Project Directory

Open your terminal and create a new directory for your lab:

\`\`\`bash
mkdir defensive-cyber-lab
cd defensive-cyber-lab
\`\`\`

### 1.2. Create `Dockerfile`

This file defines the operating system, user, and core tools for the lab.

\`\`\`bash
cat << EOF > Dockerfile
# Use a secure, minimal Python base image
FROM python:3.11-slim-buster

# Set environment variables
ENV HOME /home/analyst
ENV APP_DIR /home/analyst/workspace

# Install system dependencies (e.g., network tools, build essentials)
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
    git \
    vim \
    net-tools \
    iputils-ping \
    tcpdump \
    nmap \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

# Create a non-root user and switch to it for security
RUN useradd -ms /bin/bash analyst
RUN mkdir -p \${APP_DIR}
RUN chown -R analyst:analyst \${APP_DIR}

USER analyst
WORKDIR \${APP_DIR}

# Copy requirements and install Python dependencies in a venv
COPY requirements.txt .
RUN python -m venv venv
RUN venv/bin/pip install --no-cache-dir -r requirements.txt

# Define the command to run when the container starts
CMD ["/bin/bash"]
EOF
\`\`\`

### 1.3. Create `requirements.txt`

This file lists the Python packages essential for network analysis and security research.

\`\`\`bash
cat << EOF > requirements.txt
# Defensive and Analysis Tools
scapy
requests
yara-python
cryptography
EOF
\`\`\`

### 1.4. Create `setup.sh` (The Single-Command Deployer)

This script automates the entire process: checking for Docker, building the image, and running the container with necessary volume mounts for persistence.

\`\`\`bash
cat << EOF > setup.sh
#!/bin/bash

# --- Defensive Cybersecurity Lab Setup Script ---

LAB_NAME="defensive-cyber-lab"
LAB_PORT="8888"

echo "Starting setup for the secure, educational cybersecurity lab: \$LAB_NAME"

# 1. Check for Docker installation
if ! command -v docker &> /dev/null
then
    echo "Error: Docker is not installed. Please install Docker to continue."
    exit 1
fi

# 2. Build the Docker image
echo "Building Docker image..."
docker build -t \$LAB_NAME .

if [ \$? -ne 0 ]; then
    echo "Error: Docker image build failed."
    exit 1
fi

# 3. Run the Docker container
echo "Starting container and mounting current directory as /home/analyst/workspace..."
echo "The container will run in interactive mode. Type 'exit' to stop it."

# The command mounts the current directory for persistence, exposes a port (e.g., for a web server),
# and runs in interactive mode to give the user a shell inside the lab.
docker run -it --rm \
    --name \$LAB_NAME-instance \
    -v "\$(pwd)":/home/analyst/workspace \
    -p \$LAB_PORT:\$LAB_PORT \
    \$LAB_NAME

echo "Container stopped. Lab environment is shut down."
EOF
\`\`\`

### 1.5. Make the Script Executable

\`\`\`bash
chmod +x setup.sh
\`\`\`

## Step 2: Deploy the Lab with a Single Command

The entire lab environment is now ready to be built and launched using the single command you requested:

\`\`\`bash
./setup.sh
\`\`\`

This command will:
1.  Verify Docker is running.
2.  Build the `defensive-cyber-lab` Docker image.
3.  Launch an interactive shell inside the new container.

## Step 3: Using the Defensive Lab

Once inside the container, you will be logged in as the non-root user `analyst` in the `/home/analyst/workspace` directory.

### 3.1. Activate the Python Virtual Environment

The Python dependencies are installed in a virtual environment (`venv`) for isolation. Activate it to use the installed tools:

\`\`\`bash
source venv/bin/activate
\`\`\`

Your prompt will change to `(venv) analyst@<container-id>:/home/analyst/workspace$`, indicating the environment is active.

### 3.2. Example Defensive Tasks

You can now use the pre-installed tools for defensive analysis:

| Tool/Library | Purpose | Example Command (inside container) |
| :--- | :--- | :--- |
| **`scapy`** | Network packet crafting and sniffing (e.g., analyzing local traffic). | `python -c "from scapy.all import *; sniff(count=1)"` |
| **`nmap`** | Network discovery and security auditing (e.g., scanning a local test VM). | `nmap -sT 127.0.0.1` |
| **`tcpdump`** | Command-line packet analyzer (e.g., capturing traffic on the container's interface). | `sudo tcpdump -i eth0 -c 5` |
| **`yara-python`** | Malware identification and classification (e.g., scanning files against YARA rules). | `python -c "import yara; print(yara.__version__)"` |

### 3.3. Stopping the Lab

To exit the container and shut down the lab environment, simply type:

\`\`\`bash
deactivate # Exit the venv first
exit
\`\`\`

The `setup.sh` script uses the `--rm` flag, which automatically removes the container instance upon exit, ensuring a clean workspace for your next session.
