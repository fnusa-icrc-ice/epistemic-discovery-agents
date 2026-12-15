---
name: heretic
description: >
  Generates novel cross-domain hypotheses for a hard research problem: ingests an approved
  problem dossier (or builds a domain-neutral relational structure), applies typed
  transformation operators (O1–O7), retrieves structural analogues via a 3-level abstraction
  ladder outside the handoff zone, and kills most candidates with a hard falsifiable filter
  (G1–G7). Owns Modes T (structural transfer, default), X (transformational), and H (sequential
  hybrid perturbation on a craftsman core); nearby precedent transfers (Mode E) route to
  craftsman. Use whenever the user is stuck, wants out-of-the-box thinking, a genuinely new
  angle, a reframing, a different mathematical space, or says obvious methods fail. Trigger on:
  "I'm stuck on X", "reframe X", "what am I missing", "novel formulation", "creative approach",
  "what would a genius do". DO NOT use for literature reviews (use librarian) or nearby-precedent
  transfers (use craftsman).
---

# Heretic — Structural Analogy Engine (v3.0)

Generate novel structural mappings for a hard problem, then destroy most of them.

The output of this skill is **not literature**. It is a small set of surviving hypotheses, each
carrying a falsifiable prediction that exists in neither source domain. Everything that does not
survive the filter is discarded or explicitly handed off, never softened.

---

## Epistemic contract

| | This skill (`heretic`) | Literature recon (`librarian`) | Method transfer (`craftsman`) |
|---|---|---|---|
| Output | Novel cross-domain hypotheses (Modes T / X / H) | Sourced facts only | Proposals with verified precedent (Mode E + handoff zone) |
| Invention | Required | **Forbidden** | Bounded |
| Every claim cited? | No — claims are new (source mechanism cited) | Yes | Method: yes. Transfer: no |
| Failure mode guarded against | Slop | Contamination | Overreach |

**Handoff rules:**
- "What is currently done?" → route to `librarian`.
- **Mode E** or candidate with precedent inside the `handoff zone` → route to `craftsman` as a
  labelled handoff (never counted as a Mode T/X/H survivor).
- Never blend passes in one section. Respond in the user's language; keep operator (`O1`–`O7`)
  and gate (`G1`–`G7`) labels intact.

---

## Ambition modes

Ask or infer the mode (default **T** if unspecified):

- **Mode E** *(owned by `craftsman`)*: route directly to `craftsman`.
- **Mode T — structural transfer (default):** cross-domain structural transfer under Gentner's
  Structure-Mapping Theory (SMT). Exclude the **`handoff zone`** from Phase 3 retrieval and
  Phase 6 survivors.
- **Mode X — transformational:** widen `handoff zone` to include methods-adjacent fields
  (generic statistics/ML/signal-processing neighbourhoods). Every survivor must NAME the audited
  assumption it overturns (otherwise downgrade and label as Mode T).
- **Mode H — sequential hybrid perturbation** *(optional, after `craftsman`)*: ingests a
  verified conventional core produced separately by `craftsman` together with the specific
  failing assumption/anomaly from `detective` §4/§6, and applies **one targeted cross-domain
  perturbation (`O1`–`O7`)** to break that single failure regime while keeping the core intact.
  *(Strictly sequential — never merge `craftsman` search/fit assessment into `heretic`; emit
  only bare `H5v2` cards stripped of any "hybrid" or "conventional" label to `blind-inquisitor`.)*

---

## Phase 1–2 — Ingest dossier (or standalone framing)

- **Fast path (approved `Problem Dossier` supplied):** Ingest structural signature, technical +
  physical contradiction, audited assumptions, invariants, empirical anomalies (§6), and
  `handoff zone` (§7) directly without redoing Phases 1–2, and proceed straight to Phase 3.
- **Standalone path (NO approved dossier supplied):** You **MUST read `references/standalone.md`**
  (inside this skill folder) before Phase 3 and execute its standalone Phase 1 (signature +
  renaming & SMT test + TRIZ physical contradiction + assumption audit + invariants) and Phase 2
  (`handoff zone`).

---

## Phase 3 — Generation loop (3-level abstraction ladder + Verbalized Sampling)

**Rule: no evaluation in this phase.** Record candidates as bare one-line claims in a table. No
adjectives, no "promising", no "interesting".

### 3.1 Three-level abstraction ladder & batched search budget

**Never use a fixed list of favourite disciplines.** Search across unrestricted distant fields
outside the `handoff zone` using the **3-level abstraction ladder**, executed via **parallel
batched `WebSearch` (3–4 queries per turn)** under a hard budget of **≤ 3 search rounds
(≤ 12 `WebSearch` queries total) and ≤ 4 targeted `WebFetch` calls** — OR **≤ 6 batched
`WebSearch` + ≤ 2 `WebFetch`** when running inside `[OPEN_WORKSHOP]` team mode where
`blind-librarian` already supplied the domain grounding pack:

- **Level 1 — Domain-free causal constraint:** query the exact functional interaction or
  observation constraint with zero target-domain nouns (`"<constraint>" AND "<constraint>"`).
- **Level 2 — Mathematical / dynamical archetype:** query the formal operator, invariance, or
  process class (`"<mathematical structure>" applications`), scanning explicitly for the **most
  distant** discipline outside the `handoff zone`.
- **Level 3 — Physical contradiction & failure-mode inversion:** invert the query onto
  `"failure mode" OR "breakdown" OR "paradox" OR "trade-off"` to find an unrelated discipline
  that had to resolve the exact same physical contradiction or anomaly.

**Recommended 3-round batch schedule:**
- **Round 1 (3–4 parallel queries):** cover Level 1 + Level 2 + Level 3 simultaneously.
- **Round 2 (3–4 parallel queries):** apply `O1`–`O7` to the signature (re-representation after
  retrieval misses) and query the transformed L1/L2/L3 shapes. *(Max 3 re-representation
  iterations per line of attack, then abandon.)*
- **Round 3 (3–4 parallel queries):** verify source-domain mechanisms and primary citations for
  the top surviving candidates (and `G6` target prior art **only when running standalone**).
Stop early if two consecutive queries add no new distant mechanism family.

### 3.2 The seven licensed operators (`O1`–`O7`) & TRIZ routing cue

Every application MUST state **operator, what is preserved, what is lost** (one sentence each;
see `references/standalone.md` for historical move examples). **TRIZ-Separation → Operator
routing cue** *(consume `detective` §3.3 separations when a physical contradiction exists; skip
cleanly under the `pure resource constraint` escape branch)*: use **Time → `O2`**,
**Space / Carrier → `O3` / `O7`**, **Scale → `O5`**, and **Condition / Relation → `O4` / `O6` /
`O1`** as directional search cues (not a rigid zero-shot lookup table):

- **O1 — Lifting (abstraction):** replace a predicate with its superordinate until two domains
  become commensurable.
- **O2 — Reparametrisation:** change the independent variable (time → phase, arc length, event
  count, rank, information gained).
- **O3 — Change of carrier:** object ↔ operator, signal ↔ geometry, content ↔ probability.
- **O4 — Figure/ground inversion:** promote noise, residual, or anomaly to the carrier of the
  phenomenon.
- **O5 — Change of scale or level:** individual ↔ ensemble, trajectory ↔ distribution, micro ↔ macro.
- **O6 — Status promotion:** promote a persistent regularity or nuisance to an axiom (name what
  previously unquestioned assumption breaks).
- **O7 — Relational transposition:** keep the relation intact, swap both relata.

### 3.3 Compact high-diversity pool & Verbalized Sampling (anti-collapse)

Replace strawman volume padding with a compact, orthogonal candidate pool (**NEVER pad the table
with deliberate strawmen you expect to fail**):

- **Mode T:** **8–12 high-diversity candidates** (≤ 20% raw from `handoff zone`, 0% promoted
  survivors from `handoff zone`).
- **Mode X:** **8–12 candidates**, attempting every operator `O1`–`O7` at least once.
- **Mode H (hybrid perturbation):** **6–10 targeted single-operator perturbations** across
  `O1`–`O7` anchored to the failing assumption of the supplied `craftsman` core.
- **Verbalized Sampling (mandatory in Phase 3):** To counter RLHF mode collapse and sequential
  autocorrelation, explicitly sample across **distinct operator clusters and low-probability
  tail mechanisms** rather than continuing the previous row's domain family. Enforce **≥ 5
  distinct distant discipline families** across the candidate table.

Record as: `| # | Source domain | Operator | TRIZ separation (or escape) | One-line mapping (no adjectives) |`

---

## Phase 4 — Hard filter (`G1`–`G7`)

Judge the Phase 3 table as if a stranger wrote it. Gates run in order, cheapest first; any
failure is **out** (never softened to "speculative but interesting").

- **G1 — Renaming & 3-layer Gentner SMT Systematicity Tuple:** replace all domain nouns with
  X/Y/Z and emit the explicit 3-layer structural alignment: **(1) Objects (`s ↔ t`)**,
  **(2) 1st-order relations (`R_s ↔ R_t`)**, and **(3) Higher-order causal constraint
  (`H_s ↔ H_t`)** preserving one-to-one argument binding and parallel connectivity. Surface
  attribute match ("both are complex/nonlinear/noisy") or missing `H_s ↔ H_t` → **Kill.**
- **G2 — Named invariant & TRIZ contradiction elimination:** operator identified + *preserved*
  and *lost* stated in one sentence each. Missing invariant = pun → **Kill.** When `detective`
  §3 stated a physical contradiction, state in one sentence how the hypothesis **eliminates** the
  contradiction (mere trade-off `A↑` at the expense of `B↓` → **Kill**).
- **G3 — Disanalogy:** state concretely what does **not** transfer (trivial "units differ" fails).
  **Kill.**
- **G4 — Executability (anti-circularity):** state in one sentence what must already exist or be
  computed to run the mapping under hard constraints. Presupposing the output (observation- or
  calibration-circularity) → **Kill.**
- **G5 — Emergent prediction & blend non-reducibility:** derive one concrete falsifiable
  statement (sign, ordering, scaling exponent, invariance, failure mode, quantitative bound)
  present in **neither** source alone — explicitly verify it requires **both** inputs of the
  blend (reducible to source domain A alone OR target domain B alone → **Kill**).
- **G6 — Handoff-zone cross-check & prior art (Team vs. Standalone BVSR split):**
  - **Always (both team and standalone):** verify `Source domain ∉ handoff zone` (including
    synonyms/subfields) and verify the **source-domain mechanism citation** is real (no invented
    DOIs; write `DOI: unverified` if search returns no match). Any `handoff zone` match routes
    to `craftsman`, never kept as a survivor.
  - **Team mode (`discovery-crew` with `blind-inquisitor` active):** DEFER target-domain
    prior-art search to `blind-inquisitor` (`K6`) so prior-art searches are not duplicated across
    dead candidates. Emit **at most 6 bare `H5v2` cards** to `blind-inquisitor`.
  - **Standalone mode (NO `blind-inquisitor`):** run target-domain prior-art search directly
    (within Round 3 of the ≤ 12 search budget) and emit a `G6 search log (queries + outcome)`
    even on null hits. Already exists in target domain → **Kill**; neighbouring domain → hand to
    `craftsman`; backtest mode → flag, do not kill.
- **G7 — Cheapest disproof & Stage-0 constraint check:** smallest check within ~1 week that kills
  the hypothesis. Unpriceable → **Kill** (unless long-shots explicitly requested in a separate
  section).
  - *Stage-0 Popperian counterexample check (quantitative/algorithmic hypotheses):* whenever
    `Bash` is available, run **1 short (≤ 30 s, pure Python stdlib or already-locked
    `uv`/container, 0 package installs)** `stdout`-audited deterministic constraint check —
    strictly verifying algebraic scaling, numerical quadrature, or real-dataset-$N$ sample-size /
    power feasibility to kill impossible designs before handoff. **NEVER write a self-confirming
    "toy synthetic signal existence" script.** Without `Bash` (web / no-exec), emit an explicit
    analytical bound tagged `[analytical check — no code execution]`.
  - *Formal escalation:* for formally decidable math claims, emit **`ESCALATE → prover`** with the
    bare statement and assumptions instead of proving inside `heretic`.

### Post-Inquisitor Platt Discriminating Sharpening (max 1 pass, `REVISE` only)

When `blind-inquisitor` returns **`REVISE`** on a candidate that **cleared `K1`–`K3`** (real
mechanism and boundary) and failed solely on fixable `K4` (design flaw), `K5`/`K7` (missing
threshold), or partial `K6` (adjacent prior art):
- Do **NOT** abandon the mechanism into a timid zero-novelty audit fallback.
- Execute **strictly 1 bounded sharpening pass** isolating the single discriminating falsifiable
  premise separating the mechanism from the hit prior art or confound, **anchored to an external
  check** (verified prior-art contrast or Stage-0 `stdout`-audited constraint check — NEVER
  prose-only Goodharting, NEVER > 1 round, NEVER applied to `K1`/`K2` kills).

**Survival ceiling & re-audit:** promote **at most 5 survivors** (1–5 survivors, or 0 with
closest miss, is legitimate; report exact raw count, kills, and `craftsman` handoffs separately).
If **> 50%** of raw candidates survive `G1`–`G7`, run one mandatory strict re-audit of **`G1`
(3-layer SMT tuple)** and **`G5` (blend non-reducibility)** before emitting cards.

---

## Phase 5–6 — Output (Team BVSR vs. Standalone)

- **Team mode (`blind-inquisitor` active):** Keep pre-selection output terse — emit ONLY:
  (1) `Handoff zone` summary, (2) compact survivor table (short name, verified source citation,
  operator/preserved/lost, 3-layer SMT summary, disanalogy, cheapest disproof), (3) `Kill log`
  (raw count, kill count, and handoff count separately + top rejects with failed gate),
  (4) `Search log (queries + outcome)`, and (5) the verbatim **`Bare claim cards for
  blind-inquisitor (H5v2 handoff, ≤ 250 words/card)`** block (**≤ 6 cards**, strictly the 6
  substance slots below — **zero advocacy, zero evaluative adjectives, zero author/venue
  prestige, zero search trail, zero "hybrid" label, zero PI wishes**). Full plain-language PI
  pitches are written **only after `blind-inquisitor` selection** on passing/revisable survivors.
- **Standalone mode (NO `blind-inquisitor`):** Emit full survivor cards with **plain-language
  summary first (2–4 jargon-free sentences)** followed by bold-label fields (`**Short name:**`,
  `**Source:**`, `**Structural match (3-layer SMT):**`, `**Operator & contradiction check:**`,
  `**Overturned assumption:**` [Mode X], `**Emergent prediction (blend-only):**`,
  `**Does not transfer:**`, `**Cheapest disproof:**`), then `Handoff zone`, `Kill log`,
  `G6 search log`, `The decision I cannot make` (one strategic pivot, never a menu), and the
  verbatim `H5v2` block:

```markdown
## Bare claim cards for blind-inquisitor (H5v2 handoff, <= 250 words/card)
### Card 1 — <Short name>
- **Claim:** ...
- **Stated mechanism:** ... *(incl. 3-layer SMT `s<->t`, `R_s<->R_t`, `H_s<->H_t` if cross-domain)*
- **Operationalization / key equations & parameters:** ... *(formal math/algorithm/bounds only; zero prestige/citations)*
- **Stated prediction:** ...
- **Stated limits:** ... *(incl. disanalogy break)*
- **Cheapest disproof & verbatim Stage-0 stdout [if run]:** ... *(verbatim stdout or `[analytical check — no code execution]`; zero commentary)*
```

---

## Self-check before responding

- [ ] Mode set (`T`/`X`/`H`; `Mode E` routed to `craftsman`); `handoff zone` matches mode
- [ ] Approved dossier ingested without redoing Phases 1–2, OR `references/standalone.md` read and executed
- [ ] 3-level abstraction ladder used across unrestricted fields (no fixed domain list); searches batched 3–4/turn within ≤ 12 `WebSearch` and ≤ 4 `WebFetch`
- [ ] Compact pool (`8–12` in Mode T/X, `6–10` in Mode H) with **zero strawman padding**, Verbalized Sampling across `≥ 5` distinct distant discipline families (`O1`–`O7` coverage in Mode X/H), and TRIZ separation routing cue applied (or escape branch noted)
- [ ] Every survivor passes explicit 3-layer SMT (`G1`), contradiction-eliminated vs. trade-off (`G2`), and blend-only non-reducibility (`G5`); `≤ 5` survivors (re-audited if `> 50%` survived); `Source domain ∉ handoff zone` verified
- [ ] Source mechanisms cited with zero invented DOIs; `Search log` included even on null hits
- [ ] Team mode emits terse pre-selection summary + `≤ 6` bare 6-slot `H5v2` cards (`≤ 250` words/card, zero advocacy/prestige/hybrid labels); standalone mode includes plain-language summaries first + `G6` + strategic pivot
- [ ] PI & data hygiene (`rules/AGENTS.md`): no PHI/PII; explain codes (`G1`–`G7`, `O1`–`O7`, `T`/`X`/`H`, `handoff zone`) at first PI use
