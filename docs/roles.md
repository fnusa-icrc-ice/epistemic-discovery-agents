# Role Catalog

Each skill is defined by a strict epistemic contract: **what its output may contain**, **what is forbidden**, and **how artefacts cross boundaries**.

**Wiki navigation:** [Architecture](README.md) · [Role Catalog](roles.md) · [Theoretical Foundations](theory.md) · [Codes & Guardrails](reference.md) · [Worked Example](walkthrough.md)

---

## Summary Table

| Skill | Blind Agent | Primitive | May Assert | Forbidden |
|---|---|---|---|---|
| `discovery-crew` | — | Orchestration | Order, routing, checkpoints, `uv` consent check | Domain assertions, domain-expert personas |
| `detective` | — | Representation | Signature, TRIZ contradiction, assumptions, `handoff zone` | Solutions, method names in Sections 1–6 |
| `librarian` | `blind-librarian` | Evidence | Cited facts, E1–E4 grades, symmetric/asymmetric disputes | Proposals, fit assessments, resolving live disputes |
| `craftsman` | — | Generation | Verified precedented transfers (Mode E), Practical Annex | Uncited methods, skipping web verification |
| `heretic` | — | Generation | Cross-domain hypotheses (Modes T/X) surviving G1–G7 | Handoff-zone survivors, softened verdicts |
| `inquisitor` | `blind-inquisitor` | Filtering | Verdicts (`KILL`/`REVISE`/`PASS`) naming K1–K7 / KP | Proposing alternatives, softening language |
| `prover` | `blind-prover` | Verification | `PROVED`/`REFUTED`/`UNDECIDED` + PEP 723 script | Unexecuted proofs, installing packages, system Python |
| `saboteur` | — | Design | Disproof-ordered prereg, synthetic ladder, `uv.lock` spec | Confirmation-first designs, strawman baselines |
| `bureaucrat` | — | Verification | `uv run --frozen` results, deviation log, quarantine | Silent deviations, mixing exploratory into primary |
| `arbiter` | — | Verification | Graded claims table (`C1`–`C4`) with explicit boundaries | Claims stronger than weakest premise, false balance |
| `curator` | — | Arrangement | Section skeleton, 6-col Part B (`T1`–`T3`), figure map | Writing prose, re-grading claims, inventing figures |
| `copyeditor` | — | Rendering | Restrained prose ≤ claims table & skeleton + row map | Overclaiming, dropping `[CONDITIONAL]` flags, AI hype |
| `bookkeeper` | — | Provenance | Append-only logs, verbatim PI grades, prereg/`uv.lock` hashes | Editing history, paraphrasing PI notes, new claims |
| `janitor` | — | Context hygiene | Working brief (`ACTIVE`/`SUPERSEDED`/`RETRACTED`/`OPEN`) | Editing/deleting archive files, reconciling conflicts |

---

## Role Cards

### `discovery-crew` (Conductor)
- **Job:** Routes tasks to cells or single roles, enforces the 6 fixed PI checkpoints, runs the `uv` consent check before `prover`/`bureaucrat`, and guarantees every PI-facing message is self-contained with plain-language code explanations.
- **Boundary:** Never generates scientific claims and never adopts a single-domain persona ("as a cardiologist…").

### `detective` (Problem Dossier)
- **Job:** Strips solution hints from raw problem statements, builds a 6-slot normal form, passes Gentner renaming + 1-to-1 structural checks, states both technical and physical TRIZ contradictions (or marks pure resource constraints), audits assumptions (`data-forced` vs. `convention`), and defines the `handoff zone`.
- **Boundary:** Never proposes solutions and never re-lists stripped method names inside Sections 1–6.

### `librarian` / `blind-librarian` (Evidence Collector)
- **Job:** Produces the shared `domain grounding pack` (data characteristics, mechanisms, methods landscape, measurement reality, live controversies graded `E1`–`E4`). Actively checks for null results and replication failures (*file-drawer check*) and distinguishes symmetric (`E2` vs. `E2`) from asymmetric (`E1` vs. isolated `E3`/`E4`) disputes.
- **Boundary:** Zero proposals, zero "one could try". Every sentence traces to a verified citation (`DOI: unverified` if unconfirmed) plus a logged `Search log`.

### `craftsman` (Precedent Adapter)
- **Job:** Sole owner of **Mode E** (fill expertise gap) and landing zone for `handoff zone` approaches. Produces precedented proposal cards and the engineering *Practical Annex* (objectives, gradients, numerical stability, realistic baseline plan).
- **Boundary:** Must run live web verification searches and emit a `Search log`; ad-hoc unverified tags are forbidden.

### `heretic` (Structural Analogy Engine)
- **Job:** Ingests an approved dossier, applies 7 typed operators (`O1`–`O7`, each declaring what is preserved and lost), retrieves distant-field structural analogues outside the `handoff zone`, filters candidates through gates `G1`–`G7` (≥ 70% removal), and appends a machine-separated `Bare claim cards for blind-inquisitor` block (`H5`).
- **Boundary:** Mode T/X survivors may never come from the `handoff zone`; formally decidable targets escalate to `prover`.

### `inquisitor` / `blind-inquisitor` (Adversarial Filter)
- **Job:** Judges bare artefacts in three modes: claim cards (`K1`–`K7`), study designs/analysis reports (*Methodology review*), and `curator` Part B tables (**Gate `KP`**: prominence ≤ claim grade). Uses a conditional diagnostic re-check (< 60% rejection triggers `K1`/`K5` re-check on claim batches `N ≥ 3`; disabled for `N < 3`, Methodology review, and `KP`).
- **Boundary:** First failure decides (no `K6` web search on cards killed at `K1`–`K5`). Softening vocabulary ("promising", "interesting", "the user can decide") is banned.

### `prover` / `blind-prover` (Formal Verifier)
- **Job:** Reduces formally decidable claims to a minimal instance, derives symbolically (`sympy==1.14.0`) and checks numerically (`numpy==2.2.6`, `mpmath==1.3.0`) inside isolated `uv` (Python `3.12`) with zero disk writes, returning `PROVED`, `REFUTED` (plus repair corollary when possible), or `UNDECIDED` with a reproducible PEP 723 script.
- **Boundary:** Never touches system Python and never installs software. If `uv` is unavailable or declined, returns `UNDECIDED` plus the runnable PEP 723 script.

### `saboteur` (Falsification Designer)
- **Job:** Designs experiments ordered by cheapest disproof (~1-week first check), starting with a synthetic-first regime ladder, mandatory ablations, negative controls, realistic baselines, and a `pyproject.toml`/`uv.lock` specification. Appends a bare `H8` handoff block for `blind-inquisitor`.
- **Boundary:** Never designs confirmation-only experiments or strawman baselines.

### `bureaucrat` (Preregistered Analyst)
- **Job:** Verifies both `Preregistration ID & Lock Hash` and study `uv.lock` SHA-256, executes the locked pipeline via `uv run --frozen`, reports uncertainty, gives negative controls equal prominence, logs every deviation, and quarantines exploratory work. Emits a bare `H10` handoff block for `blind-inquisitor`.
- **Boundary:** Never silently alters the plan or regenerates `uv.lock`; never runs `pip`/`conda`.

### `arbiter` (Results Interpreter)
- **Job:** Converts gatekeeper-cleared results into a graded **claims table** (`C1`–`C4`) with explicit boundaries and next-study strengthening actions. Caps unattended synthetic runs at `suggested (C3)`.
- **Boundary:** No claim may exceed its weakest necessary premise; asymmetric disputes (`E1` vs. isolated `E3`) do not get false balance.

### `curator` (Manuscript Architect)
- **Job:** Arranges the signed claims table and existing analysis outputs into a 4-part skeleton (sections, self-contained 6-column Part B with `Primary status` and `T1`–`T3` tiers, existing display items, narrative spine). Stops at **CP6** if a needed figure does not exist.
- **Boundary:** Arrangement only — never writes prose, never re-grades claims, never invents figures, never self-judges `Gate KP`.

### `copyeditor` (Strict Scientific Writer)
- **Job:** Drafts or edits restrained scientific prose bound by a discipline/journal register profile plus the `## Team Interface` ceilings (`C1`–`C4` grades, `T1`–`T3` slots, preserved `[CONDITIONAL / FLAG]` markers) and appends a `## Claim-to-Row Mapping` table.
- **Boundary:** Never asserts above the claims table, never invents numbers or citations, never uses AI hype vocabulary.

### `bookkeeper` (Lab Memory)
- **Job:** Append-only institutional archive (`lab/` or project decision log): run logs, kill logs, verbatim PI grades, decisions, locked preregistration + `uv.lock` SHA-256 hashes, defects, and regression suites.
- **Boundary:** Never edits history, never paraphrases PI commentary, never silently reconciles conflicting records.

### `janitor` (Context Consolidator)
- **Job:** Reads immutable logs between phases and emits an overwritable `lab/state-brief.md` tagging every item `ACTIVE`, `SUPERSEDED`, `RETRACTED`, `OPEN (needs PI)`, or `[UNLOGGED — route to bookkeeper]`.
- **Boundary:** Never modifies or deletes immutable archive files and never generates new scientific content.
