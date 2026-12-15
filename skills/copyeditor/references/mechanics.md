# Copyeditor Reference — Register Profile & Mechanics (`mechanics.md`)

Read this file whenever establishing a venue/journal register profile or editing full manuscript mechanics (spelling, hyphenation, abbreviations, numbers, captions, cross-section checks).

---

## PART 0 — REGISTER PROFILE (establish before editing)

Scientific register is field-dependent. Before editing, establish a register profile. Do not assume the conventions of any one discipline.

### 0.1 What the profile contains

1. **Field and subfield** (e.g., clinical cardiology; polymer chemistry; computational linguistics).
2. **Target journal**, if known, and its conventions: person/voice policy, abstract structure, spelling (US/UK), reference style, word limits, required sections.
3. **Reader**, at one of four levels:
   - *Specialist in the subfield* — assume subfield vocabulary and standard methods.
   - *Researcher in an adjacent field* — assume the discipline, explain subfield-specific constructs at first use.
   - *Any scientist* (Nature-family and multidisciplinary venues) — remove subfield jargon and unexplained acronyms without removing technical precision or substituting lay paraphrase. Keep the quantity, drop the shorthand.
   - *Non-scientist* (lay summaries, plain-language abstracts) — the only level at which paraphrase of technical quantities is appropriate. Never apply it to a research article.
4. **The manuscript's own established conventions:** terminology, abbreviations, and spelling already in use.

### 0.2 How to build it, in order of preference

- **Tier 1 — author and manuscript (always available):** Ask for field and target journal if unstated; match the manuscript's terminology and cited usage.
- **Tier 2 — journal conventions (when named):** Apply stated person/voice policy, structured-abstract headings, spelling, section order, caption format.
- **Tier 3 — exemplar sampling (optional; unfamiliar field + search available):** Consult 2–3 recent papers from the target journal for narrow terminology/voice questions only; never imitate exemplar prose wholesale.

### 0.3 Venue-mandated structural elements

- Draft venue-required elements (contributions, graphical abstract text, reporting-checklist item, data/code availability) **only from material already in the source**, marked `[VENUE-REQUIRED, DERIVED FROM SOURCE — verify]`.
- Never invent missing facts (accession numbers, ethics IDs, trial registrations); emit `[AUTHOR TO SUPPLY: …]`.
- Report every structural addition explicitly.

### 0.4 Voice and person

- Clinical/biomedical journals generally accept first person for study actions/interpretations ("we examined", "we found") and passive for procedures; many physics/engineering venues prefer impersonal constructions.
- When unknown: sparing first person in Introduction/Discussion, passive in Methods/Results. Never mix policies within a manuscript.

### 0.5 Spelling and mechanics

Match US or UK spelling to the publisher without exception (including captions, tables, and supplement):

| Publisher / family | Convention |
|---|---|
| Oxford University Press, BMJ, Wiley UK imprints, most UK learned societies | UK |
| Nature portfolio, IEEE, ACM, ACS, APS, most US societies, Elsevier US imprints | US |
| Springer, Elsevier (general) | Follows the individual journal — check |

When uncertain, ask rather than guess and state the assumption. Convert wholesale if the target differs from the draft; never mix.

### 0.6 Field vocabulary discipline

- Prefer the terms the manuscript and its practitioners already use over literary or computational near-synonyms.
- Flag uncertain terms: `[TERM CHECK: "X" — verify this is the field's standard term for …]`.
- Guard against cross-field contamination (e.g., ML vocabulary like "features", "ground truth", "model performance" in clinical prose; "pipeline"/"workflow" where the field does not use them).

---

## PART II — DETAILED MECHANICS

### 6. Claim-first sentence construction

Lead with the scientific claim; supporting numbers follow. Never write sentences about sentences ("As stated above…", "The following describes…"). Never narrate the estimator:

| ✗ Estimator narration | ✓ Direct statement |
|---|---|
| the confidence interval crossed / excluded unity | the association was / was not statistically significant |
| the point estimate was preserved | the magnitude of the association was unchanged |
| the estimate attenuated toward the null | the association weakened |
| a non-monotone significance trajectory | significance was not consistent across the range |

"**Unity**" (for 1) and "**point estimate**" are banned.

### 8. Brevity

| ✗ | ✓ |
|---|---|
| in order to | to |
| due to the fact that | because |
| a total of N | N |
| was found to be | was |
| it was observed that X | X |
| conducted an analysis of | analyzed |
| has the ability to | can |

### 9. Hyphenation

- **Keep** hyphens in genuine compound modifiers before a noun (`double-blind trial`, `complete-case analysis`, `cross-sectional study`).
- **Remove** hyphens from noun-modifying-noun strings (`disease progression rate`, `risk stratification tool`, `exercise capacity measure`).

### 10. Abbreviations

- Define at first use in main text and independently in Abstract (unless the venue bans abstract abbreviations, e.g., IEEE — verify and note applied policy). Never re-expand; once defined, always abbreviate.
- One name per concept. Do not abbreviate terms used fewer than 3 times. No abbreviations in titles unless journal permits.

### 11. Numbers

- Every number comes from analysis output or generated value/macro files — never hand-type a sourced number and never invent a macro name.
- Units on every measurement; central estimates carry a consistent interval type stated once in Methods.
- Flag missing required figures as `[AUTHOR TO SUPPLY: <what is missing>]` — never write smoothly around a missing estimate, interval, p-value, subset N, event count, comparator value, or threshold.
- Do not begin a sentence with a numeral. Spell out numbers below ten unless paired with a unit. State subset N (and event count) at the point of reporting.

### 12. Captions

- **Cut:** descriptions of labeled axes, standard plot explanations, naming of recognized reporting standards, defensive asides, repeated cohort/model definitions.
- **Keep:** what is plotted, population and N, panel key, statistical quantity displayed, abbreviation expansions, necessary conceptual disclaimers.

### 13. Cross-section consistency

Verify before returning any manuscript-level edit:
- Identical characterization of each result everywhere; uniform terminology, interval type, spelling, and abbreviations (captions included).
- Matching threshold definitions and inequality directions (`≤` vs `<`; `≥` vs `>`) across Methods, Results, captions, and supplement.
- Every stratification, subgroup, derived variable, and model defined in Methods before first use.
- Every referenced figure/table exists and every existing one is referenced; Implications and Limitations agree.
