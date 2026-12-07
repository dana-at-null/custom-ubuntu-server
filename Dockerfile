FROM ubuntu:24.04

# Prevent interactive prompts during package installation
ENV DEBIAN_FRONTEND=noninteractive

# Update and install essential server packages
RUN apt-get update && apt-get install -y --no-install-recommends \
    curl \
    ca-certificates \
    vim \
    net-tools \
    iputils-ping \
    && rm -rf /var/lib/apt/lists/*

# Create a non-root administrative user
RUN useradd -m -s /bin/bash ubuntu-admin

USER ubuntu-admin
WORKDIR /home/ubuntu-admin

CMD ["/bin/bash"]
