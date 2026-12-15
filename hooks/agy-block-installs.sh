#!/bin/sh
# Zero-dependency PreToolUse guard for Antigravity on Linux/macOS (and Windows Git Bash).
# Reads Antigravity PreToolUse JSON on stdin, emits JSON decision on stdout, exits 0.

PAYLOAD="$(cat)"

CMD="$(printf '%s' "$PAYLOAD" | awk '
  BEGIN { RS = "\0" }
  {
    s = $0
    pos = index(s, "\"CommandLine\"")
    if (pos == 0) exit
    s = substr(s, pos + 13)
    if (match(s, /^[[:space:]]*:[[:space:]]*"/)) {
      s = substr(s, RLENGTH + 1)
      out = ""
      i = 1
      n = length(s)
      while (i <= n) {
        c = substr(s, i, 1)
        if (c == "\\") {
          nxt = substr(s, i + 1, 1)
          if (nxt == "n") out = out "\n"
          else if (nxt == "t") out = out "\t"
          else if (nxt == "r") out = out "\r"
          else out = out nxt
          i += 2
        } else if (c == "\"") {
          break
        } else {
          out = out c
          i += 1
        }
      }
      printf "%s", out
    }
  }
')"

if [ -z "$CMD" ]; then
  printf '{"decision":"allow"}\n'
  exit 0
fi

FORBIDDEN_ALL='(^|[;&|(`[:space:]])(pip3?[[:space:]]+(install|uninstall|download|wheel)|pipx[[:space:]]+install|easy_install|python3?[[:space:]][^;&|]*-m[[:space:]]+pip|uv[[:space:]]+pip[[:space:]]+(install|uninstall|sync)|(conda|mamba|micromamba)[[:space:]]+(install|create|update|remove)|brew[[:space:]]+(install|reinstall|upgrade|uninstall)|(apt|apt-get|dnf|yum|zypper|apk)[[:space:]]+(install|upgrade|dist-upgrade|add|remove)|pacman[[:space:]]+-S|(winget|choco|scoop)[[:space:]]+(install|upgrade|uninstall)|sudo([[:space:]]|$)|doas[[:space:]]|su[[:space:]]+(-|[[:alnum:]_])|(npm|pnpm|yarn)[[:space:]]+(install|add|i)[[:space:]][^;&|]*(-g|--global)|cargo[[:space:]]+install|gem[[:space:]]+install)'

if printf '%s\n' "$CMD" | grep -Eq "$FORBIDDEN_ALL"; then
  printf '{"decision":"deny","reason":"Blocked by epistemic-agent-contracts hook: package managers (pip, conda, brew, apt, winget, choco, etc.) and sudo are forbidden. Use existing or PI-approved isolated uv only."}\n'
  exit 0
fi

INSTALLER_ASK='(astral\.sh/uv|install\.sh|install\.ps1|uv[[:space:]]+(python|tool|self)[[:space:]]+(install|upgrade|update))'

if printf '%s\n' "$CMD" | grep -Eq "$INSTALLER_ASK"; then
  printf '{"decision":"force_ask","reason":"Installing isolated uv requires explicit PI confirmation in the main conversation (isolated agents must never install software)."}\n'
  exit 0
fi

printf '{"decision":"allow"}\n'
exit 0
