---
name: opret-issue
description: Opretter et eller flere GitHub-issues i repoet dannievinther/webgl-legeplads ud fra en fejl, en idé eller fund fra en test- eller review-rapport, med de rigtige labels og en beskrivelse, som Claude senere kan løse ud fra. Brug den, når brugeren beder om at gemme, notere eller oprette en fejl, idé eller opgave, eller når en agent-rapport har fund, der ikke rettes med det samme.
---

# Opret issue

Repo: `dannievinther/webgl-legeplads` (privat). Skriv alt på dansk. Brugeren læser ikke kode, så titlen og første afsnit skal kunne forstås uden.

## Før du opretter
1. Tjek, at `gh auth status` viser kontoen `dannievinther`. Er det en anden konto, så stop og spørg.
2. Søg efter dubletter: `gh issue list -R dannievinther/webgl-legeplads --state all --search "<nøgleord>"`. Findes der et, så kommentér på det i stedet (`gh issue comment`).
3. Opret kun issues, brugeren har bedt om, eller fund fra en rapport i denne samtale. Opfind ikke fund.

## Labels (brug kun disse)
- **Type, præcis én:** `fejl`, `idé`, `ydelse`, `tilgængelighed`, `dokumentation`, `test`.
- **Alvor, kun for fejl:** `alvor: høj` (fryser, blank side, tabt kontekst), `alvor: middel` (synlig fejl), `alvor: lav`.
- **Side, én eller flere:** `side: dovenskab`, `side: dovenskab-levende`, `side: forklaring`, `side: farvebølger`, `side: radar`, `side: vejrbølger`.
- **Ekstra, efter behov:**
  - `fundet af stresstest`
  - `kræver Chrome`: kan kun bekræftes med ægte HTML-in-canvas, lyd eller touch
  - `kendt begrænsning`: bevidst ikke rettet, men noteret
  - `venter på dig`: brugeren skal beslutte eller teste noget

## Titel og tekst
- **Titel:** hvad man oplever, ikke hvad koden gør. Fx "Sort stribe i kanten, når vinduet bliver bredere", ikke "ensureMap rydder ikke kortet".
- **Tekst:** skriv den til en fil og brug `--body-file`, så danske tegn og linjeskift bliver bevaret. Afsnit:

```markdown
## Hvad sker der
<i almindeligt dansk>

## Sådan får man det til at ske
<trin eller JavaScript til en testkopi med simuleret HTML-in-canvas>

## Hvad burde ske

## Hvor i koden
<fil:linje og den sandsynlige årsag. Kort, til den der skal rette det>

## Forslag til løsning

## Kilde
<fx "Stresstest runde 2", "Review 10/12", "Brugeren i Chrome">
```

Kommando:

```powershell
gh issue create -R dannievinther/webgl-legeplads --title "<titel>" --body-file <fil> --label "fejl" --label "alvor: middel" --label "side: dovenskab"
```

Slet den midlertidige tekstfil bagefter (læg den i scratchpad, ikke i projektmappen).

**Faldgrube med æøå (Windows PowerShell 5.1):** et `.ps1`-script uden BOM læses som ANSI, så æøå i titler og labels bliver til "Ã¦" osv. Labels som `idé` og `kræver Chrome` bliver så "ikke fundet". Gem scripts med UTF-8 **med** BOM, skriv tekstfiler med `[IO.File]::WriteAllText(..., (New-Object Text.UTF8Encoding $false))`, og sæt `[Console]::OutputEncoding = [Text.Encoding]::UTF8`, før du læser output fra `gh`. Tjek titlerne bagefter med `gh issue list`.

## Når du er færdig
Giv brugeren en kort liste med nummer, titel og link for hvert oprettet issue.
