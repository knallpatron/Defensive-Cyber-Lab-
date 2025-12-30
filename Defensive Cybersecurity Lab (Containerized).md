# Defensive Cybersecurity Lab (Containerized)

This repository contains the necessary files to quickly set up a secure, isolated, and educational lab environment for practicing defensive cybersecurity skills, network analysis, and safe malware analysis.

The lab is deployed as a Docker container, ensuring that all activities are isolated from the host operating system. It includes a Python virtual environment (`venv`) pre-configured with essential security tools.

## Features

*   **Isolation:** Runs in a non-root Docker container, providing a safe sandbox.
*   **Single-Command Deployment:** The entire environment is built and launched using a single shell script (`./setup.sh`).
*   **Persistence:** The host directory is mounted into the container, allowing you to save your work and scripts.
*   **Pre-installed Tools:** Includes essential Linux utilities (`nmap`, `tcpdump`, `git`, `vim`) and Python libraries (`scapy`, `yara-python`).

## Getting Started

### Prerequisites

You must have **Docker** installed and running on your system.

### Deployment

1.  **Clone the repository:**
    \`\`\`bash
    git clone [YOUR_REPOSITORY_URL]
    cd defensive-cyber-lab
    \`\`\`

2.  **Run the setup script:**
    \`\`\`bash
    chmod +x setup.sh
    ./setup.sh
    \`\`\`

The script will build the Docker image and drop you into an interactive shell inside the lab container as the non-root user `analyst`.

### Using the Lab

1.  **Activate the Python Virtual Environment:**
    \`\`\`bash
    source venv/bin/activate
    \`\`\`

2.  **Start Practicing:** You can now use tools like `scapy` for packet analysis, `nmap` for local network scanning (within the container's network), or develop custom analysis scripts.

3.  **Exit:** To stop the container and return to your host terminal, type `exit`. The container will be automatically removed, but your files in the mounted directory will remain.

## Project Structure

\`\`\`
.
├── Dockerfile          # Defines the container image and installs system tools
├── requirements.txt    # Python dependencies (scapy, yara-python, etc.)
├── setup.sh            # Single-command script to build and run the lab
└── README.md           # This file
\`\`\`
