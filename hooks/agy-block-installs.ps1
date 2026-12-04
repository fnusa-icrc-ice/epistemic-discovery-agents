# Zero-dependency PreToolUse guard for Antigravity on Windows (PowerShell fallback).
# Reads Antigravity PreToolUse JSON on stdin, emits JSON decision on stdout, exits 0.

$raw = [Console]::In.ReadToEnd()
if ([string]::IsNullOrWhiteSpace($raw)) {
  Write-Output '{"decision":"allow"}'
  exit 0
}

try {
  $data = $raw | ConvertFrom-Json
  $cmd = [string]$data.toolCall.args.CommandLine
} catch {
  $cmd = $raw
}

if ([string]::IsNullOrWhiteSpace($cmd)) {
  Write-Output '{"decision":"allow"}'
  exit 0
}

$forbiddenAll = '(^|[;&|(`\s])(pip3?\s+(install|uninstall|download|wheel)|pipx\s+install|easy_install|python3?\s+[^;&|]*-m\s+pip|uv\s+pip\s+(install|uninstall|sync)|(conda|mamba|micromamba)\s+(install|create|update|remove)|brew\s+(install|reinstall|upgrade|uninstall)|(apt|apt-get|dnf|yum|zypper|apk)\s+(install|upgrade|dist-upgrade|add|remove)|pacman\s+-S|(winget|choco|scoop)\s+(install|upgrade|uninstall)|sudo(\s|$)|doas\s|su\s+(-|[a-zA-Z0-9_])|(npm|pnpm|yarn)\s+(install|add|i)\s+[^;&|]*(-g|--global)|cargo\s+install|gem\s+install)'

if ($cmd -match $forbiddenAll) {
  Write-Output '{"decision":"deny","reason":"Blocked by epistemic-agent-contracts hook: package managers (pip, conda, brew, apt, winget, choco, etc.) and sudo are forbidden. Use existing or PI-approved isolated uv only."}'
  exit 0
}

$installerAsk = '(astral\.sh/uv|install\.sh|install\.ps1|uv\s+(python|tool|self)\s+(install|upgrade|update))'

if ($cmd -match $installerAsk) {
  Write-Output '{"decision":"force_ask","reason":"Installing isolated uv requires explicit PI confirmation in the main conversation (isolated agents must never install software)."}'
  exit 0
}

Write-Output '{"decision":"allow"}'
exit 0
