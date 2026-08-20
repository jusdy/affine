#!/usr/bin/env bash
# Idempotent Cloud Agent bootstrap for the Affine project.
set -euo pipefail

# 1) Install the uv package manager if it is not already available.
#    uv also provisions the pinned interpreter (Python >=3.9,<3.12), so the
#    base image's system Python version does not matter.
if ! command -v uv >/dev/null 2>&1; then
  curl -LsSf https://astral.sh/uv/install.sh | sh
fi
export PATH="$HOME/.local/bin:$PATH"

# 2) Create/refresh the project virtualenv (.venv) from the committed lockfile
#    and install the editable `affine` package. Re-running is a no-op when the
#    environment already matches uv.lock.
uv sync
