---
name: loes-issue
description: Løser et GitHub-issue i repoet dannievinther/webgl-legeplads fra start til pull request. Læser issuet, laver en gren, retter, tester med hic-tester-agenten, committer og åbner en PR, der lukker issuet. Merger aldrig selv. Brug den, når brugeren siger fx "løs #12", "tag issue 12", "ret fejlen i issue 12" eller "hvad er det næste issue?".
---

# Løs issue

Repo: `dannievinther/webgl-legeplads`. Mappe: `C:\Users\Bruger007\Desktop\nyt-projekt`. Skriv på dansk, både i chat, commits, PR og kommentarer.

## 1. Vælg og forstå
- Har brugeren ikke givet et nummer, så vis de åbne issues, sorteret efter alvor, og spørg:
  `gh issue list -R dannievinther/webgl-legeplads --state open --json number,title,labels`
- Læs issuet og kommentarerne: `gh issue view <nr> -R dannievinther/webgl-legeplads --comments`.
- Er issuet en `idé` uden klar retning, eller mangler der en beslutning, så spørg brugeren før du bygger (se CLAUDE.md: giv hellere skydere end at gætte).
- Skriv en kort kommentar på issuet om, at arbejdet er startet.

## 2. Gren
- Tjek, at arbejdsmappen er ren (`git status`), og at `main` er opdateret (`git pull`). Er der ændringer, der ikke er committet, så spørg brugeren, før du gør noget.
- Lav en gren: `git switch -c issue-<nr>-<kort-navn-uden-æøå>`.

## 3. Ret
- Følg CLAUDE.md: én selvstændig HTML-fil, ingen biblioteker, danske kommentarer, og reglerne under Ydelse. Følg DESIGN.md ved ændringer i udseendet, og opdatér den, hvis værdier ændres.
- Ret årsagen, ikke symptomet. Hold ændringen så lille, som issuet kræver.

## 4. Test
- Brug agenten `hic-tester` på den ændrede side. Bed den om at reproducere issuets trin, måle GPU-tid før og efter, hvis ydelse er berørt, og tjekke for GL- og konsolfejl.
- Ved større ændringer i tegne-løkke, skadeskort eller shadere, så foreslå brugeren skill'en `stresstest-loekke` bagefter.
- Fejler testen, så ret og test igen. Kommer du ikke videre, så stop og fortæl brugeren hvorfor.

## 5. Opdatér dokumentation
Hvis ændringen gør `forklaring.html`, `ideer.md`, `CLAUDE.md` eller `DESIGN.md` forkerte, så opdatér dem i samme gren.

## 6. Commit, push og PR
- Commit-beskeder på dansk, der beskriver, hvad man kan mærke på siden. Afslut med den attribution-linje, systemet angiver.
- `git push -u origin <gren>`
- Åbn en PR med skabelonen (`.github/pull_request_template.md`). Skriv `Lukker #<nr>` i teksten, så issuet lukkes ved merge. Udfyld "Testet" med hic-testerens resultater og "Du bør selv prøve i Chrome".
  `gh pr create -R dannievinther/webgl-legeplads --base main --title "<titel>" --body-file <fil>`
- **Merge aldrig selv.** Brugeren merger, når de har set PR'en (eller beder dig om det).

## 7. Afslut
- Skift tilbage til `main` (`git switch main`), så næste opgave starter rent.
- Fortæl brugeren: hvad der er rettet, linket til PR'en, hvad der er testet og hvad der ikke er (især ægte Chrome med HTML-in-canvas).
- Er der fund, der ikke hørte til issuet, så opret dem med skill'en `opret-issue` i stedet for at rette dem med det samme.
