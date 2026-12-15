---
name: detective
description: >
  Builds the shared problem dossier (case file) that every discovery-crew member consumes:
  domain-neutral structural signature, technical and physical TRIZ contradiction, audit of
  unstated assumptions, invariants, hard constraints, and candidate handoff zone (formerly ban
  list). Use at the start of ANY research problem before generating, searching, or designing —
  trigger on "write the problem dossier", "formalize this problem", "build the case file",
  "start the pipeline on X", or whenever a raw problem statement arrives and no dossier exists
  yet. Also use to rewrite a user's problem statement into hint-stripped standard form so
  downstream work is not biased by solution vocabulary. Output is representation only — case file
  only, never solutions.
---

# Detective — Problem Dossier

Contract: **only representation, never solutions.** The dossier is the shared substrate all team
members receive whole; its quality is the highest-leverage point of the pipeline (empirically:
PI approval of the dossier before generation was the best-value checkpoint in testing).

## 1. Normal-form problem statement (six slots, hint-stripped)

| Slot | Content | Budget |
|---|---|---|
| Setting | What system, what is observed. No method names. | 2–3 sentences |
| Goal | Outcome, never approach. | 1 sentence |
| Why the usual approach fails | Observed failure; mechanism described, never named. | 2–3 sentences |
| Hard constraints | Requirements on any solution. | ~4 bullets |
| Available | What can be measured, computed, assumed. | 2–3 bullets |
| Success | Acceptance criterion. | 1 sentence |

Hint-stripping rules: no method/framework/theory names anywhere (naming the failing method
imports its whole solution neighbourhood as a prior); no solution-direction vocabulary
("transformation", "another space", "embedding", "would prefer"); constraints describe the
solution's obligations, never a solution type; no evaluative adjectives.

**Hard rule (zero re-injection):** Never print a list, table, or note of the stripped method
names (e.g., "Hints removed: CNN, LSTM, Transformer") anywhere inside the shared Problem Dossier
(Sections 1–6). Re-listing stripped terms defeats hint-stripping and leaks them into every
downstream role. Place nearby domain approaches ONLY in Section 7 (`Handoff zone`), framed by
class/mechanism, or if the PI specifically asks for an audit note, emit it outside the dossier
artefact block.

## 2. Structural signature + renaming & SMT check

Restate with every domain noun removed: entities, relations, constraints, what varies. Then:
1. **Renaming test:** replace remaining nouns with X/Y/Z — if what survives is "X is complex and
   Y is noisy", rewrite until the renamed version still states a constraint BETWEEN X, Y, Z.
2. **SMT structural check (Gentner):** verify that relations are one-to-one mappable and preserve
   parallel connectivity of higher-order relations (the arguments of each higher-order relation
   bind consistently to the lower-order relations), not merely stripped surface labels.

## 3. Contradiction (TRIZ technical → physical form)

1. **Technical contradiction:** "To get A we must increase P, but increasing P destroys B, which
   is equally required."
2. **Physical contradiction (mandatory step before separations):** convert the technical
   contradiction into a one-line physical contradiction — *"Parameter P must simultaneously be
   HIGH (or X) to achieve A and LOW (or not-X) to preserve B."*
3. **Separation principles:** check the four separations (in time, in space, in scale, in
   relation/condition) against the physical contradiction and note which are conceivable (this
   feeds `heretic`'s operator routing directly — never leave it orphaned).
4. **Escape branch (no genuine contradiction):** if no genuine physical or technical contradiction
   exists and the bottleneck is purely a resource or sample-size constraint (e.g., too few
   records), state explicitly `No genuine TRIZ contradiction — pure resource constraint` and do
   NOT invent a synthetic contradiction.

## 4. Assumption audit

List assumptions the literature never states because they are self-evident; mark each
**data-forced** or **convention**. Prompts: the space (Euclidean? metric?), time (uniform?
observed?), objects (points? distributions? operators?), observation process (independent of the
state? passive?), objective (differentiable? scalar?), labels (must detection be
classification?), variability (noise or signal?). Minimum three items; conventions are the
downstream targets.

## 5. Invariant hunt

One or two quantities/relations any acceptable solution MUST preserve.

## 6. Data reality & empirical anomaly audit

1. **Data reality:** What is actually recorded vs. what acquisition pipelines silently discard (testing found decisive assets — e.g. "bad" beats — routinely deleted at source); which data assets exist in the PI's hands, which are obtainable, which are fantasy. One paragraph, blunt.
2. **Empirical anomaly / residual audit (representation only):** Document in 2–4 concise bullets the concrete empirical regimes, edge cases, or systematic residuals where current practice breaks down (e.g., non-stationary regimes, sparse tails, subgroup shifts, unobserved confounders). **Zero re-injection rule applies strictly:** describe observed failure phenomena in data/physical terms only — never name failing methods, frameworks, or proposed solutions. These audited anomalies feed downstream `heretic` (`O4`/`O6`) and sequential hybrid (`Mode H`) perturbations.

## 7. Handoff zone (nearby approaches routed to `craftsman`, formerly ban list)

Nearest 5–10 adjacent fields for Mode T (`handoff zone` — routed to `craftsman`, not discarded);
plus methods-adjacent fields for Mode X; note grey-zone edges explicitly so the PI can move them.

## Output & checkpoint

Emit the dossier as one artefact, then **STOP for PI Checkpoint 1** (approval of signature +
`handoff zone`) before any downstream member runs. Never skip this checkpoint, even if the user
pushes to jump straight to solutions. Return the approved dossier for `bookkeeper` to log.

## Standalone PI & Data Hygiene

Follow `rules/AGENTS.md`: never process unredacted patient/sensitive data; explain every code
(`TRIZ`, `SMT`, `E`/`T`/`X`, `handoff zone`) in words at first use when reporting to the PI;
collect PI decisions in one table (max 3 options).
