# Codes, Gates & Guardrails Reference

A single-page lookup for every code used across the team. No code space overlaps with another.

**Wiki navigation:** [Architecture](README.md) · [Role Catalog](roles.md) · [Theoretical Foundations](theory.md) · [Codes & Guardrails](reference.md) · [Worked Example](walkthrough.md)

---

## 1. Inquisitor Gates (`K1`–`K7` & `KP`)

Executed in order, cheapest first; **first failure decides** (no `K6` web search runs on cards already killed/revised at `K1`–`K5`):

| Code | Gate | Decisive Question | Outcome on Failure |
|---|---|---|---|
| **K1** | Restatement | Stripped of jargon, does a specific non-trivial claim survive? | `KILL` |
| **K2** | Mechanism | Is the causal/algorithmic carrier named in one sentence? | `KILL` |
| **K3** | Boundary | Does the claim state a sharp, non-trivial regime where it fails? | `KILL` |
| **K4** | Circularity & leakage | Does establishing the claim presuppose its own output or leak test data? | `KILL` or `REVISE` |
| **K5** | Falsifiable consequence | Is there a concrete observation that would kill it? | `KILL` (no mechanism) / `REVISE` (missing threshold only) |
| **K6** | Prior art & consistency | Already known, neighbouring precedent, or contradicting `E1` evidence? | `KILL` / `REVISE` / `PASS (re-labelled as premise)` |
| **K7** | Cheapest disproof | Can it be falsified within ~1 week? Formally decidable → `ESCALATE → prover`. | `KILL` or `ESCALATE → prover` |
| **KP** | Prominence ≤ grade | Does every `curator` Part B slot respect the `T1`–`T3` vs. `C1`–`C4` ceiling? | `KILL` / `REVISE` / `PASS` |

---

## 2. Heretic Gates (`G1`–`G7`) & Operators (`O1`–`O7`)

- **Gates:** `G1` Renaming + SMT 1-to-1 consistency · `G2` Named operator + preserved/lost invariant · `G3` Non-trivial disanalogy · `G4` Executability (no circularity) · `G5` Emergent falsifiable prediction · `G6` Prior art + `Source domain ∉ handoff zone` · `G7` Cheapest disproof (or `ESCALATE → prover`).
- **Operators:** `O1` Lifting (abstraction) · `O2` Reparametrisation · `O3` Change of carrier · `O4` Figure/ground inversion · `O5` Change of scale/level · `O6` Status promotion (axiom) · `O7` Relational transposition.
- **Ambition modes:** `E` Precedent transfer (`craftsman`) · `T` Cross-domain structural transfer (`heretic`, default) · `X` Transformational — must overturn an audited convention (`heretic`).

---

## 3. Evidence, Claim & Prominence Scales

| Evidence (`librarian`) | Claim Grade (`arbiter`) | Allowed Prominence Tiers (`curator` / `Gate KP`) |
|---|---|---|
| **E1** Replicated across independent groups / preregistered | **C1 Demonstrated** (preregistered primary, clean controls, replicated) | **T1** Headline (Title, Abstract result, Discussion opening, Conclusion), **T2**, **T3** |
| **E2** Single strong study / consistent corpus | **C2 Supported** (primary result, single setting) | **T1** *only if marked `primary` in Part B*, **T2**, **T3** |
| **E3** Preliminary / small / indirect | **C3 Suggested** (secondary, exploratory, or synthetic-only) | **T2** Body (Results primary, Discussion interpretation), **T3** |
| **E4** Expert opinion / mechanistic plausibility | **C4 Hypothesis** (untested survivor card) | **T3** Supporting only (secondary Results, Limitations, supplement) |

---

## 4. Technical Safety Guardrails (`uv` Isolation & `PreToolUse` Hooks)

1. **Zero silent installs:** no skill or agent installs software on its own. When `uv` is missing in Claude Code or Antigravity, `discovery-crew` asks the PI in the main conversation (pinned `uv 0.13.12`, exact folder, reason, ~250–700 MB footprint, single-folder uninstall) before installing.
2. **Single-folder containment (`UV_NO_MODIFY_PATH=1`):** suite-local `uv`, managed Python `3.12`, and package cache live exclusively inside `~/.local/share/epistemic-agent-contracts/` (Linux/macOS) or `%LOCALAPPDATA%\epistemic-agent-contracts` (Windows). System Python (`/usr/bin/python3`, Homebrew, Conda) and shell profiles are never touched.
3. **Reproducibility:** `prover` pins exact packages (`sympy==1.14.0`, `mpmath==1.3.0`, `numpy==2.2.6`) and emits a runnable PEP 723 script in every verdict (`PROVED`, `REFUTED`, or `UNDECIDED`). `bureaucrat` executes study code via `uv run --frozen` against the `uv.lock` SHA-256 frozen at Checkpoint 4.
4. **Zero-dependency `PreToolUse` hooks:**
   - **Claude Code (`hooks/hooks.json` → `hooks/block-installs.sh`):** pure POSIX `sh` (no Python, no `jq`). Hard-blocks (`exit 2`) `pip`, `conda`, `mamba`, `brew`, `apt`, `dnf`, `pacman`, `winget`, `choco`, `sudo`, and global package installs for all agents, and blocks all installer scripts (including `uv`) for any subagent.
   - **Antigravity (`hooks.json` → `hooks/agy-block-installs.sh` / `.ps1`):** hard-denies (`"decision":"deny"`) forbidden package managers and `sudo`, and forces interactive user confirmation (`"decision":"force_ask"`) on `uv` installer commands.
