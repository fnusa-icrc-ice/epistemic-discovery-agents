#!/bin/sh
# Zero-dependency PreToolUse guard for Claude Code (no python, no jq).
# Blocks package managers and privilege escalation for all agents,
# and blocks ALL installers (including uv installer scripts) for subagents.
# Exit 0 = allow, Exit 2 = block (stderr shown to agent).

PAYLOAD="$(cat)"

extract_json_string() {
  key="$1"
  printf '%s' "$PAYLOAD" | awk -v k="\"$key\"" '
    BEGIN { RS = "\0" }
    {
      s = $0
      pos = index(s, k)
      if (pos == 0) exit
      s = substr(s, pos + length(k))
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
  '
}

CMD="$(extract_json_string command)"
AGENT_TYPE="$(extract_json_string agent_type)"

# Nothing to inspect
[ -z "$CMD" ] && exit 0

# Pattern 1: Forbidden package managers, system Python mutation, privilege escalation (ALL agents)
FORBIDDEN_ALL='(^|[;&|(`[:space:]])(pip3?[[:space:]]+(install|uninstall|download|wheel)|pipx[[:space:]]+install|easy_install|python3?[[:space:]][^;&|]*-m[[:space:]]+pip|uv[[:space:]]+pip[[:space:]]+(install|uninstall|sync)|(conda|mamba|micromamba)[[:space:]]+(install|create|update|remove)|brew[[:space:]]+(install|reinstall|upgrade|uninstall)|(apt|apt-get|dnf|yum|zypper|apk)[[:space:]]+(install|upgrade|dist-upgrade|add|remove)|pacman[[:space:]]+-S|(winget|choco|scoop)[[:space:]]+(install|upgrade|uninstall)|sudo([[:space:]]|$)|doas[[:space:]]|su[[:space:]]+(-|[[:alnum:]_])|(npm|pnpm|yarn)[[:space:]]+(install|add|i)[[:space:]][^;&|]*(-g|--global)|cargo[[:space:]]+install|gem[[:space:]]+install)'

if printf '%s\n' "$CMD" | grep -Eq "$FORBIDDEN_ALL"; then
  printf 'Blocked by epistemic-agent-contracts hook: package managers (pip, conda, brew, apt, winget, choco, etc.) and sudo are forbidden. Use existing or PI-approved isolated uv only.\n' >&2
  exit 2
fi

# Pattern 2: Any installer script or uv self/python/tool install is forbidden for subagents
if [ -n "$AGENT_TYPE" ]; then
  FORBIDDEN_SUBAGENT='(astral\.sh/uv|install\.sh|install\.ps1|uv[[:space:]]+(python|tool|self)[[:space:]]+(install|upgrade|update))'
  if printf '%s\n' "$CMD" | grep -Eq "$FORBIDDEN_SUBAGENT"; then
    printf 'Blocked by epistemic-agent-contracts hook: isolated subagent (%s) must never install software (including uv). Return UNDECIDED with a reproducible PEP 723 script.\n' "$AGENT_TYPE" >&2
    exit 2
  fi
fi

exit 0
