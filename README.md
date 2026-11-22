# Výzkumný agentní LLM tým založený na epistemickém kontraktu

**Sada instrukcí (skills) pro výzkumný tým AI agentů.** Každá role v týmu má přesně vymezeno, co smí tvrdit: jedna hledá doložená fakta, jiná navrhuje hypotézy, další je nezávisle kritizuje, ověřuje výpočtem, navrhuje studii, počítá podle plánu nebo píše text. O směru práce rozhoduje vždy člověk.

> [!NOTE]
> **Sada se právě připravuje a zveřejníme ji do DATUM.**
> Chcete dostat upozornění? Nahoře na této stránce klikněte na **Watch › Custom**, zaškrtněte **Releases** a potvrďte **Apply**. Potřebujete k tomu účet na GitHubu (zdarma).

> [!WARNING]
> **Do Claude, Gemini ani jiných cloudových nástrojů nevkládejte data pacientů** ani jiné citlivé údaje. Všechno, co agent čte, odchází na servery poskytovatele.

---

## Obsah

1. [Co je skill a co tato sada dělá](#co-je-skill-a-co-tato-sada-dělá)
2. [Kterou cestu zvolit](#kterou-cestu-zvolit)
3. [Krok 0: stažení sady (jen pro cesty A a C)](#krok-0-stažení-sady-jen-pro-cesty-a-a-c)
4. [Cesta A: Claude na webu, bezplatný účet](#cesta-a-claude-na-webu-bezplatný-účet)
5. [Cesta B: Claude na webu, placený účet](#cesta-b-claude-na-webu-placený-účet)
6. [Cesta C: Gemini na webu](#cesta-c-gemini-na-webu)
7. [Cesta D: Claude Code](#cesta-d-claude-code)
8. [Cesta E: Antigravity](#cesta-e-antigravity)
9. [Když něco nefunguje](#když-něco-nefunguje)
10. [Aktualizace a odinstalace](#aktualizace-a-odinstalace)
11. [Zpětná vazba](#zpětná-vazba)
12. [Pro pokročilé: struktura repozitáře](#pro-pokročilé-struktura-repozitáře)

---

## Co je skill a co tato sada dělá

**Skill** je písemný postup, podle kterého AI pracuje na určitém typu úkolu. Technicky je to složka se souborem `SKILL.md`. Nic se neinstaluje do počítače, jen AI dostane návod. Když se váš požadavek hodí k některé skill, AI si ji přečte a řídí se jí.

Tato sada obsahuje několik skills, které spolu tvoří **tým rolí**. Role se neliší oborem, ale tím, **co smějí tvrdit**:

```mermaid
flowchart LR
    P(["Váš výzkumný<br/>problém"]) --> F["Role, které<br/>hledají fakta"]
    F --> G["Role, které<br/>navrhují hypotézy"]
    G --> K{"Nezávislá<br/>kontrola"}
    K -- "většina neprojde" --> X["❌ zamítnuto"]
    K -- "projde málo" --> H(["👤 Vy rozhodujete<br/>o směru"])
    H --> E["Role pro návrh studie,<br/>analýzu a psaní"]
```

**Kde to funguje naplno:** v aplikacích **Claude Code** a **Antigravity**. Tam každá role běží zvlášť a kontrola nevidí, jak navrhovatel svůj nápad zdůvodnil, takže se jím nenechá ovlivnit.

**Na webu (Claude, Gemini)** sada funguje jen jako skills v jednom rozhovoru. Kontrola tam vidí celý rozhovor, a proto je méně nezávislá. Výstupy berte s větší rezervou.

| | A: Claude web, zdarma | B: Claude web, placený | C: Gemini web | D: Claude Code | E: Antigravity |
|---|:---:|:---:|:---:|:---:|:---:|
| Co potřebujete | účet Claude | účet Claude Pro a vyšší | účet Google, 18+ | účet Claude Pro a vyšší | účet Google |
| Instalace | po jedné skill | celá sada najednou | po jedné skill | celá sada najednou | celá sada najednou |
| Role běží odděleně | ✗ | ✗ v chatu, ✓ v Claude Code | ✗ | ✓ | ✓ |
| Aktualizace | ručně | automaticky | ručně | příkazem | příkazem |
| Obtížnost | ⭐ | ⭐ | ⭐ | ⭐⭐ | ⭐⭐ |

---

## Kterou cestu zvolit

```mermaid
flowchart TD
    S(["Kde chcete sadu používat?"])
    S --> W["V prohlížeči"]
    S --> PC["V aplikaci na svém počítači"]
    W --> C1["Claude<br/>bezplatný účet"] --> A["➡️ Cesta A"]
    W --> C2["Claude<br/>Pro, Max, Team…"] --> B["➡️ Cesta B"]
    W --> G["Gemini"] --> CC["➡️ Cesta C"]
    PC --> D1["Claude Code"] --> D["➡️ Cesta D"]
    PC --> E1["Antigravity"] --> E["➡️ Cesta E"]
```

Nevíte, jaký máte účet Claude? Na [claude.ai](https://claude.ai) klikněte vlevo dole na své jméno. U bezplatného účtu je uvedeno **Free plan**.

---

## Krok 0: stažení sady (jen pro cesty A a C)

Pro cesty B, D a E nic stahovat nemusíte, pokračujte rovnou na svou cestu.

```mermaid
flowchart LR
    a["Stránka repozitáře<br/>na GitHubu"] --> b["vpravo<br/>Releases"] --> c["nejnovější verze<br/>(Latest)"] --> d["Assets ›<br/>skills-web.zip"] --> e["rozbalit<br/>(dvojklik)"]
```

1. Na této stránce vpravo najděte nadpis **Releases** a klikněte na nejnovější verzi, označenou zeleně **Latest**.
2. Dole v části **Assets** klikněte na soubor **`skills-web.zip`**. Stáhne se do složky Stažené soubory.
3. Soubor rozbalte. Ve Windows na něj klikněte pravým tlačítkem › **Extrahovat vše**, na Macu stačí dvojklik.
4. Vznikne složka se dvěma podsložkami:

```
skills-web/
├── pro-claude/    ← pro cestu A: jeden soubor .zip pro každou skill
└── pro-gemini/    ← pro cestu C: jeden soubor .zip pro každou skill
```

> [!IMPORTANT]
> **Soubory `.zip` uvnitř podsložek už nerozbalujte a nepřejmenovávejte.** Nahrávají se tak, jak jsou. Claude a Gemini potřebují každý trochu jiné uspořádání souborů, proto jsou podsložky dvě.

---

## Cesta A: Claude na webu, bezplatný účet

Skills se nahrávají po jedné. Zabere to asi 10 minut.

```mermaid
flowchart LR
    a["⚙️ Settings ›<br/>Capabilities"] --> b["zapnout<br/>Code execution<br/>and file creation"] --> c["Customize ›<br/>Skills"] --> d["＋ › Create skill ›<br/>Upload a skill"] --> e["vybrat .zip<br/>z pro-claude"] --> f["✅ přepínač<br/>zapnutý"]
    f -. "další skill" .-> d
```

**1. Zapněte spouštění kódu.** Bez něj skills nefungují, a stačí to udělat jednou.

1. Otevřete [claude.ai](https://claude.ai) a přihlaste se.
2. Klikněte vlevo dole na své jméno › **Settings** › **Capabilities**.
3. Zapněte přepínač **Code execution and file creation**. V novější podobě nastavení se jmenuje **Create and edit files**.

**2. Nahrajte skills.**

1. V levém panelu klikněte na **Customize** a nahoře na **Skills**.
2. Klikněte na tlačítko **＋**, pak na **＋ Create skill** a vyberte **Upload a skill**.
3. Vyberte **jeden** soubor `.zip` ze složky `pro-claude` a potvrďte.
4. Skill se objeví v seznamu. Zkontrolujte, že má **zapnutý přepínač**.
5. Kroky 2 až 4 opakujte pro každý soubor ve složce `pro-claude`.

**3. Vyzkoušejte to.** Otevřete nový rozhovor a popište svůj výzkumný problém. Claude si vhodnou skill vybere sám. Seznam skills uvidíte, když do pole pro zprávu napíšete `/`.

---

## Cesta B: Claude na webu, placený účet

Celá sada se přidá najednou a bude se sama aktualizovat. Zabere to asi 2 minuty.

```mermaid
flowchart LR
    a["Customize ›<br/>Plugins"] --> b["Add ›<br/>Add marketplace"] --> c["vložit<br/>VLASTNIK/REPOZITAR"] --> d["vybrat plugin<br/>ze seznamu"] --> e["Add"] --> f["✅ hotovo<br/>i v Claude Code"]
```

1. Nejdřív zapněte spouštění kódu podle bodu 1 v [cestě A](#cesta-a-claude-na-webu-bezplatný-účet).
2. Na [claude.ai](https://claude.ai) klikněte v levém panelu na **Customize** a nahoře na **Plugins**.
3. Klikněte na **Add** › **Add marketplace**.
4. Do pole vložte **`VLASTNIK/REPOZITAR`** a potvrďte.
5. V seznamu pluginů se objeví plugin z tohoto repozitáře. Otevřete ho a klikněte na **Add**.
6. Zapněte **Sync automatically**, aby se sada sama aktualizovala.

**Vyzkoušejte to:** v novém rozhovoru napište `/`. V nabídce uvidíte skills i s názvem pluginu, ze kterého pocházejí.

> [!TIP]
> Plugin se uloží k vašemu účtu. Když se stejným účtem přihlásíte do Claude Code, sada tam bude taky ([cesta D](#cesta-d-claude-code), bod „Už mám sadu z webu“).

> [!NOTE]
> Na účtech **Team a Enterprise** může přidávání pluginů omezit správce organizace. Když nabídku **Add marketplace** nevidíte, obraťte se na něj.

---

## Cesta C: Gemini na webu

Skills se nahrávají po jedné. Zabere to asi 10 minut. Potřebujete účet Google a musí vám být alespoň 18 let.

```mermaid
flowchart LR
    a["gemini.google.com"] --> b["levý panel ›<br/>Customize"] --> c["nahoře<br/>Skills"] --> d["Create ›<br/>Upload"] --> e["vybrat .zip<br/>z pro-gemini"] --> f["zkontrolovat ›<br/>Create"]
    f -. "další skill" .-> d
```

1. Otevřete [gemini.google.com](https://gemini.google.com) a přihlaste se.
2. V levém panelu klikněte na **Customize**. Pokud tam není, klikněte nejdřív na **More**.
3. Nahoře klikněte na **Skills**.
4. Klikněte na **Create** › **Upload**.
5. Vyberte **jeden** soubor `.zip` ze složky `pro-gemini` a klikněte na **Open**.
6. Gemini ukáže náhled skill. Nic neměňte a klikněte na **Create**.
7. Kroky 4 až 6 opakujte pro každý soubor ve složce `pro-gemini`.

**Vyzkoušejte to:** v novém rozhovoru napište `/` (případně `@`) a vyberte skill ze seznamu. Gemini skills používá i sám, když se hodí k vašemu dotazu.

> [!TIP]
> Na Macu raději nahrávejte přímo soubory `.zip`, ne rozbalené složky. macOS do složek přidává skryté soubory `.DS_Store`, kvůli kterým nahrání selže.

---

## Cesta D: Claude Code

Pro uživatele, kteří už Claude Code mají nainstalovaný. Vyžaduje placený účet Claude (Pro a vyšší). Tady role běží odděleně a sada funguje naplno.

```mermaid
flowchart LR
    a["claude<br/>(v terminálu)"] --> b["/plugin marketplace add<br/>VLASTNIK/REPOZITAR"] --> c["/plugin<br/>› vybrat › nainstalovat"] --> d["/reload-plugins"] --> e["✅"]
```

**Instalace z GitHubu:**

```text
/plugin marketplace add VLASTNIK/REPOZITAR
/plugin
```

Příkaz `/plugin` otevře správce pluginů. V něm vyberte plugin z marketplace `VLASTNIK/REPOZITAR` a nainstalujte ho. Pak napište `/reload-plugins`, nebo Claude Code spusťte znovu.

**Už mám sadu z webu (cesta B):** stačí se do Claude Code přihlásit stejným účtem a napsat `/reload-plugins`.

**Aktualizace:** `/plugin marketplace update`

**Ruční instalace bez pluginu:** zkopírujte složky ze `skills/` v tomto repozitáři do `~/.claude/skills/` (pro všechny projekty) nebo do `.claude/skills/` ve složce projektu. V této variantě se nenainstalují definice oddělených rolí (složka `agents/`).

---

## Cesta E: Antigravity

Pro uživatele, kteří už Antigravity mají nainstalovaný. Antigravity jde vyzkoušet i s bezplatným účtem Google. Role tu běží odděleně a sada funguje naplno.

```mermaid
flowchart LR
    a["terminál"] --> b["agy plugin install<br/>https://github.com/VLASTNIK/REPOZITAR"] --> c["agy plugin list"] --> d["✅"]
```

**Antigravity 2.0 a Antigravity CLI:**

```bash
agy plugin install https://github.com/VLASTNIK/REPOZITAR
agy plugin list          # kontrola: plugin je v seznamu a je zapnutý (enabled)
```

**Antigravity IDE:** skills se načítají ze složek, takže stačí je tam zkopírovat:

| Kam zkopírovat složky ze `skills/` | Platí pro |
|---|---|
| `<složka projektu>/.agents/skills/` | jen tento projekt |
| `~/.gemini/config/skills/` | všechny projekty |

Nebo to za vás udělá jeden příkaz (vyžaduje [Node.js](https://nodejs.org)):

```bash
npx skills add VLASTNIK/REPOZITAR -a antigravity
```

**Kontrola:** aktivní skills uvidíte v postranním panelu agenta v nabídce **Customizations**.

---

## Když něco nefunguje

| Problém | Řešení |
|---|---|
| Claude: v nastavení nevidím **Skills** | Zapněte spouštění kódu (cesta A, bod 1). Na účtu Team nebo Enterprise to musí povolit správce. |
| Claude: nahrání skill selže | Nahrávejte soubor `.zip` ze složky `pro-claude` tak, jak je: nerozbalovat, nepřejmenovávat. |
| Gemini: nahrání selže | Použijte `.zip` ze složky `pro-gemini`, ne ze složky `pro-claude`. Na Macu nenahrávejte rozbalené složky. |
| Gemini: nevidím **Customize** | Klikněte v levém panelu na **More**. Skills jsou jen pro přihlášené uživatele starší 18 let. |
| AI skill nepoužívá | Napište ji výslovně: v rozhovoru napište `/` a skill vyberte. Zkontrolujte, že má skill zapnutý přepínač. |
| Claude Code: plugin se po instalaci neukázal | Napište `/reload-plugins`, nebo Claude Code spusťte znovu. |
| Antigravity: plugin je po instalaci vypnutý | Zapněte ho: `agy plugin enable <název pluginu>` (název vypíše `agy plugin list`). |

---

## Aktualizace a odinstalace

| Cesta | Aktualizace | Odinstalace |
|---|---|---|
| A: Claude zdarma | starou skill smazat, novou nahrát | Customize › Skills › skill › smazat |
| B: Claude placený | automaticky (**Sync automatically**), nebo **Check for updates** | Customize › Plugins › plugin › menu › **Remove** |
| C: Gemini | celou skill nahrát znovu | Customize › Skills › skill › **More** › smazat |
| D: Claude Code | `/plugin marketplace update` | `/plugin` › plugin › odinstalovat |
| E: Antigravity | znovu `agy plugin install …` | `agy plugin uninstall <název pluginu>` |

---

## Zpětná vazba

Budeme rádi za každou zkušenost, dobrou i špatnou: co fungovalo, kde AI selhala a co chybí.

- **Na GitHubu:** záložka **Issues** › **New issue**
- **E-mailem:** jakub.hejc@fnusa.cz

Do zpětné vazby nevkládejte data pacientů.

---

## Pro pokročilé: struktura repozitáře

Jeden repozitář slouží všem nástrojům. Liší se jen manifest, skills jsou společné.

```
REPOZITAR/
├── README.md
├── .claude-plugin/
│   ├── marketplace.json        ← Claude (web, desktop, Claude Code)
│   └── plugin.json
├── .antigravity-plugin/
│   └── plugin.json             ← Antigravity
├── skills/
│   └── <název-skill>/
│       └── SKILL.md            ← společné pro všechny nástroje
└── agents/                     ← oddělené role (Claude Code, Antigravity)
```

Soubory pro webová rozhraní (`skills-web.zip`) jsou v části **Releases**.

---

## Licence

LICENCE (doplní se)
