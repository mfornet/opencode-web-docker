#!/bin/sh
set -eu

: "${GIT_USER_NAME:?GIT_USER_NAME must be set}"
: "${GIT_USER_EMAIL:?GIT_USER_EMAIL must be set}"

mkdir -p /root/.ssh
chmod 700 /root/.ssh

git config --global user.name "${GIT_USER_NAME}"
git config --global user.email "${GIT_USER_EMAIL}"
git config --global --add safe.directory /workspace

if [ ! -f "${GIT_SSH_KEY_PATH:-/root/.ssh/id_ed25519}" ]; then
  ssh-keygen -t ed25519 \
    -C "${GIT_USER_EMAIL}" \
    -N "" \
    -f "${GIT_SSH_KEY_PATH:-/root/.ssh/id_ed25519}"
fi

if [ -f "${GIT_SSH_KEY_PATH:-/root/.ssh/id_ed25519}" ]; then
  chmod 600 "${GIT_SSH_KEY_PATH:-/root/.ssh/id_ed25519}"
fi

if [ -f "${GIT_SSH_KEY_PATH:-/root/.ssh/id_ed25519}.pub" ]; then
  chmod 644 "${GIT_SSH_KEY_PATH:-/root/.ssh/id_ed25519}.pub"
fi

if ! grep -q "github.com" /root/.ssh/known_hosts 2>/dev/null; then
  ssh-keyscan github.com >> /root/.ssh/known_hosts 2>/dev/null || true
fi
chmod 644 /root/.ssh/known_hosts 2>/dev/null || true

if [ -f "${GIT_SSH_KEY_PATH:-/root/.ssh/id_ed25519}" ]; then
  git config --global core.sshCommand "ssh -i ${GIT_SSH_KEY_PATH:-/root/.ssh/id_ed25519} -o IdentitiesOnly=yes"
fi

if [ -f "${GIT_SSH_KEY_PATH:-/root/.ssh/id_ed25519}.pub" ]; then
  echo "Git SSH public key:"
  cat "${GIT_SSH_KEY_PATH:-/root/.ssh/id_ed25519}.pub"
fi

exec opencode "$@"
