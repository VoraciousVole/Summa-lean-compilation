#!/usr/bin/env bash
set -euo pipefail

# Idempotent WSL2 Ubuntu bootstrap script for Summa-lean-compilation.
# Run inside WSL2 Ubuntu from the repo root cloned on native Linux ext4 (e.g., ~/Summa-lean-compilation).

LEAN_TOOLCHAIN_TARGET="leanprover/lean4:v4.36.0"
REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

echo "=== Summa-lean-compilation Homelab WSL2 Bootstrap ==="
echo "Repo root: ${REPO_ROOT}"

# Guard against running on slow Windows NTFS mount (/mnt/c/, /mnt/d/, etc.)
if [[ "${REPO_ROOT}" == /mnt/* ]]; then
  echo "ERROR: Repository is mounted under ${REPO_ROOT} (Windows NTFS /drvfs)." >&2
  echo "Clone into native WSL2 ext4 instead (e.g., ~/Summa-lean-compilation) for 2x-4x faster Lean builds." >&2
  exit 1
fi

echo "--- Hardware Summary ---"
uname -a
if command -v lscpu >/dev/null 2>&1; then
  lscpu | grep -E "Architecture|Model name|CPU\(s\)|Thread\(s\) per core|Core\(s\) per socket" || true
fi
NPROC="$(nproc)"
FREE_MEM="$(free -h)"
DISK_FREE="$(df -h "${REPO_ROOT}")"
echo "nproc=${NPROC}"
echo "${FREE_MEM}"
echo "${DISK_FREE}"

# Adaptive concurrency formula: clamp(2, nproc - 2, 12)
MAX_WORKERS=$((NPROC - 2))
if (( MAX_WORKERS < 2 )); then
  MAX_WORKERS=2
elif (( MAX_WORKERS > 12 )); then
  MAX_WORKERS=12
fi

# Install required OS packages idempotently (skip apt if already present)
MISSING_PKGS=()
for cmd_pkg in "gcc:build-essential" "curl:curl" "git:git" "jq:jq" "python3:python3" "z3:z3"; do
  cmd="${cmd_pkg%%:*}"
  pkg="${cmd_pkg##*:}"
  if ! command -v "${cmd}" >/dev/null 2>&1; then
    MISSING_PKGS+=("${pkg}")
  fi
done
if ! python3 -m venv --help >/dev/null 2>&1; then
  MISSING_PKGS+=("python3-venv")
fi
if ! command -v pip3 >/dev/null 2>&1 && ! python3 -m pip --version >/dev/null 2>&1; then
  MISSING_PKGS+=("python3-pip")
fi

if (( ${#MISSING_PKGS[@]} > 0 )); then
  echo "--- Installing missing apt packages: ${MISSING_PKGS[*]} ---"
  sudo apt-get update -qq
  sudo DEBIAN_FRONTEND=noninteractive apt-get install -y "${MISSING_PKGS[@]}"
else
  echo "--- All required apt packages already installed ---"
fi

# Install elan & pin Lean 4 toolchain if missing
export PATH="${HOME}/.elan/bin:${PATH}"
if ! command -v elan >/dev/null 2>&1; then
  echo "--- Installing elan (Lean 4 version manager) ---"
  curl -fsSL https://raw.githubusercontent.com/leanprover/elan/master/elan-init.sh | sh -s -- -y --default-toolchain "${LEAN_TOOLCHAIN_TARGET}"
else
  echo "--- elan already installed: $(elan --version) ---"
  elan toolchain install "${LEAN_TOOLCHAIN_TARGET}"
  elan default "${LEAN_TOOLCHAIN_TARGET}"
fi

# Verify versions
echo "--- Toolchain Check ---"
echo "elan:    $(elan --version)"
echo "lean:    $(lean --version)"
echo "lake:    $(lake --version)"
echo "python3: $(python3 --version)"
echo "z3:      $(z3 --version)"
echo "git:     $(git --version)"

echo ""
echo "[HOMELAB WSL2 READY] nproc=${NPROC} MAX_LEAF_LEAN_WORKERS=${MAX_WORKERS} lean=${LEAN_TOOLCHAIN_TARGET} path=${REPO_ROOT}"
echo "Add ~/.elan/bin to your shell PATH if not already sourced: source \"\${HOME}/.elan/env\""
