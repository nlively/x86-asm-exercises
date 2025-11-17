FROM ubuntu:22.04

# Install build tools for x86_64 assembly
RUN apt-get update && apt-get install -y \
    nasm \
    binutils \
    build-essential \
    gdb \
    vim \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /workspace

# Default command keeps container running
CMD ["/bin/bash"]
