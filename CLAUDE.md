# CLAUDE.md

Et læreprojekt, hvor brugeren lærer WebGL ved at bygge små, sjove browserprojekter sammen med Claude, ét ad gangen.

## Samarbejde

- Skriv på dansk, både i chatten og i kommentarer og tekst på siderne.
- Brugeren udforsker gennem knapper og skydere i selve siden og læser ikke koden. Læring og justering skal ske i UI'et, fx med forklaringer, udfordringer og et justeringspanel.
- Fjollede og sjove resultater foretrækkes.
- Hvis brugeren beder om justeringer uden at sige hvad, så spørg ind eller giv dem skydere, i stedet for at gætte.
- Idéer og status ligger i `ideer.md`. Opdatér den, når et projekt bliver bygget eller lærer os noget vigtigt.

## Design

Følg designet i @DESIGN.md, når du ændrer udseendet af `dovenskab.html` eller laver nye sider i samme stil. Filen følger Googles DESIGN.md-format (version alpha): værdierne i YAML-frontmatter er de gældende, og teksten forklarer dem. Ændres en farve, størrelse eller lignende i siden, skal DESIGN.md opdateres med.

## Filer

- `farvebolger.html`: Farvebølger-laboratoriet (idé 1). Fragment-shader med skydere, udfordringer, quizzer og ordliste.
- `farvebolger-ui.html`: HTML-in-canvas med glas-UI (idé 4).
- `dovenskab.html`: et fjollet marketing-site, hvor man skyder huller i siden (idé 5). Har stilene Glasskud og Smeltende, lyd, heling, knusning af hele siden og et Justér-panel.
- `dovenskab-levende.html`: samme marketing-site i darkmode og uden skud. Har feedback på knapper og felter (gelé-tryk, fejl-rystelse, succes-glimt) og baggrundslys fra indholdet (sløret kopi af siden i 1/8 størrelse). DESIGN.md beskriver ikke dens mørke farver.
- `forklaring.html`: interaktiv forklaring af de to dovenskab-sider med demoer (bølge, gelé, huller, baggrundslys, klik, tegne-løkker), quiz og ordliste. Demoerne tegner siden med 2D-canvas i stedet for HTML-in-canvas, så de virker overalt. Opdatér den, når dovenskab-siderne ændres markant.
- `radar.html`: live-radar over København (idé 6). Fragment-shader, ægte fly-snapshot fra Jonas Juhl-connectoren, klik-kort med personlighed, skydere, lag og udfordringer. Tæt på 64 fly er maks (uniform-array).
- `vejrbolger.html`: DMI-temperaturer (snapshot fra Jonas Juhl-connectoren) styrer farve, fart og kaos i fem bølge-striber (idé 7). Skydere pr. by, udfordringer. Brug ASCII i GLSL-variabelnavne.
- `index.html`: ikke lavet i denne sammenhæng. Læs den, før du ændrer den.

Hver side er én selvstændig HTML-fil med rå WebGL/WebGL2, inline CSS og JS. Der er ingen build, ingen afhængigheder og ingen biblioteker.

## GitHub og arbejdsgang

- Repo: `dannievinther/webgl-legeplads` (privat). Tjek med `gh auth status`, at kontoen er `dannievinther`, før du pusher eller opretter issues. Commits bruger kun i dette projekt navnet `dannievinther` og GitHubs private noreply-adresse, ikke brugerens rigtige e-mail.
- Fejl og idéer samles som issues med de danske labels (type, `alvor: …`, `side: …`). Brug skill'en `opret-issue`.
- Et issue løses på en gren `issue-<nr>-<navn>` og afsluttes med en PR, der lukker issuet. Brug skill'en `loes-issue`. Merge aldrig selv: brugeren merger.
- Grundig test af en side: skill'en `stresstest-loekke` (stresstester → fixer → … → reviewer). Resterende fund bliver til issues.
- `main` skal altid virke. Små rettelser i dokumentation må committes direkte på `main`, hvis brugeren beder om det.

## Kørsel

Python og Node er ikke installeret. Siderne serveres fra en lille PowerShell-server (`HttpListener`) på `http://localhost:8080`. HTML-in-canvas virker ikke pålideligt fra `file://`.

## HTML-in-canvas (eksperimentelt, kun Chrome)

- Slås til med `chrome://flags/#canvas-draw-element`.
- Markup: `<canvas content="drawable" layoutsubtree>` med børn, der har attributten `drawable`.
- Upload: `gl.texElementSubImage2D(TEXTURE_2D, 0, 0, 0, el, {width, height})` (WebGL2). Tjek altid for API'et, og fald tilbage til en almindelig HTML-visning.
- **Teksturen skal have samme pixelstørrelse som snapshottet (CSS × devicePixelRatio).** Ellers får man `GL_INVALID_VALUE ... Offset overflows texture dimensions` og tomme bokse. Tjek `gl.getError()` efter upload.
- `canvas.updateElementGeometry(el, {canvasTransform})` holder klik og hover på plads, når elementer flyttes (fx ved scroll).
- `canvas.onpaint` + `canvas.requestPaint()` er tegne-løkken. Hav kun én ventende `requestPaint` ad gangen, ellers starter hvert kald en ekstra løkke. Det var den største ydelsesfejl i `dovenskab.html`.

## Ydelse

- Lad være med at tegne, når intet bevæger sig, og start tegningen igen ved input (`kick()` i `dovenskab.html`). Bevæger kun små detaljer sig (fx lysglimt), så tegn langsomt (`slowKick()`, 12 fps).
- Tegn kun de dyre trin, der faktisk har ændret sig (`sceneDirty` for siden, hurtig vej uden hul-shader, når der ingen huller er).
- Effekter, der står stille, skal "bages" ind i en tekstur én gang i stedet for at regnes hver frame (skadeskortet i `dovenskab.html`: `updateMap`, `bakeRegion`).
- I shadere med mange effekter: spring pixels langt fra effekten over tidligt (`continue`), og hav en lettere kvalitet, der slås til automatisk, når frames bliver for langsomme.
- Brug kun skærmkoordinater til tilfældigheder, hvis mønstret må flytte sig. Brug ellers et fast frø pr. objekt, så mønstret ikke skifter ved scroll.

## Test

- Appens indbyggede browser har ikke HTML-in-canvas. Test logik og shadere ved at indsætte en simuleret udgave af API'et (som falsk tegner farvede blokke) i en midlertidig kopi af siden i projektmappen, fx `_test-*.html`. Slet kopien bagefter.
- Testværktøjet ligger i `_testvaerktoej/`: `mock-hic.html` (den simulerede API), `lav-testkopi.ps1` (laver `_test-*.html`) og `serve.ps1` (serveren på port 8080).
- Subagenten `hic-tester` (`.claude/agents/hic-tester.md`) gør hele testen: testkopi, fejltjek, GPU-måling, skærmbillede og oprydning. Brug den efter ændringer i shadere, tegne-løkke eller ydelse.
- Den indbyggede browser kører højst 30 fps. Mål GPU-tid ved at tegne den samme pass mange gange og kalde `gl.readPixels`, ikke ud fra frametiden.
- Ægte HTML-in-canvas med rigtig tekst, lyd og ægte touch kan kun brugeren bekræfte i Chrome. Sig tydeligt, hvad der ikke er testet.
