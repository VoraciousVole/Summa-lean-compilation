# Reproduction Guide — `Summa-lean-compilation`

## 1. Windows Homelab Setup (WSL2 Ubuntu 24.04)

> **Critical Performance Rule:** On Windows, **always** clone and build inside WSL2's native Linux `ext4` filesystem (`~/Summa-lean-compilation`). **Never** place the repository or `.lake/` cache under `/mnt/c/` (NTFS `drvfs` degrades Lean `.olean` I/O severely and slows `lake build` by 2×–4×).

1. **Install WSL2 Ubuntu 24.04** (one-time, in **Administrator PowerShell**):
   ```powershell
   wsl --install -d Ubuntu-24.04
   ```
   *(If WSL2 was not previously enabled, Windows will prompt for one quick reboot to finalize virtualization before Ubuntu initializes.)*
2. **Clone into native WSL2 `ext4` and run the bootstrap script:**
   ```bash
   git clone https://github.com/VoraciousVole/Summa-lean-compilation.git ~/Summa-lean-compilation
   cd ~/Summa-lean-compilation
   bash scripts/bootstrap_wsl_homelab.sh
   ```
   `bootstrap_wsl_homelab.sh` checks your hardware (`lscpu`, `nproc`, `free -h`, `df -h`), confirms you are on native Linux filesystem (not `/mnt/c/`), installs required system tools (`build-essential`, `curl`, `git`, `jq`, `python3-venv`, `python3-pip`, `z3`), installs `elan` pinned to `leanprover/lean4:v4.36.0`, and prints the recommended `MAX_LEAF_LEAN_WORKERS` concurrency cap.

---

## 2. Rebuilding From Scratch (Populated After Phases 0–4)

Once Phases 0–4 scripts are committed, cold reproduction follows:

```bash
# 1. Activate Python environment & install pinned packages
python3 -m venv .venv && source .venv/bin/activate
pip install -r requirements.txt

# 2. Fetch public-domain bilingual Summa corpus & verify SHA-256 lockfile
python3 scripts/acquire_and_align_summa.py

# 3. Rebuild full citation DAG, QuestionBlocks, CCC@b373d6c citation bridge & physics-invariance audit JSON
python3 scripts/build_summa_graph.py
python3 scripts/run_physics_invariance_audit.py

# 4. Compile Lean 4 formalization & run automated phase gatekeeper
lake build
python3 scripts/verify_gate.py --phase 4

# 5. Print empirical token & completion-cost summary
python3 scripts/token_tracker.py --report
```

## 3. Data & Open-Source Hygiene

- Bulk source downloads (`data/raw/`) and normalized corpus JSONL (`data/normalized/`) are `.gitignore`d to keep the Git repository lean and fast.
- `data/provenance.lock.json`, `data/lexicon/thomistic_lexicon.json`, `data/graph/**`, and `data/telemetry/**` remain tracked for deterministic cold verification and auditability.
