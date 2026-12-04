# Architecture & Workflow

**Epistemic Agent Contracts** separates a research team by **what each role is allowed to assert**, not by scientific discipline. Every role receives the same problem representation and domain grounding; isolation is enforced at input boundaries so critics and verifiers cannot be steered by proponents' arguments.

**Wiki navigation:** [Architecture](README.md) · [Role Catalog](roles.md) · [Theoretical Foundations](theory.md) · [Codes & Guardrails](reference.md) · [Worked Example](walkthrough.md)

> [!CAUTION]
> **Use at your own risk:** This package is provided as-is under the [Apache-2.0 License](../LICENSE). The authors accept no responsibility or liability for data loss, system damage, or any other damages arising from its use.

---

## System Diagram (14 Skills, 3 Blind Agents, 6 PI Checkpoints)

```mermaid
flowchart TD
    PI["Human PI (6 fixed checkpoints)"]
    CREW["discovery-crew (conductor & uv consent)"]

    subgraph PREP["1. Framing & Grounding"]
        DET["detective (problem dossier)"]
        LIB["blind-librarian / librarian (domain grounding pack)"]
    end

    subgraph GEN["2. Generative Cell (fast, cheap)"]
        CRF["craftsman (Mode E & handoff zone)"]
        HER["heretic (Modes T / X, G1-G7)"]
        INQ1["blind-inquisitor / inquisitor (K1-K7)"]
        PRV["blind-prover / prover (sympy / numpy / Lean 4)"]
    end

    subgraph EMP["3. Empirical Cell (slow, once per study)"]
        SAB["saboteur (prereg & uv.lock spec)"]
        INQ2["blind-inquisitor (Methodology review)"]
        BUR["bureaucrat (uv run --frozen analysis)"]
        INQ3["blind-inquisitor (Methodology review)"]
        ARB["arbiter (graded claims table C1-C4)"]
    end

    subgraph WRT["4. Writing Cell"]
        CUR["curator (skeleton & T1-T3 tiers)"]
        INQ4["blind-inquisitor (Gate KP)"]
        COP["copyeditor (prose & row mapping)"]
    end

    subgraph MEM["5. Provenance & Context Hygiene"]
        BKP["bookkeeper (append-only archive)"]
        JAN["janitor (read-only state brief)"]
    end

    PI --> CREW
    CREW --> DET
    CREW --> LIB
    DET -- "H1 / CP1: approve dossier + handoff zone" --> PI
    LIB -- "H2: grounding pack (E1-E4)" --> DET
    PI -- "CP2: Mode E / T / X" --> CRF
    PI -- "CP2: Mode T / X" --> HER
    HER -- "H3/H4: nearby hits" --> CRF
    HER -- "H5: bare claim cards only" --> INQ1
    INQ1 -- "H6: K7 formal escalation" --> PRV
    INQ1 -- "H7 / CP3: survivors + pivot" --> PI
    PRV -- "PROVED / REFUTED / UNDECIDED" --> PI

    PI --> SAB
    SAB -- "H8: bare plan" --> INQ2
    INQ2 -- "CP4: lock prereg + uv.lock SHA-256" --> PI
    PI --> BUR
    BUR -- "H10: bare results" --> INQ3
    INQ3 --> ARB
    ARB -- "H11 / CP5: sign claims table" --> PI

    PI --> CUR
    CUR -. "CP6: if figure missing" .-> PI
    CUR -- "H12: bare Part B table" --> INQ4
    INQ4 -- "H13: approved skeleton + claims table" --> COP

    DET -. "logs" .-> BKP
    INQ1 -. "verdicts" .-> BKP
    PRV -. "PEP 723 code" .-> BKP
    SAB -. "hashes" .-> BKP
    ARB -. "claims table" .-> BKP
    COP -. "row mapping" .-> BKP
    BKP -- "read-only" --> JAN
    JAN -- "ACTIVE / SUPERSEDED / RETRACTED / OPEN" --> CREW
```

---

## Five Contract Primitives

No skill may silently combine two primitives:

1. **Representation:** `detective` — formalizes the problem without proposing solutions.
2. **Evidence & provenance:** `librarian` (cited external facts), `bookkeeper` (append-only archive), `janitor` (read-only working state brief).
3. **Generation & design:** `craftsman` (precedented transfers), `heretic` (cross-domain hypotheses), `saboteur` (falsification experiments).
4. **Verification & filtering:** `inquisitor` (adversarial verdicts), `prover` (machine-checked math), `bureaucrat` (locked execution), `arbiter` (claim ceilings).
5. **Arrangement & rendering:** `curator` (document structure & prominence tiers), `copyeditor` (restrained scientific prose).

---

## Six Fixed PI Checkpoints

Everything between checkpoints runs autonomously; nothing passes a checkpoint without explicit PI approval:

| # | Checkpoint | What the PI decides |
|---|---|---|
| **CP1** | Dossier + `handoff zone` approval | Confirms problem signature, constraints, and nearby fields routed to `craftsman`. |
| **CP2** | Ambition mode (`E` / `T` / `X`) | Chooses precedent transfer (`E`), cross-domain transfer (`T`), or assumption-breaking (`X`). |
| **CP3** | Survivor grading + strategic pivot | Grades survivors ("months of my life" scale) and answers the tacit pivot only the PI knows. |
| **CP4** | Preregistration + `uv.lock` sign-off | Locks both the preregistration hash and the study's `uv.lock` SHA-256 in `bookkeeper`. |
| **CP5** | Claims-table sign-off | Approves the `C1`–`C4` claim ceilings before manuscript drafting starts. |
| **CP6** | Figure-plan checkpoint *(conditional)* | Fires only if `curator` needs a display item absent from the empirical cell's output inventory. |

---

## Blind Boundaries (Why Three Agents Have Empty Contexts)

In Claude Code and Antigravity, three roles run as separate subagents (`agents/blind-*.md` and `claude-agents/blind-*.md`) with empty conversation history:

- **`blind-inquisitor`** (`inquisitor`): receives ONLY bare claim cards (`H5`), a neutral `domain grounding pack`, a bare methodology block (`H8`/`H10`), or a bare Part B allocation table (`H12`). Proponent arguments, search trails, author identity, PI wishes, and prior verdicts are stripped at the boundary.
- **`blind-prover`** (`prover`): receives ONLY the bare mathematical statement and its assumptions (`H6`).
- **`blind-librarian`** (`librarian`): receives ONLY the research question and problem dossier (`H2`), never candidate hypotheses, preventing confirmation-biased search.

Blind agents never write files and never install software. They return verbatim records in their final message for `discovery-crew` / `bookkeeper` to log.
