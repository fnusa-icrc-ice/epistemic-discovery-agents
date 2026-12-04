# Worked Example (End-to-End Walkthrough)

A compact example showing how one research problem moves through the contracts without blending roles.

**Wiki navigation:** [Architecture](README.md) · [Role Catalog](roles.md) · [Theoretical Foundations](theory.md) · [Codes & Guardrails](reference.md) · [Worked Example](walkthrough.md)

---

## Step 1 — Raw Problem → `detective` + `blind-librarian` (Checkpoint 1)

**PI input:** *"We want to predict silent battery cell degradation earlier than capacity fade using voltage curves; maybe a Transformer on charging profiles?"*

- **`detective`** strips `"Transformer"` (never re-lists it in Sections 1–6), writes the 6-slot normal form, extracts the physical contradiction (*rest duration must be LONG for relaxation observability and SHORT to keep duty cycle high*), audits conventions (*"capacity fade is measured only at full charge/discharge"*), and places battery ML/EIS forecasting in Section 7 (`handoff zone` → `craftsman`).
- **`blind-librarian`** builds the `domain grounding pack` with `E1`–`E4` grades and runs a file-drawer query for null results in voltage-curve early prediction.
- **PI Checkpoint 1 & 2:** PI approves the dossier and `handoff zone`, and picks **Mode T** (cross-domain structural transfer).

## Step 2 — Generation & Blind Filtering (`heretic` → `blind-inquisitor` → `blind-prover`)

- **`heretic`** generates 24 candidates across distant fields (seismology, structural fatigue, queueing, electrochemistry outside the `handoff zone`), kills 21 at `G1`–`G7` (87.5% removal), and appends a bare `H5` block of 3 cards.
- **`blind-inquisitor`** receives **only** the bare 3-card block:
  - Card 1: `KILL — K4 Circularity` (calibration requires the hidden degradation state it claims to infer).
  - Card 2: `REVISE — K5 Falsifiable consequence` (mechanism stated, quantitative threshold missing).
  - Card 3: `PASS — K1–K7 cleared`, plus `ESCALATE → prover` on a proposed interval-censored scoring rule.
- **`blind-prover`** receives **only** the bare scoring-rule formula, runs pinned `sympy==1.14.0` + `numpy==2.2.6` via isolated `uv`, returns `REFUTED` with a concrete counterexample AND a **certified repair corollary** (frozen-weight variant proved proper) plus the verbatim PEP 723 script.
- **PI Checkpoint 3:** PI grades Card 3 (`"3 months of my life"`) and answers the data-asset pivot (confirms sub-second rest-voltage logs are retained on the bench rig).

## Step 3 — Empirical Cell (`saboteur` → `blind-inquisitor` → `bureaucrat` → `arbiter`)

- **`saboteur`** writes the preregistration: synthetic-first regime ladder, ablation of each component, shuffled-label negative control, strongest standard baseline, and `pyproject.toml`/`uv.lock` spec, plus bare `H8` block.
- **`blind-inquisitor`** clears `H8` in Methodology review mode.
- **PI Checkpoint 4:** PI signs off; `bookkeeper` records both preregistration SHA-256 and `uv.lock` SHA-256.
- *(Optional hygiene: **`janitor`** emits `lab/state-brief.md` marking Card 1 `RETRACTED` and the original improper rule `RETRACTED`, keeping `bookkeeper` untouched.)*
- **`bureaucrat`** verifies both hashes, runs `uv run --frozen`, reports primary metrics with seed variance alongside negative controls, logs 1 minor deviation, quarantines a subgroup finding as exploratory, and sends bare `H10` to `blind-inquisitor`.
- **`arbiter`** emits the **claims table**:
  - Row #1: primary endpoint on bench cohort → `supported (C2)`, bounded to 25 °C LFP cells.
  - Row #2: exploratory subgroup finding → `suggested (C3)`.
- **PI Checkpoint 5:** PI signs the claims table.

## Step 4 — Writing Cell (`curator` → `blind-inquisitor` Gate KP → `copyeditor`)

- **`curator`** allocates Row #1 (`C2`, `Primary status: primary`) to `T1` (Title, Abstract, Discussion opening, Conclusion) and Row #2 (`C3`, `exploratory`) to `T3` (exploratory Results subsection + Limitations), using only existing figures from the output inventory.
- **`blind-inquisitor`** checks bare Part B at **Gate `KP`** → `PASS — KP prominence check` (no 60% quota applied).
- **`copyeditor`** drafts the manuscript strictly within the `C2`/`C3` wording ceilings and `T1`–`T3` slots, appends `## Claim-to-Row Mapping`, and hands the record to `bookkeeper`.
