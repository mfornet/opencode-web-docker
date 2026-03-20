FROM ghcr.io/anomalyco/opencode:latest

RUN apk add --no-cache \
    bash \
    build-base \
    ca-certificates \
    curl \
    git \
    jq \
    less \
    nodejs \
    npm \
    openssh-client \
    python3 \
    py3-pip \
    ripgrep

COPY docker-entrypoint.sh /usr/local/bin/docker-entrypoint.sh

RUN chmod +x /usr/local/bin/docker-entrypoint.sh

RUN curl -LsSf https://astral.sh/uv/install.sh | sh \
    && mv /root/.local/bin/uv /usr/local/bin/uv \
    && mv /root/.local/bin/uvx /usr/local/bin/uvx
