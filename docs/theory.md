# Theoretical Foundations

The team's mechanics are grounded in seven established principles from creativity research, philosophy of science, empirical methodology, and LLM agent architecture. Each theory is applied pragmatically — only where it produces an observable, checkable constraint on agent output.

**Wiki navigation:** [Architecture](README.md) · [Role Catalog](roles.md) · [Theoretical Foundations](theory.md) · [Codes & Guardrails](reference.md) · [Worked Example](walkthrough.md)

---

## 1. Epistemic Contracts (Role = Assertion Boundary)

Instead of sharding agents by scientific specialty ("cardiologist agent", "statistician agent"), all roles share one problem dossier and one domain grounding pack and differ **only in which kinds of sentences their output may contain** (fact, representation, hypothesis, verdict, proof, design, analysis, graded claim, arrangement, prose, provenance). Mixing generation with evaluation or literature recon with invention in one role is the failure mode this architecture eliminates.

## 2. TRIZ — Contradictions and Psychological Inertia

- **Primary sources:** Altshuller & Shapiro (1956); Altshuller (1984), *Creativity as an Exact Science*; Altshuller (1998), *40 Principles*.
- **Applied in:** `detective`, `heretic`.
- **Why it is here:** Naming familiar methods imports their entire solution neighbourhood (*psychological inertia*). `detective` strips method vocabulary from the problem statement and converts the bottleneck from a **technical contradiction** (*improving A worsens B*) into a **physical contradiction** (*parameter P must simultaneously be high and low*), then tests Altshuller's four separation principles (time, space, scale, condition).
- **Pragmatic bound:** The full 39 × 40 contradiction matrix is omitted; pure resource constraints (e.g. insufficient sample size) take an explicit escape branch instead of fabricating a contradiction.

## 3. Structure-Mapping Theory (SMT) & Conceptual Blending

- **Primary sources:** Gentner (1983), *Structure-Mapping: A Theoretical Framework for Analogy* (*Cognitive Science*, 7(2), 155–170); Yan, Forbus & Gentner (2003), *A Theory of Rerepresentation in Analogical Matching*; Fauconnier & Turner (1998), *Conceptual Integration Networks* (*Cognitive Science*, 22(2), 133–187); Boden (2004), *The Creative Mind*.
- **Applied in:** `detective`, `heretic`.
- **Why it is here:** Surface attribute matching ("both systems are noisy and nonlinear") produces empty metaphors. SMT requires mapping **higher-order relations** with **one-to-one correspondence** and **parallel connectivity** (`G1`), plus controlled re-representation via seven typed operators (`O1`–`O7`) that explicitly declare what is preserved and what is lost (`G2`). Conceptual blending supplies the quality test: a valid blend must yield an **emergent prediction** present in neither input alone (`G5`). Boden's *transformational creativity* grounds Mode `X`: overturning a convention identified in the assumption audit.

## 4. Blind Variation & Selective Retention (BVSR) + Falsification

- **Primary sources:** Campbell (1960), *Psychological Review*, 67(6), 380–400; Simonton (2011), *Review of General Psychology*, 15(2), 158–174; Popper (1959), *The Logic of Scientific Discovery*; Platt (1964), *Strong Inference* (*Science*, 146(3642), 347–353).
- **Applied in:** `heretic`, `inquisitor`, `prover`, `saboteur`.
- **Why it is here:** Creative progress requires separating wide candidate generation from ruthless truth-conditioned selection. Popper's logical asymmetry governs `prover` and `saboteur`: a single verified counterexample refutes a universal claim (`REFUTED`), whereas numerical agreement alone never proves it. Platt's strong inference drives `saboteur` to rank tests by **cheapest disproof first** (~1-week check, synthetic-first regime ladder, mandatory ablations and negative controls).
- **Pragmatic bound:** BVSR does not mandate a fixed rejection percentage on an external batch. `inquisitor` therefore treats 60% only as a **diagnostic re-check trigger** on candidate batches (`N ≥ 3`), never as a quota forcing false rejections on sound cards, and disables it completely for Methodology review and Gate `KP`.

## 5. Registered Reports & File-Drawer Defense

- **Primary sources:** Chambers (2013), *Cortex*, 49(4), 609–610; Chambers & Tzavella (2022), *Nature Human Behaviour*, 6, 29–42; Rosenthal (1979); Franco, Malhotra & Simonovits (2014).
- **Applied in:** `librarian`, `saboteur`, `bureaucrat`, `arbiter`, `bookkeeper`.
- **Why it is here:** Locking hypotheses, metrics, baselines, and computational dependencies (`uv.lock` SHA-256) before running analysis prevents post-hoc cherry-picking and silent environment drift. Exploratory findings are physically quarantined. Because published literature under-reports null findings (*file-drawer problem*), `librarian` runs explicit queries for replication failures and null results, and distinguishes symmetric (`E2` vs. `E2`) from asymmetric (`E1` vs. isolated `E3`/`E4`) disputes to prevent false balance.

## 6. Blinding Against Confirmation Bias & LLM Sycophancy

- **Primary sources:** Nickerson (1998), *Confirmation bias* (*Review of General Psychology*, 2(2), 175–220); Sharma et al. (2024), *Towards Understanding Sycophancy in Language Models* (*ICLR 2024*, arXiv:2310.13548).
- **Applied in:** `blind-inquisitor`, `blind-prover`, `blind-librarian`, `curator`.
- **Why it is here:** RLHF-trained language models systematically defer to persuasive framing and user preferences (*sycophancy*), and asking a single context to "ignore the preceding argument" fails reliably. Isolation is therefore enforced **structurally at the input boundary**: the three blind agents start with empty context and receive only bare machine-separated artefacts (`H2`, `H5`, `H6`, `H8`, `H10`, `H12`). Similarly, `curator` excludes the PI's wished-for headline so structural prominence follows claim grade, not hope.

## 7. Append-Only Provenance, AGM Belief Revision & Context Hygiene

- **Primary sources:** Alchourrón, Gärdenfors & Makinson (1985), *Journal of Symbolic Logic*, 50(2), 510–530 (AGM theory change); Lin et al. (2025), *Sleep-time Compute* (arXiv:2504.13171); Rasmussen et al. (2025), *Zep: A Temporal Knowledge Graph Architecture* (arXiv:2501.13956).
- **Applied in:** `bookkeeper`, `janitor`.
- **Why it is here:** Long agent threads accumulate refuted hypotheses and superseded decisions (*context rot* and *belief inertia*), yet mutating logs destroys scientific auditability. Separating **`bookkeeper`** (strictly append-only immutable archive) from **`janitor`** (read-only phase-boundary distillation tagging items `ACTIVE`, `SUPERSEDED`, `RETRACTED`, or `OPEN`) achieves AGM-style contraction of refuted branches without erasing a single historical record.
