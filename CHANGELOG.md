# Changelog

Versions follow the `version` field in `.claude-plugin/plugin.json` and `.antigravity-plugin/plugin.json`.

## 0.4.0 · Hardened Blinding, H5v2 Cards & Streamlined Empirical Handoffs (2026-12-15)

- **Self-contained `H5v2` claim cards & verbatim blinding (`discovery-crew`, `heretic`, `craftsman`, `inquisitor`, `blind-inquisitor`):** Standardized compact bare `H5v2` claim cards (`≤ 250` words/card including explicit 3-layer SMT mapping, operational equations/parameters, stated limits, and cheapest disproof) passed verbatim across the isolation boundary without proponent persuasion or prestige cues.
- **Platt Strong Inference & diagnostic screening (`heretic`, `inquisitor`, `blind-inquisitor`):** Strengthened discriminating-test design across competing hypotheses, explicit `K1`–`K7` gate checks, and clean `D-Probe` / `ESCALATE → prover` routing for formally decidable claims.
- **Consolidated `H10+KP` audit & Minimum-Isolation handoffs (`saboteur`, `bureaucrat`, `arbiter`, `curator`, `copyeditor`):** Streamlined low-cost repeatable studies with a consolidated bare `H10+KP` audit block while preserving preregistration locks, claim-strength ceilings (`C1`–`C4`), and strict separation between pre-registered and exploratory findings.
- **Cross-platform shell-hook hygiene (`.gitattributes`):** Enforced `LF` line endings for `*.sh` hooks (`hooks/block-installs.sh`, `hooks/agy-block-installs.sh`) so Linux/WSL/containerized runs work identically when checked out from Windows.

## 0.3.0 · Modularization, Discovery Quality & Bounded Search Budgets (2026-12-05)

- **Progressive-disclosure modularization (`references/`):** Split conditionally triggered reference sections out of the three largest skills (`copyeditor` → `references/mechanics.md`, `references/sections.md`; `heretic` → `references/standalone.md`; `discovery-crew` → `references/uv-setup.md`) with mandatory procedural read triggers. All 14 `SKILL.md` files are now ≤ 236 lines (`0` validator warnings).
- **Cross-domain discovery upgrades (`heretic`, `detective`, `craftsman`):**
  - Removed the hardcoded 16-discipline list in `heretic` §3.1 and replaced it with a 3-level abstraction ladder (causal constraint, mathematical/dynamical archetype across unrestricted disciplines, and physical contradiction / failure-mode inversion) plus zero-overhead Verbalized Sampling across `O1`–`O7`.
  - Added empirical anomaly / residual auditing to `detective` §6 (strictly representation-only) and optional sequential hybrid perturbation (`Mode H`: `craftsman` core → `heretic` single-operator perturbation → bare `H5` card to `blind-inquisitor`).
  - Team-mode BVSR ordering: when `blind-inquisitor` is active, `heretic` emits ≤ 6 bare `H5` cards and defers target-domain prior-art search to `blind-inquisitor` (`K6`) and plain-language PI pitches to post-selection survivors.
- **Parallel search batching & hard fetch caps (`librarian`, `inquisitor`, `heretic`, `craftsman`, `blind-*`):** Enforced 3–4 parallel queries per turn, hard `WebSearch` and `WebFetch` caps per role, Supplied-Survey Short-Circuit and Closed-Corpus Mode (`[closed-corpus: external file-drawer unchecked]`) in `librarian`/`blind-librarian`, and a gated Comparative / Pairwise Ranking Mode with verbatim handoff in `inquisitor`/`blind-inquisitor`.
- **Headless batch & environment-lock support (`discovery-crew`, `saboteur`, `bureaucrat`, `janitor`, `rules/AGENTS.md`):** Added explicit 3-way execution modes (Interactive PI, Pre-supplied PI batch parameters with mandatory `detective` framing intact, Unattended overnight with `C3` cap), cell-scoping & subagent budget guards, default phase-boundary `janitor` (with inline session mode), and immutable container digest (`@sha256:...`) equivalence alongside `uv.lock` SHA-256.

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
