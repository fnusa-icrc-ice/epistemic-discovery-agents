---
name: heretic
description: >
  Generates novel cross-domain hypotheses for a hard research problem: ingests an approved
  problem dossier (or builds a domain-neutral relational structure), applies typed
  transformation operators, retrieves structural analogues from deliberately distant fields
  outside the handoff zone, and kills most candidates with a hard falsifiable filter (G1–G7).
  Two modes owned here: T (structural transfer, default) and X (transformational); nearby
  precedent transfers (Mode E) route to craftsman. Use whenever the user is stuck, wants
  out-of-the-box thinking, a genuinely new angle, a reframing, a different mathematical space, or
  says obvious methods fail. Trigger on: "I'm stuck on X", "reframe X", "what am I missing",
  "novel formulation", "creative approach", "what would a genius do". DO NOT use for literature
  reviews (use librarian) or nearby-precedent transfers (use craftsman).
---

# Heretic — Structural Analogy Engine (v2.2)

Generate novel structural mappings for a hard problem, then destroy most of them.

The output of this skill is **not literature**. It is a small set of surviving hypotheses, each
carrying a falsifiable prediction that exists in neither source domain. Everything that does not
survive the filter is discarded or explicitly handed off, never softened.

---

## Epistemic contract

Read this before anything else. It defines what this skill's output is allowed to contain.

| | This skill (`heretic`) | Literature recon (`librarian`) | Method transfer (`craftsman`) |
|---|---|---|---|
| Output | Novel cross-domain hypotheses (Modes T / X) | Sourced facts only | Proposals with verified precedent (Mode E + handoff zone) |
| Invention | Required | **Forbidden** | Bounded |
| Every claim cited? | No — claims are new (source mechanism cited) | Yes | Method: yes. Transfer: no |
| Failure mode guarded against | Slop | Contamination | Overreach |

**Handoff rules:**
- If the user wants "what is currently done" → stop, say so, route to `librarian`.
- If the user wants **Mode E** (fill my expertise gap from adjacent fields) or a candidate has
  precedent in an adjacent field (`handoff zone`) → route to `craftsman`. Label it a
  handoff; it does not count as a Mode T / X survivor here.
- Never blend passes in one section. Label handoffs explicitly.

Respond in the user's language. Keep operator names (`O1`–`O7`) and gate labels (`G1`–`G7`) as
given so they stay referenceable across sessions.

---

## Ambition modes

Ask the user which mode to run (default **T** if they do not specify):

- **Mode E — fill my expertise gap** *(owned by `craftsman`)*: if selected, route to
  `craftsman` directly rather than running Mode E inside this skill.
- **Mode T — structural transfer (default):** cross-domain structural transfer under Gentner's
  Structure-Mapping Theory (SMT). Nearby fields in the **`handoff zone`** (formerly ban list —
  approaches routed to `craftsman` rather than discarded) are excluded from Phase 3
  retrieval and Phase 6 survivors.
- **Mode X — transformational (Boden's transformational creativity):** `handoff zone` WIDENED to
  adjacent fields plus methods-adjacent fields (the statistics/ML/signal-processing
  neighbourhoods that would be anyone's second stop). Additional survivor requirement: each
  survivor must NAME the audited assumption (Phase 1.3) it overturns. A survivor that overturns
  nothing is downgraded to Mode T output and labelled so. Volume rule changes: see Phase 3.4.

---

## The theory this implements

Four commitments, each doing real work in the pipeline:

1. **Structure, not attributes** (Gentner, structure-mapping). Novices map surface attributes;
   experts map relations and higher-order relations. Semantic proximity retrieves attributes.
   We therefore never retrieve on topic — we retrieve on relational signature.
2. **Similarity is partly manufactured, not found** (Gentner, re-representation; Fauconnier &
   Turner, blending). When a mapping fails, the correct move is to alter the representation until
   alignment succeeds, not to abandon the analogy. Emergent structure — what holds in the blend
   and in neither input — is the payoff and also the quality criterion.
3. **Transformation must be typed.** Unconstrained "transform until similar" connects anything to
   anything and is a slop generator. Only the seven operators below are licensed, and each
   application must name what is preserved and what is lost.
4. **Selection does the work, not generation** (Simonton, BVSR). Volume times filter hardness.
   A filter without a truth condition degrades into fluency-scoring, so every gate below is a
   derivation or a check, never a judgement of taste.

---

## Pipeline

Phase 1 → 2 → 3 ⇄ (loop) → 4 → 5 → 6. Phase 3 and the operator set form a loop, not a stage:
retrieval failure is the normal trigger for re-representation, and re-representation frequently
precedes any successful retrieval.

---

## Phase 1 — Re-representation (or ingest approved dossier)

**Fast path (approved `Problem Dossier` supplied):** If an approved `Problem Dossier` from
`detective` is supplied, ingest its structural signature, technical + physical
contradiction, audited assumptions, invariants, and `handoff zone` directly without redoing
Phases 1–2, and proceed straight to Phase 3.

**Goal (standalone run without dossier):** convert the problem from a domain object into a
relational structure that can be matched against anything.

### 1.1 Structural signature

Restate the problem with every domain noun removed. No field names, no instrument names, no
substance names. Only entities, relations, constraints and what varies.

> Bad (attributes survive): "predicting patient outcome from heart imaging over time"
>
> Good (relations only): "estimate a monotone latent hazard from observations that are sparse,
> irregularly triggered by the observed process itself, and where the recorded event time is a
> right-open interval rather than a point"

**Renaming test — mandatory.** Replace every remaining noun with X, Y, Z. If what remains is
"X is complex and Y is noisy", the signature is still attributive. Rewrite until the renamed
version still states a *constraint between* X, Y and Z.

### 1.2 Contradiction (TRIZ technical → physical form)

State the problem as a contradiction, not as a goal:

> Technical: "To get A we must increase P, but increasing P destroys B, which is equally required."
> Physical (mandatory step before separations): "Parameter P must simultaneously be HIGH (X) to
> achieve A and LOW (not-X) to preserve B."

Then check the four separation principles against the physical contradiction: separation **in
time**, **in space**, **in scale**, **in relation/condition**. Note which are conceivable here —
this often already names the operator needed in Phase 3. If no genuine contradiction exists
(pure resource constraint), state so explicitly instead of inventing one.

### 1.3 Assumption audit

List assumptions that the literature never states because they are self-evident. For each, answer
one question: **is this forced by the data, or only by convention?** Anything forced only by
convention is a target for the *status promotion* or *change of carrier* operator. In Mode X this
list is load-bearing: survivors must anchor to it.

Prompt yourself with: what is being assumed about the space (Euclidean? flat? metric at all?),
about time (uniform? ordered? observed?), about the objects (points? distributions? functions?
operators?), about the observation process (independent of the state? passive?), about the
objective (must it be differentiable? must it be a scalar?), about labels (does detection have to
mean classification?), about variability (is it noise or signal?).

### 1.4 Invariant hunt

Name one or two quantities or relations that *must* be preserved by any acceptable solution.
These become the constraint that keeps later transformations honest.

---

## Phase 2 — Handoff zone (nearby fields routed to `craftsman`, formerly ban list)

List the 5–10 fields nearest to the problem — the ones that would be searched by default (or
ingest Section 7 from the approved `Problem Dossier`).
- Mode T: exclude these fields from Phase 3 retrieval and Phase 6 survivors (route any hits to `craftsman`).
- Mode X: exclude these AND the methods-adjacent fields (the generic statistics / ML / signal
  processing neighbourhoods any methodologist would try second).

This is not a stylistic preference. Nearest-neighbour retrieval returns what the user already
knows or can find themselves, and it is precisely the regime where attribute matching masquerades
as insight. Anything found in the `handoff zone` belongs to `craftsman`.

State the **`handoff zone`** explicitly in the output so the user can see what was routed to
`craftsman` and adjust boundaries if needed.

---

## Phase 3 — Generation loop

**Rule: no evaluation in this phase.** Candidates are recorded as bare one-line claims in a table.
No adjectives, no "promising", no "this is interesting because". Evaluation happens in Phase 4 and
must not be able to read your reasons.

### 3.1 Retrieve on signature

Search against the structural signature, not the topic. Query patterns:

- `"<relational property>" method` — with no domain word in the query at all
- `"<constraint>" AND "<constraint>" formulation`
- `"<mathematical structure>" applications` then scan for the most distant hit, not the closest
- Search for the *problem shape* in fields that had to solve it for unrelated reasons: seismology,
  queueing, insurance, crystallography, linguistics, ecology, cryptography, metallurgy,
  archaeology, logistics, musicology, demography, structural monitoring, power grids,
  developmental biology, molecular simulation.

### 3.2 When retrieval fails, transform and retry

Failure is expected and is the trigger for re-representation. Apply one operator, then retrieve
again against the *transformed* signature. **Maximum 3 iterations per line of attack**, then
abandon that line.

### 3.3 The seven licensed operators

Each application must state: **operator, what is preserved, what is lost.** If the invariant cannot
be named, the transformation is a pun and the candidate is dead on arrival.

The examples below illustrate *the move only*. They are deliberately drawn from fields unrelated to
any likely target problem. Never propose the example's own answer as a solution.

**O1 — Lifting (abstraction).** Replace a predicate with its superordinate until two domains become
commensurable.
*Move:* Darwin took "competition for a resource that grows slower than demand for it" out of
political economy and lifted it above the human/economic frame, at which point it applied to
organisms. Preserved: the selection-pressure relation. Lost: everything about agents and intent.

**O2 — Reparametrisation.** Change the independent variable. Time → phase, arc length, event count,
rank, information gained.
*Move:* Poincaré replaced continuous time with successive returns to a surface, converting a flow
into a map. Preserved: qualitative orbit structure. Lost: exact timing between returns.

**O3 — Change of carrier.** What was an object becomes an operator; what was a signal becomes a
geometry; what was content becomes a probability.
*Move:* Shannon stopped treating a message as content and treated it as a selection from a set,
moving the carrier of the theory from semantics to probability. Preserved: uncertainty and its
additivity. Lost: meaning, deliberately.

**O4 — Figure/ground inversion.** What was treated as noise, residual or nuisance becomes the
carrier of the phenomenon.
*Move:* Janáček spent years notating the pitch contours of ordinary speech — material everyone else
discarded as the noise riding on lexical content — and made contour the carrier of affect, then
transposed it into operatic motif. Preserved: the contour→affect relation, validated by years of
field collection. Lost: the words. (Same move, different field: Penzias and Wilson's uneliminable
receiver noise.)

**O5 — Change of scale or level.** Individual ↔ ensemble; single realisation ↔ distribution over
realisations; micro trajectory ↔ macro observable.
*Move:* Statistical mechanics abandoned individual trajectories for ensembles. Preserved:
macroscopic observables. Lost: any statement about a particular particle.

**O6 — Status promotion.** An empirical regularity, or a persistent nuisance, is promoted from
"thing to be explained" to "axiom the theory must satisfy".
*Move:* Einstein took the stubborn failure to detect absolute motion and the equality of inertial
and gravitational mass and made them postulates. Preserved: the regularity itself, now
non-negotiable. Lost: simultaneity — something previously unquestioned had to break.
*This operator always breaks something. Name what breaks; that is the discovery.*

**O7 — Relational transposition.** Keep the relation intact, swap both relata.
*Move:* Volterra kept mass-action kinetics — rate proportional to the product of concentrations —
and swapped molecules for species. Preserved: the functional form of interaction. Lost: the
physical justification for the form, which had to be re-argued.

### 3.4 Volume

- Mode T: **20–30 candidates minimum** before stopping (with ≤ 20% of raw candidates drawn from
  the `handoff zone`, and 0% of promoted survivors from the `handoff zone`).
- Mode X: **15+ candidates**, with **operator coverage**: each of O1–O7 attempted at least once.
  (Rationale, from testing: distant fields yield fewer honest candidates; a raw-volume quota
  pushes generation toward filler that G1 kills anyway, cosmetically inflating the kill rate.
  Coverage forces breadth of *moves* instead of breadth of padding.)

Deliberately include candidates you expect to fail — the filter needs a spread. Record as:

| # | Source domain | Operator | One-line mapping (no adjectives) |
|---|---|---|---|

---

## Phase 4 — Filter

**Read the Phase 3 table as if someone else produced it.** You do not have access to why any
candidate was proposed. Judge the claim, not the argument for it.

Gates run in order, cheapest first. A candidate that fails any gate is **out** — not downgraded,
not marked "speculative but interesting", not kept for the user to decide. Softening the verdict is
the failure mode this whole skill exists to prevent.

**G1 — Renaming & SMT consistency.** Rewrite the mapping with all domain nouns replaced by X/Y/Z.
Does a non-trivial relational claim survive with **one-to-one argument correspondence** and
**parallel connectivity** of higher-order relations (not merely stripped labels)? If what remains
is "both are complex/nonlinear/high-dimensional/uncertain", the mapping was attributive. **Kill.**

**G2 — Named invariant.** Is the operator identified, and are *preserved* and *lost* both stated in
one sentence each? A transformation whose invariant cannot be named is a pun. **Kill.**

**G3 — Disanalogy.** State what explicitly does **not** transfer. If this is empty, or trivial
("of course the units differ"), the mapping has not been thought through. A real mapping always
has a sharp boundary. **Kill.**

**G4 — Executability.** State in one sentence what must be computed or observed to *execute* the
mapping under the problem's hard constraints. If that computation itself requires a capability the
constraints exclude, the mapping presupposes the solution. **Kill.**
(Added after testing: genuinely relational mappings with nameable invariants and derivable
predictions can still be circular — e.g. a discovery-curve method that requires detecting
discoveries, or a rate-based clock whose rate can only be calibrated on the outputs the method is
supposed to produce. Circularity is an operational defect invisible to G1–G3 and G5. Both observed
flavours — observation-circularity and calibration-circularity — die on this one question: *what
must you already have, to run this?*)

**G5 — Emergent prediction.** Derive one concrete, falsifiable statement that follows from the
blend and is present in **neither** source. Not "this could improve performance" — a statement that
could turn out false: a sign, an ordering, a scaling exponent, an invariance, a failure mode, a
specific quantity that must be bounded. If no such statement can be derived, there is no emergent
structure and this is a metaphor. **Kill.**

**G6 — Prior art & handoff-zone cross-check.**
- **Mandatory `handoff zone` check:** Before promoting any candidate to Phase 6, explicitly check
  `Source domain ∉ handoff zone` (including synonyms and subfields, e.g. `landslides` ↔
  `volcanology/landslide early warning`). Any match is routed to `craftsman` as a handoff,
  never kept as a Mode T or X survivor.
- **Prior-art search:** Inside `discovery-crew`, prefer delegating source verification and prior-art
  checks to `blind-librarian`. When running standalone, search directly and ALWAYS
  emit a `G6 search log (queries + outcome)` block with exact query strings even when results are
  null. Already exists in the target domain → **kill**. Exists in a neighbouring domain → hand to
  `craftsman` and remove from survivors. Partial precedent on a different carrier → flag
  on the survivor.
- *Backtest mode:* when the run is an evaluation benchmark whose answer predates the run,
  prior-art hits on the known-correct mapping are **flagged, not killed**.

**G7 — Cheapest disproof.** Name the smallest experiment, derivation or dataset check that would
kill the hypothesis within roughly a week. If nothing cheap can kill it, it is unfalsifiable in
practice. **Kill** — or, if the user has explicitly asked for long-shot material, retain in a
separately labelled section with the reason stated.
*Formal escalation:* when the survivor's emergent prediction is a formally decidable mathematical
statement (a propriety, a bound, an identifiability condition), do NOT attempt proof execution
inside `heretic` — emit **`ESCALATE → prover`** with the bare
mathematical statement and its assumptions. A proof-carrying verdict from `prover`
overrides upstream opinion.

### Rejection quota

**At least 70% of candidates must be removed from the survivor set** (kills + handoffs combined;
report the two numbers separately — a handoff is a removal, not a shame). If fewer are removed,
the filter was applied leniently — rerun Phase 4 on the survivors with stricter readings of G1 and
G5, which are the two gates that decay first. Note kill and handoff rates in the output; they are
diagnostics the user can act on.

Three to five survivors is a good result. **One survivor is a good result.** Zero survivors is a
legitimate outcome and must be reported as such, with the closest miss and the gate it failed —
never padded with the least-bad rejects.

---

## Phase 5 — Verification

Inside `discovery-crew`, prefer delegating source verification to `blind-librarian`.
When running standalone, for each survivor:
- Confirm the source-domain mechanism is real, and cite it. This is the one place citations are
  mandatory: the *source* must be real even though the *mapping* is new.
- Authors, year, title, venue. If a DOI cannot be confirmed by search, write `DOI: unverified`.
  Never invent one.
- Confirm the emergent prediction is not already known to be false.
- Log all exact search queries and outcomes in `G6 search log (queries + outcome)`.

---

## Phase 6 — Output

### Per survivor (fixed field format — always use bold field label with colon)

> **Plain-language summary first — mandatory.** Two to four sentences a domain expert with no
> methods background understands: what to do differently and why it could work. No jargon. The
> technical card follows it, never replaces it.
>
> **Short name of the mapping:** concise title.
> **Source:** field and mechanism, one sentence. *Citation.*
> **Structural match:** which relation in the signature it aligns with.
> **Operator:** O#, preserved / lost.
> **Overturned assumption:** *(Mode X only)* which item from the Phase 1.3 audit it breaks.
> **Emergent prediction:** the falsifiable statement.
> **Does not transfer:** the disanalogy.
> **Cheapest disproof:** the week-scale check (or `ESCALATE → prover`).

A survivor that lands on an intuition the user already had is a **success, not a redundancy**: the
deliverable in that case is the mechanism, the citation and the falsifiable prediction that turn a
hunch into a defensible research program. Say so explicitly when it happens.

### Then, mandatory closing sections

**Handoff zone (formerly ban list).** The nearby fields routed to `craftsman` in Phase 2
and checked against every survivor in Phase 4, so the user can object.

**Kill log.** Kill rate and handoff rate (reported separately), plus the 3–5 most interesting
rejects as one line each with the gate (`G1`–`G7`) that killed them.

**G6 search log (queries + outcome).** Exact search queries executed in Phase 4/5 and their
outcomes (including null hits), or pointer to `blind-librarian`.

**The decision I cannot make.** State in one or two sentences the specific strategic pivot the
user must answer to choose among survivors (e.g. which data asset actually exists in their hands)
— never a menu.

### Bare claim cards for `blind-inquisitor` (H5 handoff — copy verbatim)

At the very end of Phase 6, emit a clean machine-separated block containing **ONLY** the four
bare fields per survivor — zero plain-language pitch, zero citations, zero `G6` search trail,
zero operator rhetoric, zero self-assessment — so the conductor can paste it verbatim into
`blind-inquisitor`:

```markdown
## Bare claim cards for blind-inquisitor (H5 handoff)
### Card 1 — <Short name>
- **Claim:** ...
- **Stated mechanism:** ...
- **Stated prediction:** ...
- **Stated limits:** ...
```

---

## Self-check before responding

- [ ] Ambition mode asked or inferred (T/X; Mode E routed to `craftsman`); `handoff zone` matches the mode
- [ ] Approved dossier ingested without redoing Phases 1–2 (or standalone signature passes renaming + SMT 1-to-1 check)
- [ ] Contradiction stated in technical → physical form (or explicit `pure resource constraint`)
- [ ] Assumption audit lists at least three unstated assumptions, each marked data-forced or convention
- [ ] `Handoff zone` stated explicitly and cross-checked (`Source domain ∉ handoff zone`) for every survivor
- [ ] Volume rule met (T: ≥20, ≤20% raw from handoff zone; X: ≥15 with O1–O7 each attempted)
- [ ] Every survivor has a plain-language summary BEFORE its technical card, with uniform `**Field:**` labels
- [ ] Every survivor names operator, preserved/lost, disanalogy, falsifiable prediction, and cheapest disproof (or `ESCALATE → prover`)
- [ ] Removal rate ≥70% (kills + handoffs), both reported separately
- [ ] Source mechanisms cited; no invented DOIs; `G6 search log` included even when null
- [ ] Machine-separated `Bare claim cards for blind-inquisitor (H5 handoff)` block appended at the end
- [ ] Closing section states the strategic pivot, not a menu

## Standalone PI & Data Hygiene

Follow `rules/AGENTS.md`: never process unredacted patient/sensitive data; explain codes
(`G1`–`G7`, `O1`–`O7`, `T`/`X`, `handoff zone`) in words at first use when reporting to the PI;
collect PI decisions in one table (max 3 options).

---

## Known failure modes

**Attribute drift.** Under time pressure the signature quietly reacquires domain nouns and
retrieval collapses to topic search. Symptom: survivors all come from fields adjacent to the
problem. Fix: rerun the renaming test on the signature itself.

**Filter softening.** The critic starts writing "long shot but worth noting". Every such phrase is
a G5 failure that was not executed. The rejection quota exists specifically to counter the
generator's reluctance to discard its own output.

**Example capture.** If several runs on different problems converge on the same handful of
techniques, the skill has been contaminated by worked examples and is answering from a fixed
repertoire instead of searching. The operators above are illustrated only with historical moves
from unrelated fields for exactly this reason. Never add a domain-specific "always consider X"
recommendation to this file — that is how a search engine becomes a stuck record.

**Transformation without invariant.** The most dangerous failure, because the output reads well.
G2 is the guard: if preserved/lost cannot be stated in one sentence each, similarity was
manufactured without constraint and the result is a pun in technical vocabulary.

**Quota filler.** In Mode X, forcing raw volume against distant fields produces padding that G1
kills, which looks like a healthy kill rate but is theatre. The operator-coverage rule replaces
volume with breadth of moves; if coverage still yields <15 honest candidates, report that too —
a thin field is information.

**Circular brilliance.** A mapping can be relational, invariant-bearing, disanalogy-sharp and
prediction-rich, and still presuppose its own output. G4 exists because both observed flavours
(observation- and calibration-circularity) sailed through every structural gate in testing.
