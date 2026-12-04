# Changelog

Versions follow the `version` field in `.claude-plugin/plugin.json` and `.antigravity-plugin/plugin.json`.

## 0.2.0b · Initial public beta (2026-12-04)

Initial public pre-benchmark beta release of **Epistemic Agent Contracts**.

- **14 role skills (`skills/`):**
  - Orchestration: `discovery-crew` (6 fixed PI checkpoints, domain protocol, isolated `uv` consent protocol).
  - Framing & grounding: `detective` (hint-stripped dossier, technical → physical TRIZ contradiction, SMT 1-to-1 check, `handoff zone`), `librarian` (cited domain grounding pack with `E1`–`E4` grades, symmetric vs. asymmetric dispute handling, file-drawer checks).
  - Generation: `craftsman` (Mode E verified precedent transfer + Practical Annex), `heretic` (Modes T/X cross-domain analogies, operators `O1`–`O7`, gates `G1`–`G7`, bare `H5` handoff).
  - Filtering & formal verification: `inquisitor` (ordered gates `K1`–`K7`, Methodology review, Gate `KP` prominence check, conditional diagnostic re-check), `prover` (machine-checked proofs/counterexamples with pinned packages and reproducible PEP 723 scripts).
  - Empirical cell: `saboteur` (cheapest-disproof preregistration + `uv.lock` spec + bare `H8` handoff), `bureaucrat` (`uv run --frozen` execution, deviation log, exploratory quarantine, bare `H10` handoff), `arbiter` (graded claims table `C1`–`C4`).
  - Writing cell: `curator` (4-part skeleton, self-contained 6-column Part B with `Primary status` and `T1`–`T3` tiers, Checkpoint 6 figure-plan gate), `copyeditor` (restrained scientific prose bound by claims table & skeleton + `Claim-to-Row Mapping`).
  - Provenance & context hygiene: `bookkeeper` (strictly append-only archive with preregistration + `uv.lock` SHA-256 locks), `janitor` (read-only phase-boundary working state brief: `ACTIVE` / `SUPERSEDED` / `RETRACTED` / `OPEN`).
- **3 blind agents (`agents/` for Antigravity, `claude-agents/` for Claude Code):** `blind-inquisitor`, `blind-prover`, and `blind-librarian`, starting in an empty context with bare context-free inputs only.
- **Safety guardrails:** shared `rules/AGENTS.md`, consent-gated single-folder `uv` (`0.13.12`) isolation without modifying `PATH` or system Python, and zero-dependency `PreToolUse` hooks (`hooks/hooks.json` for Claude Code, root `hooks.json` for Antigravity) blocking `pip`, `conda`, `mamba`, `brew`, `apt`, `dnf`, `pacman`, `winget`, `choco`, `sudo`, and subagent installers.
- **Documentation & packaging:** concise English `README.md`, 5-page wiki in `docs/` (`README.md`, `roles.md`, `theory.md`, `reference.md`, `walkthrough.md`), `Apache-2.0` license, `CITATION.cff`, and web upload bundle (`dist/skills-web.zip` with `for-claude/` and `for-gemini/`).
