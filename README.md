# opencode-web-docker

Runs OpenCode Web in Docker with a mounted project workspace and persistent Docker volumes.

## Setup

Set these in `.env`:

```env
GIT_USER_NAME=Your Name
GIT_USER_EMAIL=you@example.com
```

Optionally change:

```env
OPENCODE_PROJECT_DIR=./example
```

## Start

```bash
docker compose up -d --build
```

The web UI is exposed only to other Docker containers on port `4096`.

## SSH Key

On first startup, the container generates an SSH key in `/root/.ssh` and prints the public key in the container logs:

```bash
docker logs opencode-web
```

Add that public key to your GitHub account SSH keys.
