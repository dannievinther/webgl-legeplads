# Projektideer

Rammer (fra interviewet): lære WebGL, rå WebGL uden bibliotek, én HTML-fil i browseren, ca. 1-2 timer pr. projekt, hyggeligt/afslappende og nyttigt. Vi bygger ét ad gangen, i rækkefølge.

## 1. Farvebølger (shader-baggrund)

En fuldskærms fragment shader med langsomt bevægende, afslappende farveforløb, der reagerer let på musen.

- **Du lærer:** canvas og WebGL-kontekst, vertex- og fragment shaders, uniforms (tid og musposition)
- **Resultat:** en smuk baggrund man kan lade stå åben
- **Størrelse:** lille, ca. 1 time

## 2. Roligt partikelhav

Tusindvis af prikker, der flyder som bølger. Musen skubber blidt til dem.

- **Du lærer:** buffere og attributter, tegning af punkter, animation i en render-løkke
- **Resultat:** noget hypnotisk at kigge på, som kan bruges som pauseskærm
- **Størrelse:** lille til mellem, ca. 1,5 time

## 3. Fokus-ur i 3D (nyttigt)

En roterende 3D-form, der fungerer som pomodoro-timer. Formen ændrer farve og udseende, mens tiden går.

- **Du lærer:** matricer og simpel 3D-transformation, dybde, farver pr. vertex, og at koble WebGL til almindelig JavaScript-logik
- **Resultat:** et pænt værktøj til at holde fokus
- **Størrelse:** mellem, ca. 2 timer

## 4. (Til senere) Farvebølger som levende UI-baggrund med HTML-in-canvas

Idé fra dig: lær at kombinere WebGL med HTML-in-canvas, så rigtige HTML-elementer (knapper, kort, tekst) kan tegnes ind i et canvas og få shader-effekter. Målet er realistiske, praktiske og interessante brugerflader.

- **Bygger videre på:** Farvebølger (idé 1) og dens menu, som kunne være det første HTML-indhold, der bliver tegnet ind i canvas
- **Du lærer:** hvad HTML-in-canvas er og hvad det kan bruges til, at bruge HTML som tekstur i WebGL (fx frostet glas, bølgeforvrængning, glød), og at holde knapper tilgængelige og klikbare
- **Mulige mini-projekter:** et frostet glas-kort over bølgerne, en menu der bølger, når man peger på den, en praktisk dashboard-UI med shader-effekter
- **Husk at tjekke først:** HTML-in-canvas er ret nyt og eksperimentelt, så vi undersøger browserstøtte og den aktuelle syntaks, før vi planlægger i detaljer
- **Størrelse:** mellem til stor, flere sessioner
- **Status:** første version bygget som `farvebolger-ui.html` (timer, opgaveliste og glas-lab som HTML-kort med shader-glas). Kræver HTML-in-canvas i browseren, ellers vises en almindelig HTML-reserve. Bekræftet i Chrome med HTML-in-canvas aktivt. Lærdom: teksturens størrelse skal passe til snapshottets pixelstørrelse (CSS-størrelse × skærmskalering), ellers bliver teksturen tom.

## Rækkefølge

Start med nr. 1 (færrest begreber), derefter nr. 2, og til sidst nr. 3, som samler det lærte.

## 5. Dovenskab™: skyd huller i en hjemmeside (bygget)

Fjollet bonusprojekt, bygget som `dovenskab.html`. Et tilfældigt, moderne marketing-site, hvor musen er en "skyder". Hver klik skyder et hul i siden. Bag hullet ser man en glitchet, omvendt udgave af selve siden. To stile (glasskud og smeltende), lyd, og hullerne heler langsomt. Mange skud på én gang knuser hele siden. Et Justér-panel styrer størrelse, skade, røg osv. Virker også på mobil (tryk = skud, træk = scroll).

Variant `dovenskab-levende.html`: samme side i darkmode og uden skud, med et mere levende UI. Knapper giver efter som gelé, en forkert e-mail får feltet til at ryste med rød kant, en rigtig giver et lysglimt, og fladerne får et svagt farveskær fra indholdet omkring dem.

Forklaring: `forklaring.html` gennemgår, hvordan begge sider er lavet, med demoer man kan skubbe til, en quiz og en ordliste.

Lærdom om ydelse: den dyreste fejl var ikke shaderen, men at hvert klik startede en ekstra tegne-løkke. Hav altid kun én ventende `requestPaint`. Lad shaderen springe pixels langt fra hullerne over (`continue`), og tegn slet ikke, når intet bevæger sig.

Skadeskortet (dovenskab.html): færdige huller "bages" én gang ind i fire skjulte teksturer i sidens koordinater (WebGL2 skriver til dem på én gang). Composit-shaderen læser bare kortet, så prisen ikke stiger med antallet af huller (målt: 40 huller 21 ms → 3,5 ms, 300 huller 3,6 ms). Helende huller bages om i små områder med et budget pr. frame. Siden husker nu op til 600 huller. WebGPU blev overvejet, men ville ikke give flere fps her: flaskehalsen er regnearbejdet pr. pixel, ikke API'et.

- **Du lærer:** at tegne HTML ind i et skjult billede (framebuffer) og lægge en shader ovenpå, at holde styr på rulning i en canvas-side, og at sende en liste af huller som uniform-array til en shader
- **Kræver:** HTML-in-canvas. Uden vises den almindelige side uden huller.

## 6. Himmel-over-København: live radar (bygget)

Bygget som `radar.html`. En fragment-shader tegner en radar med sweep-stråle og efterglød. Flyene er et ægte øjebliksbillede (10. dec. 2026 kl. 09:07 UTC) fra Jonas Juhl-connectorens `aircraft_overhead`, indlagt i filen. Siden kan ikke selv kalde connectoren, så flyene flyver videre ud fra fart og retning (tidsfart-skyder). Klik på et fly for et kort med fjollet personlighed. Der er skydere, lag der kan slås fra, fiktive fly, lyd (bip, højere tone = højere fly), ISS ved kanten og seks udfordringer.

Lærdom: connectorer er værktøjer til Claude, ikke til siderne. Vil man have friske data i en side, må Claude hente dem og lægge dem ind som snapshot. Fly sendes til shaderen som uniform-array (maks. 64), og efterglødet er `exp(-vinkelforskel × glød)`.

- **Du lærer:** polære koordinater i en shader, uniform-arrays med data, afstand til linjestykke (hale), og at lægge HTML-labels oven på et canvas

## 7. Vejr-bølger: DMI styrer farvebølgerne (bygget)

Bygget som `vejrbolger.html`. Fem striber (Aalborg, Aarhus, København, Odense, Esbjerg), hver en bølge-shader styret af byens temperatur. Målingerne er et ægte snapshot fra connectorens `dmi_observation` (10. dec. 2026 kl. 09:50 UTC), indlagt i filen. Kulde giver langsomme, blå bølger med frostglimt, varme giver hurtige, kaotiske, orange bølger med hedeflimmer. Skydere for hver bys temperatur, "alle byer +/- grader", fart, kaos, tæthed og blødhed (hvor bredt byerne blandes). En krone går til den mest dramatiske by. Seks udfordringer.

Lærdom: (1) GLSL tillader ikke danske bogstaver i variabelnavne (æ, ø, å giver syntaksfejl), kun ASCII. Kommentarer og tekst er fine. (2) Giv hver stribe sin egen fase, der lægges til i JavaScript, i stedet for `tid × fart`, ellers hopper bølgerne, når man trækker i fart-skyderen. (3) I JavaScript skal funktioner, der kaldes under opsætning, være funktionsdeklarationer (`function`), ikke `const`-pile, ellers rammer man "before initialization".

- **Du lærer:** at lade data udefra styre en shader via uniform-arrays, interpolation mellem naboer, og at holde fase adskilt fra tid
