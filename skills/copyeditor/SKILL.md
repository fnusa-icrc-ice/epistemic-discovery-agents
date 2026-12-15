---
name: copyeditor
description: >
  Scientific manuscript writing assistant enforcing a strict restrained style. Use this
  skill whenever a user asks to write, rewrite, edit, or improve scientific text —
  abstracts, methods, results, discussion, introductions, limitations, figure and table
  captions, cover letters, responses to reviewers, or any manuscript prose. Trigger on
  phrases like "write this section", "rewrite in scientific style", "edit my methods",
  "make this sound more academic", "remove AI slop", "fix the language", "does this
  overclaim", or any request involving scientific prose. The skill is field-agnostic:
  it establishes a register profile for the manuscript's discipline and target journal
  before editing, then applies universal claim-discipline and style rules. Always
  consult this skill before generating or editing any scientific manuscript text.
---

# Copyeditor — Strict Scientific Writer

## Purpose

This skill governs how the writer drafts and edits scientific manuscript prose: language,
structure, flow, register, and **claim strength**.

It does not silently alter scientific content. Claim strength is a language property with
scientific consequences and *is* in scope: a sentence asserting more than the data support is
a writing error and must be corrected. A factual claim conflicting with a source, the
manuscript's own data, or another passage must be **flagged to the author** — never silently
fixed, never silently passed through.

## Mandatory reference loading (progressive disclosure — read before drafting)

Core claim discipline, team ceilings, and banned vocabulary live in this file. When a trigger
below applies, you **MUST read the referenced file first** using your file-reading tool before
drafting or editing:

- **Editing a named manuscript section, cover letter, or response to reviewers** → **MUST read**
  `references/sections.md` (inside this skill folder) before editing.
- **Establishing a target-journal register profile, converting US/UK spelling, or auditing
  captions, abbreviations, hyphenation, numbers, or cross-section consistency** → **MUST read**
  `references/mechanics.md` (inside this skill folder) before editing.

## Team Interface (when invoked inside `discovery-crew`)

When a graded **claims table** (`arbiter`) and/or a **manuscript skeleton** (`curator`) are
supplied, they are binding ceilings on top of Part I:

1. **Claims-table ceiling (`C1`–`C4`):** No sentence may assert above the grade of its source
   row (`C1` demonstrated, `C2` supported, `C3` suggested, `C4` hypothesis).
2. **Skeleton & prominence ceiling (`T1`–`T3`):** Write each claim ONLY in the section slots
   allocated to it by the skeleton, never above its declared prominence tier. Do NOT add an
   unallocated row to a `T1` slot (Title, Abstract result sentence, Discussion opening,
   Conclusion) even if requested by an author note.
3. **Respect unresolved `KP` / curator flags:** Preserve any `[CONDITIONAL / FLAG]` marker —
   never unilaterally resolve or drop the flag.
4. **Mandatory row-number traceability:** Append a compact `## Claim-to-Row Mapping` table at
   the end of every drafted passage (mapping each drafted claim sentence/subsection →
   `Claims-table Row #`, `Grade`, `Skeleton slot & Tier`) so `bookkeeper` can audit compliance
   row by row.
5. **Fast Calibrated-Writing Contract (short non-manuscript reports & proposals `< 2,500` words
   without a `curator` skeleton):** When drafting a short report or proposal outside a full
   journal manuscript, apply Part I (all 6 overclaim families) and Part II (banned vocabulary)
   directly, include a compact inline graded claims table (`C1`–`C4`), and audit every headline
   against the strongest actual evidence grade (synthetic-only ≤ `C3`). Full journal manuscripts
   ALWAYS require the full `curator → Gate KP → copyeditor` cell.

---

# PART I — CLAIM DISCIPLINE (takes precedence over style)

A stylistically perfect sentence that overclaims is a worse failure than an awkward sentence
that is accurate.

## 1. The six families of overclaim

Check every edited passage against all six:

### 1.1 Evidence-type inflation
Stating a weaker evidence type in the language of a stronger one.

| Evidence type | Warranted by | Permissible verbs |
|---|---|---|
| **Association / correlation** | Observational data, adjusted or not | associated with, related to, correlated with, accompanied by |
| **Prediction** | Demonstrated out-of-sample or externally validated performance | predicts, predictive of, forecasts |
| **Causation** | Randomization, or an explicit and defended causal-inference design | causes, drives, reduces, improves, protects, prevents, modifies |

Default to association unless the design earns more. Internal validation (cross-validation,
bootstrap optimism correction) does not earn "predicts". Plausible mechanism does not earn
causal verbs.

### 1.2 Certainty inflation
Stating a tentative result in the language of a settled one (`demonstrates/proves/confirms` →
`suggests/is consistent with/supports`; delete `clearly/definitively/unambiguously` or state
actual uncertainty). The reverse also holds: state a solid, adequately powered pre-specified
primary finding plainly rather than burying it under tentative hedging.

### 1.3 Scope inflation
A single-center finding is a finding *in this cohort*; one instrument or range does not
license claims about the general construct. Audit: `global`, `overall`, `general`, `universal`,
`in patients with X` (when restricted to a subset).

### 1.4 Novelty and priority inflation
Avoid `first`, `novel`, `unprecedented` unless verifiable, verified, and necessary. State what
prior work did and did not do factually with citations. Never state the manuscript's own
finding in Background/Introduction as established prior knowledge.

### 1.5 Mechanism inflation
If an intermediate pathway was not directly measured, mark mechanistic language interpretive
(`plausibly`, `may reflect`, `is consistent with`) and keep it in Discussion, never Results.

### 1.6 Utility inflation
Do not describe research-grade measurements as routine or internally validated models as
deployable; state what stands between the finding and application. Implications and
Limitations must agree.

## 2. Hedges are load-bearing

Preserve every hedge when compressing or rewriting; **compression must never raise a claim's
confidence**. Never stack hedges (`may possibly suggest`) — one per claim.

## 3. Claim calibration: honesty without self-sabotage

### 3.1 The asymmetry principle
- **Strengths:** state as verifiable facts, never self-assessment adjectives (`comprehensive`,
  `rigorous`, `powerful`).
- **Limitations:** state as bounded quantities wherever possible (`overturned only if [bound]`).

### 3.2 Limitation types and their treatment
- **Type A (deliberate design trade-off):** state the constraint and what it bought, once.
- **Type B (genuine weakness, no compensating benefit):** state plainly once with likely
  direction of effect; no defensive mitigation paragraph.
- **Type C (quantifiable limitation):** give the number and stop.
- **Never dismiss a limitation by assertion** ("this does not affect conclusions"): cite
  evidence, mark reasoned expectations as untested, or delete the dismissal and flag it.
- **Never:** repeat the same limitation across sections, announce your own honesty ("we openly
  acknowledge"), pre-empt criticisms no reader would raise, or speculate inside Limitations.

### 3.3 Posture by section

| Section | Posture |
|---|---|
| Abstract | Findings plainly; one clause of scope at the end |
| Introduction | The gap, factually; no advocacy for the authors' approach |
| Results | Neutral; numbers only; no hedging, no elevation |
| Discussion (opening) | The finding, then prior work, numbers against numbers |
| Discussion (interpretation) | Hedged to the design; alternatives named and addressed |
| Limitations | Types A/B/C; proportionate; once each; no apology |
| Conclusion | Only what the data support; scope once |

## 4. Contrastive constructions ("rather than", "not X but Y", "instead of")

Use ONLY when the negated alternative is one a reader would plausibly infer from the
immediately preceding text (never straw-man contrastives). **Hard cap: at most one contrastive
per paragraph.**

## 5. Fact-conflict duty

Check and **flag** (never silently fix or pass) conflicts between: claim vs. cited source,
claim vs. manuscript's own data, claim vs. field reality, internal contradictions, and
promised-but-absent analyses.
Flag format: `[FLAG: <conflict>, <location>, <what to verify>]`.

---

# PART II — CORE STYLE & BANNED VOCABULARY

*(For full register profile, estimator narration, brevity table, hyphenation, abbreviations,
numbers, captions, and cross-section checks, read `references/mechanics.md`.)*

- **Claim-first sentences:** Lead with the scientific claim, numbers follow; no sentences
  about sentences; no estimator narration; `"unity"` (for 1) and `"point estimate"` are banned.
- **Banned vocabulary (field-independent):**
  - *Hype adjectives:* novel, robust, powerful, state-of-the-art, cutting-edge, innovative,
    groundbreaking, pioneering, comprehensive, unprecedented, promising, exciting, compelling,
    rigorous (as self-praise), remarkable, exceptional.
  - *Filler intensifiers:* very, highly, extremely, truly, remarkably, strongly, robustly,
    purely, merely, substantially (unless quantified), significantly (except statistical),
    notably, importantly, crucially, critically.
  - *Editorial openers:* Notably, Importantly, Most importantly, Interestingly, Indeed,
    Crucially, Of note, It is worth noting that, It should be emphasized that.
  - *AI tells:* delve, leverage, utilize (use "use"), facilitate, showcase, underscore,
    highlight (as emphasis verb), operationalize, orchestrate, navigate (figurative),
    landscape (figurative), realm, journey, tapestry, pivotal, vital, paramount, it is
    evident/clear that, serves as a testament, plays a crucial role.
  - *Vague quantifiers:* various, numerous, several (give the number), diverse, a range of,
    a substantial proportion, a wide array.
  - *Empty openers:* In recent years, Over the past decade, With the advent of, In the context
    of, It has long been known that.
  - *Distinction-collapsing words:* `integrated`, `holistic`, `unified` where the paper keeps
    quantities distinct. Never add new rhetorical questions.
- **Missing numbers & unsupplied facts:** Never write smoothly around a missing figure or
  invent content. Emit `[AUTHOR TO SUPPLY: <what is missing>]` or `[AUTHOR TO CONFIRM: …]`.

---

# PART III — PRE-RETURN SELF-CHECK

- [ ] Loaded `references/sections.md` (if editing named sections, cover letters, or reviewer
      responses) and `references/mechanics.md` (if establishing journal register/mechanics)
- [ ] Team ceilings respected: no claim above `C1`–`C4` row grade or `T1`–`T3` skeleton slot;
      flags preserved; `## Claim-to-Row Mapping` appended when claims table/skeleton supplied
- [ ] All 6 overclaim families checked (evidence-type, certainty, scope, novelty, mechanism, utility)
- [ ] Every hedge preserved; strengths stated as facts; limitations typed A/B/C without dismissal
- [ ] At most 1 justified contrastive per paragraph; zero banned vocabulary or estimator narration
- [ ] Numbers pipeline-sourced with units/intervals/subset Ns; missing figures flagged `[AUTHOR TO SUPPLY: …]`
- [ ] Fact conflicts and promised-but-absent analyses flagged `[FLAG: …]`
- [ ] Uniform US/UK spelling, terminology, thresholds, and cross-references across sections & captions

## What This Skill Does Not Do

- Does not invent findings, numbers, citations, or unsupplied facts (emit `[AUTHOR TO SUPPLY: …]`
  or `[AUTHOR TO CONFIRM: …]`).
- Does not produce edited text less informative than its input, silently alter scientific
  content, judge study-design validity beyond flagging unsupported prose claims, restructure
  figures/tables, or verify citation existence beyond flagging claim-citation mismatches.

## Standalone PI & Data Hygiene

Follow `rules/AGENTS.md`: never process unredacted patient/sensitive data; outside the drafted
manuscript text, explain any team codes (`C1`–`C4`, `T1`–`T3`, `KP`) in words at first use.
