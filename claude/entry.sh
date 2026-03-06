#!/bin/bash
set -e

# Persist Claude Code config and history across container updates
mkdir -p /data/.claude
ln -sfn /data/.claude /root/.claude

touch /data/.bash_history
ln -sfn /data/.bash_history /root/.bash_history

# Git safe directory (host-mounted paths have different ownership)
if [ ! -f /data/.gitconfig ]; then
    git config --global --add safe.directory '*'
fi
ln -sfn /data/.gitconfig /root/.gitconfig

echo "Claude Code container ready."

exec "$@"
