#!/usr/bin/env bash
set -euo pipefail
if [[ -d .git ]]; then
  echo "This directory is already a Git repository."
  exit 0
fi
git init
git add .
git commit -m "Initial GDB course scaffold"
echo "Repository initialised."
