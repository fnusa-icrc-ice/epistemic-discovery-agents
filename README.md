# Epistemic Agent Contracts

A research team of 14 AI skills and 3 blind agents bound by **epistemic contracts** — each role is defined by what it is allowed to assert, not by scientific field. The human principal investigator (PI) decides direction at six fixed checkpoints.

> [!WARNING]
> **Do not submit patient data (PHI), personally identifiable information (PII), or confidential records** to cloud AI tools. Anything an agent reads is sent to the model provider.

> [!CAUTION]
> **Use at your own risk:** This package is provided "as is", without warranty of any kind. The authors accept no responsibility or liability for data loss, system damage, or any other damages arising from using this package (see [`LICENSE`](LICENSE), Sections 7–8).

---

## Documentation (Wiki)

- **[Architecture & Workflow (`docs/README.md`)](docs/README.md)** — diagram of all 14 skills, 3 blind agents, 5 cells, 6 PI checkpoints, and handoff boundaries.
- **[Role Catalog (`docs/roles.md`)](docs/roles.md)** — what each role may assert, what it forbids, and its inputs/outputs.
- **[Theoretical Foundations (`docs/theory.md`)](docs/theory.md)** — TRIZ, Gentner's Structure-Mapping Theory, BVSR/falsification, blinding, and AGM belief revision.
- **[Codes, Gates & Guardrails (`docs/reference.md`)](docs/reference.md)** — single-page cheat sheet for `K1`–`K7`, `KP`, `G1`–`G7`, `C1`–`C4`, `E1`–`E4`, `T1`–`T3`, `uv` isolation, and hooks.
- **[Worked Example (`docs/walkthrough.md`)](docs/walkthrough.md)** — one compact end-to-end walkthrough from raw problem to manuscript passage.

---

## Installation

Choose the platform you already use. Full blind isolation (`blind-inquisitor`, `blind-prover`, `blind-librarian`) requires **Claude Code** or **Antigravity**. Web interfaces run skills in a single shared chat without hard context isolation.

| Platform | Requirements | Blind agents | Install method |
|---|---|---|---|
| **Claude Code** *(full)* | Paid Claude plan | Yes | Plugin command |
| **Antigravity** *(full)* | Google account | Yes | Plugin CLI |
| **Claude Web** *(chat only)* | Free or paid Claude account | No | Marketplace (paid) or `.zip` upload (free) |
| **Gemini Web** *(chat only)* | Google account (18+) | No | `.zip` upload |

### 1. Claude Code

In a Claude Code session:

```text
/plugin marketplace add fnusa-icrc-ice/epistemic-discovery-agents
/plugin
```

Select `epistemic-agent-contracts`, install it, then run `/reload-plugins` (or restart Claude Code).

CLI alternative:

```bash
claude plugin marketplace add fnusa-icrc-ice/epistemic-discovery-agents
claude plugin install epistemic-agent-contracts@epistemic-agent-contracts
```

### 2. Antigravity

```bash
agy plugin install https://github.com/fnusa-icrc-ice/epistemic-discovery-agents
agy plugin list
```

If installed manually in Antigravity IDE, copy `skills/` into `~/.gemini/config/skills/` (global) or `<project>/.agents/skills/` (project-only). Note that manual skill-only copy omits the blind agents and install-guard hooks.

### 3. Claude Web (`claude.ai`)

1. Enable **Settings › Capabilities › Code execution and file creation** (once).
2. **Paid plan:** open **Customize › Plugins › Add › Add marketplace**, enter `fnusa-icrc-ice/epistemic-discovery-agents`, add **Epistemic Agent Contracts**, and enable **Sync automatically**.
3. **Free plan:** download `skills-web.zip` from **Releases › Latest**, unzip it, and upload each `.zip` file inside `skills-web/for-claude/` under **Customize › Skills › Create skill › Upload a skill** (do not unzip the inner `.zip` files).

### 4. Gemini Web (`gemini.google.com`)

1. Download `skills-web.zip` from **Releases › Latest** and unzip it.
2. Open **Customize › Skills › Create › Upload** and upload each `.zip` file inside `skills-web/for-gemini/` (on macOS, upload the `.zip` files directly — unzipped folders contain `.DS_Store` files that fail upload).

---

## Quick Start

Start a new session and describe your research problem:

```text
Convene discovery-crew on this problem: <your problem description>
```

The crew runs `blind-librarian` (domain grounding pack) and `detective` (hint-stripped problem dossier + `handoff zone`) first, then stops at **Checkpoint 1** for your approval before generating or designing anything.

Skills are written in English for universal use and automatically respond in whichever language you write.

---

## Python Execution in Claude Code and Antigravity (`uv`)

Computational roles (`prover` and `bureaucrat`) require **`uv`** to run Python in isolation without touching your system Python (macOS, Linux, or Windows).

- **No silent installs:** no agent installs software on its own. Blind agents never install anything, and bundled `PreToolUse` hooks block `pip`, `conda`, `mamba`, `brew`, `apt`, `dnf`, `pacman`, `winget`, `choco`, and `sudo`.
- **Consent first:** if you already have `uv` on `PATH`, the crew uses it. If `uv` is missing, `discovery-crew` asks in the main conversation — stating the pinned version (`uv 0.13.12`), exact target directory, reason, disk footprint (~250–350 MB for `prover`; ~500–700 MB with empirical libraries for `bureaucrat`), and uninstall command — and installs only after your explicit approval.
- **Single self-contained directory (no `PATH` or shell profile changes):**
  - Linux & macOS: `~/.local/share/epistemic-agent-contracts/`
  - Windows: `%LOCALAPPDATA%\epistemic-agent-contracts`
  The `uv` binary, managed Python, and package cache stay inside this folder.
- **Uninstall `uv`:** delete that single folder (`rm -rf ~/.local/share/epistemic-agent-contracts` on Linux/macOS; remove `%LOCALAPPDATA%\epistemic-agent-contracts` on Windows).
- **If you decline installation:** nothing is installed and system Python is never invoked. `prover` returns `UNDECIDED` together with a self-contained reproducible PEP 723 script you can run elsewhere.

---

## Updating, Uninstalling & Troubleshooting

| Platform | Update | Uninstall |
|---|---|---|
| Claude Code | `/plugin marketplace update` | `/plugin` › select plugin › Uninstall |
| Antigravity | `agy plugin install https://github.com/fnusa-icrc-ice/epistemic-discovery-agents` | `agy plugin uninstall epistemic-agent-contracts` |
| Claude Web (paid) | Automatic (`Sync automatically`) | Customize › Plugins › Remove |
| Claude Web (free) / Gemini Web | Delete old skill and re-upload `.zip` | Customize › Skills › Delete |

Common issues:
- **Skills menu missing on Claude Web:** enable **Settings › Capabilities › Code execution and file creation**.
- **Plugin not visible after install:** run `/reload-plugins` in Claude Code, or `agy plugin enable epistemic-agent-contracts` in Antigravity.
- **Skill not triggered automatically:** type `/` in chat and pick the skill by name (e.g. `/discovery-crew`, `/inquisitor`, `/prover`).

---

## Citation & License

- **Citation:** see [`CITATION.cff`](CITATION.cff) (or click **Cite this repository** on GitHub).
- **License:** [Apache-2.0](LICENSE) — © 2026 Jakub Hejc, International Clinical Research Center, St. Anne's University Hospital.
- **Feedback:** open an issue on GitHub or write to `jakub.hejc@fnusa.cz` (never include patient or confidential data).
