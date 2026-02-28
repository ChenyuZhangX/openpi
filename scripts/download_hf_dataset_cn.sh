#!/usr/bin/env bash
# Download Hugging Face dataset: behavior-1k/2025-challenge-demos
# Using hf-mirror.com (Chinese mainland mirror) to bypass connectivity issues.
#
# Usage:
#   bash scripts/download_hf_dataset_cn.sh [target_dir]
#
# If target_dir is not specified, defaults to ./data/2025-challenge-demos

set -euo pipefail

DATASET_REPO="behavior-1k/2025-challenge-demos"
TARGET_DIR="${1:-./data/2025-challenge-demos}"

export HF_ENDPOINT="https://hf-mirror.com"

# ---------------------------------------------------------------------------
# Method 1: huggingface-cli (recommended)
# ---------------------------------------------------------------------------
echo "============================================================"
echo " Method 1: huggingface-cli download"
echo "============================================================"
echo ""
echo "# Step 1 — Install dependencies (run once)"
echo "pip install -U huggingface_hub hf_transfer"
echo ""
echo "# Step 2 — Set mirror endpoint + enable fast transfer"
echo "export HF_ENDPOINT=https://hf-mirror.com"
echo "export HF_HUB_ENABLE_HF_TRANSFER=1"
echo ""
echo "# Step 3 — Download the full dataset"
echo "huggingface-cli download --repo-type dataset --local-dir ${TARGET_DIR} ${DATASET_REPO}"
echo ""

# ---------------------------------------------------------------------------
# Method 2: git clone via mirror
# ---------------------------------------------------------------------------
echo "============================================================"
echo " Method 2: git clone via mirror"
echo "============================================================"
echo ""
echo "# Make sure git-lfs is installed"
echo "# Ubuntu/Debian:  sudo apt install git-lfs"
echo "# macOS:          brew install git-lfs"
echo "git lfs install"
echo ""
echo "git clone https://hf-mirror.com/datasets/${DATASET_REPO} ${TARGET_DIR}"
echo ""

# ---------------------------------------------------------------------------
# Method 3: Python API
# ---------------------------------------------------------------------------
echo "============================================================"
echo " Method 3: Python huggingface_hub API"
echo "============================================================"
cat << 'PYEOF'

import os
os.environ["HF_ENDPOINT"] = "https://hf-mirror.com"

from huggingface_hub import snapshot_download

snapshot_download(
    repo_id="behavior-1k/2025-challenge-demos",
    repo_type="dataset",
    local_dir="./data/2025-challenge-demos",
    # resume_download=True,          # auto-resume on interruption
    # max_workers=8,                  # parallel download threads
)

PYEOF

# ---------------------------------------------------------------------------
# Actually run the download (Method 1)
# ---------------------------------------------------------------------------
read -rp "Run download now with huggingface-cli? [y/N] " confirm
if [[ "${confirm}" =~ ^[Yy]$ ]]; then
    pip install -U huggingface_hub hf_transfer 2>/dev/null || true
    export HF_HUB_ENABLE_HF_TRANSFER=1
    mkdir -p "${TARGET_DIR}"
    huggingface-cli download \
        --repo-type dataset \
        --local-dir "${TARGET_DIR}" \
        "${DATASET_REPO}"
    echo ""
    echo "Download complete → ${TARGET_DIR}"
fi
