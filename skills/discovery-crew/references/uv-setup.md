# Discovery Crew Reference — Isolated `uv` Setup (`uv-setup.md`)

Read this file **ONLY after receiving explicit PI approval** in the main conversation to install suite-local `uv 0.13.12` when neither user `uv` nor an immutable container image is available.

---

## Install Commands (run ONLY after explicit PI consent)

### Linux / macOS
```bash
BASE="$HOME/.local/share/epistemic-agent-contracts"
curl -LsSf https://astral.sh/uv/0.13.12/install.sh | env \
  UV_INSTALL_DIR="$BASE/bin" \
  UV_PYTHON_INSTALL_DIR="$BASE/python" \
  UV_CACHE_DIR="$BASE/cache" \
  UV_TOOL_DIR="$BASE/tools" \
  UV_NO_MODIFY_PATH=1 sh
```

### Windows (PowerShell)
```powershell
$Base = Join-Path $env:LOCALAPPDATA "epistemic-agent-contracts"
$env:UV_INSTALL_DIR = Join-Path $Base "bin"
$env:UV_PYTHON_INSTALL_DIR = Join-Path $Base "python"
$env:UV_CACHE_DIR = Join-Path $Base "cache"
$env:UV_TOOL_DIR = Join-Path $Base "tools"
$env:UV_NO_MODIFY_PATH = "1"
irm https://astral.sh/uv/0.13.12/install.ps1 | iex
```

## Mandatory Runtime Environment Variables

Every invocation of the suite-local binary MUST pass the same `UV_PYTHON_INSTALL_DIR`, `UV_CACHE_DIR`, and `UV_TOOL_DIR` inside that single folder together with `--python-preference only-managed`, so nothing is ever written to host Python, `~/.local/share/uv`, `~/.cache/uv`, or `PATH`.
