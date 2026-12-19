FROM ubuntu:latest

ENV DEBIAN_FRONTEND=noninteractive \
    LAB_VERSION="1.2" \
    LANG=C.UTF-8

# Install essential CLI, networking, and Python tools for learning
RUN apt-get update && apt-get install -y --no-install-recommends \
    bash \
    curl \
    wget \
    git \
    vim \
    nano \
    tree \
    htop \
    jq \
    iputils-ping \
    net-tools \
    dnsutils \
    python3 \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# Copy study curriculum and tasks
WORKDIR /lab
COPY lab/ /lab/
COPY lab-cli.sh /usr/local/bin/lab
RUN chmod +x /usr/local/bin/lab

# Show welcome guide when opening an interactive shell
RUN echo '\nlab\n' >> /root/.bashrc

EXPOSE 8000

CMD ["bash"]
