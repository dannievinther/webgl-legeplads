---
name: stresstest-loekke
description: Kører den fulde kvalitetsløkke på en side i projektet. Stresstester-agenten finder fejl, fixer-agenten retter dem, og stresstesteren tester igen, indtil den ikke finder flere fejl af høj eller middel alvor. Til sidst gennemgår reviewer-agenten alle ændringer og rapporterer til brugeren. Resterende fund bliver til GitHub-issues. Brug den, når brugeren beder om en stresstest, en grundig test, "test alt" eller "find og ret alle fejl" på en side.
---

# Stresstest-løkke

Agenterne ligger i `.claude/agents/`: `stresstester`, `fixer` og `reviewer`. Du styrer løkken selv. Agenterne kan ikke starte hinanden, så du giver rapporterne videre.

## Før start
1. Find siden. Spørg, hvis det er uklart.
2. Arbejd på en gren, ikke på `main`. Hører løkken til et issue, så brug `issue-<nr>-...`. Ellers `stresstest-<side>-<dato>`. Tjek først, at arbejdsmappen er ren.
3. Gem udgangspunktet til revieweren: `git rev-parse HEAD`. Revieweren kan så sammenligne med `git diff <sha>`.
4. Sæt et loft over antallet af runder: højst 4 fixer-runder, med mindre brugeren siger andet.

## Løkken
1. **Stresstester runde N.** Giv den:
   - siden og et testkopi-navn (`_test-stressN.html`)
   - listen over fejl, der er rettet i tidligere runder, til regressionstest
   - listen over kendte og accepterede begrænsninger, der ikke skal rapporteres igen
2. Læs rapportens første linje: `FUNDNE FEJL: <antal høj+middel>`.
   - **0:** gå til Afslutning.
   - **Over 0:** giv fejlene videre til **fixer** med reproduktionstrinene og testkopi-navnet `_test-fixN.html`. Bed den om at rette høj og middel og kun små, sikre lave.
3. Når fixeren er færdig, så commit runden på grenen, fx `Stresstest runde N: <kort liste>`. Start derefter stresstester runde N+1 med fixerens ændringer i regressionslisten.
4. Fortæl brugeren kort mellem hver runde: hvad blev fundet, og hvad blev rettet.
5. Rammer du loftet over runder, så stop og gå til Afslutning, og sig det tydeligt.

## Afslutning
1. **Reviewer:** giv den udgangspunktet (`git diff <sha>`), rundernes rapporter og de dele, der ikke blev stresstestet bagefter. Dens rapport går til brugeren næsten uændret.
2. Har revieweren en bekymring af middel eller høj alvor, så foreslå at rette den nu, og test bagefter med `hic-tester`.
3. Resterende fund og kendte begrænsninger, der ikke allerede har et issue, oprettes med skill'en `opret-issue`. Giv dem labels `fundet af stresstest` og evt. `kendt begrænsning`, `kræver Chrome` eller `test`.
4. Push grenen, og åbn en PR med `Lukker #<nr>`, hvis løkken hørte til et issue. Merge ikke selv.
5. Fortæl brugeren: antal runder, hvad der er rettet, reviewerens konklusion, links til PR og nye issues, og hvad der kun kan prøves i ægte Chrome.

## Erfaringer fra første kørsel (dovenskab.html, december 2026)
- **Ekstremtests kan få Chrome til at miste WebGL-konteksten.** Bagefter blokerer appens browser WebGL for domænet i flere minutter. Bed agenterne om at eskalere forsigtigt: 12, så 24, så 48 skud.
- **Hvis localhost er blokeret,** så kan en lille server på `127.0.0.1` med en anden port bruges, fordi det er et andet domæne. Den skal stoppes igen bagefter.
- **Agenterne skal rydde op:** `_test-*.html`-filer, og `localStorage`-nøglen `dovenskab-justering`, hvis de har ændret skydere. Tjek selv bagefter, at der ikke ligger `_test-*`-filer tilbage.
- **Brugeren kan stoppe løkken undervejs.** Så stop den kørende agent, ryd op, og tilbyd revieweren på det, der er nået.
