FROM node:22-bookworm

RUN apt-get update && apt-get install -y --no-install-recommends \
    # Core utilities
    git curl wget jq less file \
    ca-certificates openssh-client sudo \
    # Build tools
    build-essential \
    # Python
    python3 python3-pip python3-venv \
    # System inspection
    procps htop lsof strace \
    systemd \
    # Networking
    dnsutils net-tools iproute2 iputils-ping \
    tcpdump nmap iptables \
    # Disk & filesystem
    fdisk parted e2fsprogs dosfstools \
    # Text processing
    vim-tiny \
    && apt-get clean && rm -rf /var/lib/apt/lists/*

RUN npm install -g @anthropic-ai/claude-code

WORKDIR /workspace

COPY entry.sh /entry.sh
RUN chmod +x /entry.sh

ENTRYPOINT ["/entry.sh"]
CMD ["sleep", "infinity"]
