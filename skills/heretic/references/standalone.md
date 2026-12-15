# Heretic Reference — Standalone Framing & Operator Examples (`standalone.md`)

Read this file when running `heretic` **standalone without an approved `Problem Dossier` from `detective`**, or when illustrating the seven licensed transformation operators (`O1`–`O7`).

---

## Standalone Phase 1 — Re-representation (when no `Problem Dossier` is supplied)

**Goal:** convert the raw problem from a domain object into a domain-neutral relational structure before entering Phase 3.

### 1.1 Structural signature
Restate the problem with every domain noun removed. No field names, no instrument names, no substance names. Only entities, relations, constraints, and what varies.

> Bad (attributes survive): "predicting patient outcome from heart imaging over time"
> Good (relations only): "estimate a monotone latent hazard from observations that are sparse, irregularly triggered by the observed process itself, and where the recorded event time is a right-open interval rather than a point"

**Renaming test — mandatory.** Replace every remaining noun with X, Y, Z. If what remains is "X is complex and Y is noisy", the signature is still attributive. Rewrite until the renamed version still states a *constraint between* X, Y, and Z with one-to-one argument binding and parallel connectivity of higher-order relations (Gentner SMT).

### 1.2 Contradiction (TRIZ technical → physical form)
State the problem as a contradiction, not a goal:
> Technical: "To get A we must increase P, but increasing P destroys B, which is equally required."
> Physical (mandatory step before separations): "Parameter P must simultaneously be HIGH (X) to achieve A and LOW (not-X) to preserve B."

Check the four separation principles against the physical contradiction: separation **in time**, **in space**, **in scale**, **in relation/condition**. If no genuine contradiction exists, state `No genuine TRIZ contradiction — pure resource constraint` instead of inventing one.

### 1.3 Assumption audit
List at least 3 unstated assumptions the literature treats as self-evident; mark each **data-forced** or **convention**. Prompt yourself across: space (Euclidean? metric?), time (uniform? ordered? observed?), objects (points? distributions? functions? operators?), observation process (independent of state? passive?), objective (differentiable? scalar?), labels (classification?), variability (noise or signal?). Conventions are the targets for `O3`/`O6` and load-bearing for Mode X.

### 1.4 Invariant hunt
Name 1–2 quantities or relations that *must* be preserved by any acceptable solution.

## Standalone Phase 2 — Handoff zone (nearby fields routed to `craftsman`)
List the 5–10 fields nearest to the problem — the ones searched by default:
- **Mode T:** exclude these fields from Phase 3 retrieval and Phase 6 survivors (route hits to `craftsman`).
- **Mode X:** exclude these AND methods-adjacent fields (the generic statistics / ML / signal-processing neighbourhoods any methodologist would try second).

State the **`handoff zone`** explicitly in the output so the user can inspect and adjust boundaries.

---

## Historical Operator Move Examples (`O1`–`O7`)

These illustrate *the structural move only* from unrelated fields. Never propose an example's own answer as a solution.

- **O1 — Lifting (abstraction):** Darwin lifted "competition for a resource growing slower than demand" out of political economy above human intent so it applied to organisms. *Preserved:* selection-pressure relation. *Lost:* agents and intent.
- **O2 — Reparametrisation:** Poincaré replaced continuous time with successive returns to a surface, converting a flow into a map. *Preserved:* qualitative orbit structure. *Lost:* exact timing between returns.
- **O3 — Change of carrier:** Shannon moved communication from semantic content to selection over a probability distribution. *Preserved:* uncertainty and its additivity. *Lost:* meaning.
- **O4 — Figure/ground inversion:** Janáček treated spoken pitch contour (discarded as noise riding on words) as the carrier of affect; Penzias & Wilson treated persistent receiver noise as signal. *Preserved:* contour→affect / residual→signal relation. *Lost:* lexical carrier / clean-background assumption.
- **O5 — Change of scale or level:** Statistical mechanics replaced individual trajectories with ensembles. *Preserved:* macroscopic observables. *Lost:* statements about a particular particle.
- **O6 — Status promotion:** Einstein promoted failure to detect absolute motion and inertial/gravitational mass equality to axioms. *Preserved:* the empirical regularity. *Lost:* simultaneity (what breaks is the discovery).
- **O7 — Relational transposition:** Volterra kept mass-action kinetics (rate ∝ product of concentrations) and swapped molecules for biological species. *Preserved:* interaction form. *Lost:* chemical justification (re-argued ecologically).
