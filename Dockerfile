# Use a secure, minimal Python base image
FROM python:3.11-slim-buster

# Set environment variables
ENV HOME /home/analyst
ENV APP_DIR /home/analyst/workspace

# Install system dependencies (e.g., network tools, build essentials)
# Note: nmap and tcpdump are included for defensive purposes (network analysis, local scanning)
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
RUN mkdir -p ${APP_DIR}
RUN chown -R analyst:analyst ${APP_DIR}

USER analyst
WORKDIR ${APP_DIR}

# Copy requirements and install Python dependencies in a venv
COPY requirements.txt .
RUN python -m venv venv
RUN venv/bin/pip install --no-cache-dir -r requirements.txt

# Define the command to run when the container starts
CMD ["/bin/bash"]
