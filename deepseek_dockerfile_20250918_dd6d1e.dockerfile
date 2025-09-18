FROM mcr.microsoft.com/vscode/devcontainers/dart:latest

RUN apt-get update && apt-get install -y \
    libglu1-mesa \
    && rm -rf /var/lib/apt/lists/*

# تثبيت Flutter
RUN git clone https://github.com/flutter/flutter.git /usr/local/flutter --depth 1
ENV PATH="$PATH:/usr/local/flutter/bin"