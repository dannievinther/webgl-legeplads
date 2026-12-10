---
version: alpha
name: Dovenskab
description: >-
  Designsproget i dovenskab.html. Et lyst, poleret marketing-site i violet og pink,
  mørke frostede glas-kontroller ovenpå, og realistisk knust glas tegnet af en shader.
colors:
  primary: "#6D4AFF"
  secondary: "#FF4A9A"
  tertiary: "#12C9A0"
  ink: "#14122B"
  ink-hover: "#2A2650"
  muted: "#5D5A7A"
  background: "#F6F5FF"
  surface: "#FFFFFF"
  surface-tint: "#FAF9FF"
  border: "#EBE8FB"
  border-strong: "#DCD9F2"
  eyebrow-bg: "#ECE8FF"
  ghost-hover: "#F0EEFF"
  success-bg: "#D9FBF0"
  success-text: "#087A5E"
  on-dark-muted: "#B9B6D8"
  on-dark-soft: "#C9C6E6"
  on-dark-faint: "#D3CDF7"
  highlight-pink: "#FFB3D6"
  gradient-num-from: "#A995FF"
  gradient-num-to: "#FF8AC2"
  gradient-plan-mid: "#9B5BFF"
  bar-light: "#B9A8FF"
  banner-from: "#1B1740"
  banner-mid: "#3B2A9C"
  banner-to: "#7A3CFF"
  icon:
    violet: "#ECE8FF"
    pink: "#FFE3F0"
    mint: "#D9FBF0"
    amber: "#FFF1D6"
    blue: "#E1EDFF"
    lilac: "#F1E3FF"
  hud:
    panel: "#0F0E23D1"
    panel-solid: "#0F0E23EB"
    hint: "#0F0E23B3"
    pill: "#0A0C1EBF"
    border: "#FFFFFF2E"
    button: "#FFFFFF1A"
    button-hover: "#FFFFFF38"
    button-border: "#FFFFFF38"
    text: "#FFFFFF"
    value: "#9FE3FF"
    count: "#C9C6E6"
    status-on: "#4ADE80"
    status-warn: "#F0B429"
  effect:
    crack: "#F7FAFF"
    frost: "#EDF2FF"
    glass-edge: "#8CDBCC"
    hole-wall: "#4D857A"
    hole-deep: "#030406"
    dead-lcd: "#05050B"
    smoke: "#9EA1AB"
    muzzle-flash: "#FFF2BF"
typography:
  display:
    fontFamily: system-ui
    fontSize: 68px
    fontWeight: 800
    lineHeight: 1.04
    letterSpacing: -2px
  headline:
    fontFamily: system-ui
    fontSize: 46px
    fontWeight: 800
    lineHeight: 1.1
    letterSpacing: -1.4px
  banner:
    fontFamily: system-ui
    fontSize: 50px
    fontWeight: 800
    lineHeight: 1.1
    letterSpacing: -1.5px
  stat:
    fontFamily: system-ui
    fontSize: 46px
    fontWeight: 800
    lineHeight: 1.1
    letterSpacing: -1.5px
  title:
    fontFamily: system-ui
    fontSize: 20px
    fontWeight: 700
    lineHeight: 1.5
    letterSpacing: -0.4px
  logo:
    fontFamily: system-ui
    fontSize: 20px
    fontWeight: 800
    lineHeight: 1.5
    letterSpacing: -0.5px
  lead:
    fontFamily: system-ui
    fontSize: 19px
    fontWeight: 400
    lineHeight: 1.5
  intro:
    fontFamily: system-ui
    fontSize: 18px
    fontWeight: 400
    lineHeight: 1.5
  body:
    fontFamily: system-ui
    fontSize: 15.5px
    fontWeight: 400
    lineHeight: 1.5
  nav:
    fontFamily: system-ui
    fontSize: 15px
    fontWeight: 500
    lineHeight: 1.5
  button:
    fontFamily: system-ui
    fontSize: 16px
    fontWeight: 600
    lineHeight: 1.5
  small:
    fontFamily: system-ui
    fontSize: 14px
    fontWeight: 400
    lineHeight: 1.5
  eyebrow:
    fontFamily: system-ui
    fontSize: 13px
    fontWeight: 600
    lineHeight: 1.5
    letterSpacing: 0.4px
  control:
    fontFamily: system-ui
    fontSize: 13px
    fontWeight: 400
    lineHeight: 1.5
    fontFeature: '"tnum" 1'
rounded:
  pill: 99px
  banner: 32px
  plan: 24px
  card: 22px
  quote: 20px
  panel: 16px
  button: 14px
  icon: 14px
  button-sm: 11px
  control: 10px
spacing:
  container: 1100px
  gutter: 24px
  hero-top: 130px
  hero-bottom: 90px
  section: 90px
  section-dark: 80px
  heading-gap: 48px
  grid-gap: 18px
  card-padding: 26px
  plan-padding: 30px
  panel-padding: 14px
  hud-padding: 8px
  hud-gap: 8px
motion:
  hole-open:
    duration: 220ms
    timingFunction: cubic-bezier(0.34, 1.56, 0.64, 1)
  hole-heal:
    duration: 9000ms
    timingFunction: ease-in-out
  hint-fade:
    duration: 600ms
    timingFunction: ease
  hint-auto-hide:
    duration: 600ms
    delay: 9000ms
    timingFunction: ease
  smoke:
    duration: 3200ms
    timingFunction: ease-out
  debris:
    duration: 450ms
    timingFunction: ease-out
  shockwave:
    duration: 600ms
    timingFunction: ease-out
components:
  button-primary:
    backgroundColor: "{colors.ink}"
    textColor: "{colors.surface}"
    typography: "{typography.button}"
    rounded: "{rounded.button}"
    padding: 14px 22px
  button-primary-hover:
    backgroundColor: "{colors.ink-hover}"
    textColor: "{colors.surface}"
  button-ghost:
    backgroundColor: "{colors.surface}"
    textColor: "{colors.ink}"
    typography: "{typography.button}"
    rounded: "{rounded.button}"
    padding: 14px 22px
  button-ghost-hover:
    backgroundColor: "{colors.ghost-hover}"
    textColor: "{colors.ink}"
  button-nav:
    backgroundColor: "{colors.ink}"
    textColor: "{colors.surface}"
    rounded: "{rounded.button-sm}"
    padding: 9px 16px
  eyebrow:
    backgroundColor: "{colors.eyebrow-bg}"
    textColor: "{colors.primary}"
    typography: "{typography.eyebrow}"
    rounded: "{rounded.pill}"
    padding: 6px 12px
  badge-success:
    backgroundColor: "{colors.success-bg}"
    textColor: "{colors.success-text}"
    typography: "{typography.small}"
    rounded: "{rounded.pill}"
    padding: 8px 13px
  nav:
    backgroundColor: "{colors.surface}"
    textColor: "{colors.muted}"
    typography: "{typography.nav}"
    height: 64px
  card:
    backgroundColor: "{colors.surface}"
    textColor: "{colors.ink}"
    typography: "{typography.body}"
    rounded: "{rounded.card}"
    padding: "{spacing.card-padding}"
  card-icon:
    rounded: "{rounded.icon}"
    size: 48px
  quote:
    backgroundColor: "{colors.surface}"
    textColor: "{colors.ink}"
    rounded: "{rounded.quote}"
    padding: "{spacing.card-padding}"
  plan:
    backgroundColor: "{colors.surface}"
    textColor: "{colors.ink}"
    rounded: "{rounded.plan}"
    padding: "{spacing.plan-padding}"
  plan-popular:
    backgroundColor: "{colors.primary}"
    textColor: "{colors.surface}"
    rounded: "{rounded.plan}"
    padding: "{spacing.plan-padding}"
  banner:
    backgroundColor: "{colors.banner-from}"
    textColor: "{colors.surface}"
    typography: "{typography.banner}"
    rounded: "{rounded.banner}"
    padding: 64px 24px
  hud:
    backgroundColor: "{colors.hud.panel}"
    textColor: "{colors.hud.text}"
    typography: "{typography.control}"
    rounded: "{rounded.panel}"
    padding: "{spacing.hud-padding}"
  hud-button:
    backgroundColor: "{colors.hud.button}"
    textColor: "{colors.hud.text}"
    rounded: "{rounded.control}"
    padding: 8px 12px
  hud-button-active:
    backgroundColor: "{colors.surface}"
    textColor: "{colors.ink}"
    rounded: "{rounded.control}"
    padding: 8px 12px
  tune-panel:
    backgroundColor: "{colors.hud.panel-solid}"
    textColor: "{colors.hud.text}"
    typography: "{typography.control}"
    rounded: "{rounded.panel}"
    padding: "{spacing.panel-padding}"
    width: 340px
  hint:
    backgroundColor: "{colors.hud.hint}"
    textColor: "{colors.hud.text}"
    typography: "{typography.control}"
    rounded: "{rounded.pill}"
    padding: 7px 14px
  status-pill:
    backgroundColor: "{colors.hud.pill}"
    textColor: "{colors.hud.text}"
    typography: "{typography.control}"
    rounded: "{rounded.pill}"
    padding: 7px 13px
---

# Dovenskab™

Designet i `dovenskab.html`. Filen følger [Googles DESIGN.md-format](https://github.com/google-labs-code/design.md) (version alpha). Værdierne i YAML øverst er de gældende, og teksten nedenfor forklarer dem. Ændres en værdi i `dovenskab.html`, skal den også ændres her.

## Overview

Siden har tre lag med hver sin stil:

1. **Marketing-sitet:** lyst, venligt og moderne SaaS-look i violet og pink. Det er det, der bliver skudt i stykker.
2. **Kontrollerne:** mørkt, gennemsigtigt "frostet glas", der svæver oven på siden.
3. **Effekterne:** realistisk knust glas, røg og en død LCD-skærm, tegnet af en shader.

Kontrasten mellem den pæne, polerede side og den brutale skade er hele joken. Siden skal se seriøs ud, og teksten skal være fjollet.

## Colors

- **Hovedfarven er violet** (`primary`). Pink (`secondary`) bruges næsten altid i en gradient sammen med violet, aldrig alene som flade. Mint (`tertiary`) bruges kun til flueben.
- **Baggrunden er en meget lys lilla** (`background`), og kort er hvide med en svag lilla kant (`border`).
- **Ikonfelter** har hver sin pastelfarve (`icon.*`), én pr. kort.
- **Mørk sektion:** `ink` som baggrund med dæmpet lilla tekst (`on-dark-*`).

Gradienter, som ikke kan udtrykkes som tokens:

| Navn | Definition | Brug |
|---|---|---|
| Brand-tekst | `linear-gradient(95deg, primary, secondary)` | Det vigtige ord i overskriften (`.grad`) |
| Lys tal-tekst | `linear-gradient(95deg, gradient-num-from, gradient-num-to)` | Store tal på mørk baggrund |
| Populær plan | `linear-gradient(160deg, primary, gradient-plan-mid 60%, secondary)` | Fremhævet priskort |
| Banner | `linear-gradient(120deg, banner-from, banner-mid 60%, banner-to)` | Afsluttende call-to-action |
| Søjle | `linear-gradient(180deg, primary, bar-light)` | Diagramsøjler |
| Avatar | `linear-gradient(135deg, primary, secondary)` | Runde avatarer |
| Hero-skær | To bløde `radial-gradient` i pink (85 %, 20 %) og violet (10 %, 70 %) med 22 % styrke | Hero-baggrund |

**Kontrol-laget** (`hud.*`) er mørk, gennemsigtig blå-sort med 1 px hvid kant ved 18 % styrke. Knapper er 10 % hvide i hvile, 22 % ved hover og helt hvide med mørk tekst, når de er aktive. Værdier i Justér-panelet er lyseblå (`hud.value`).

**Effekterne** (`effect.*`) er afrundede gengivelser af shaderens farver: hvid revnekerne, frostet zone, grønlig glaskant, grønlig indervæg, næsten sort hul, død LCD med regnbuestriber, grå røg og gult mundingsglimt.

## Typography

- **Skrift:** `system-ui, "Segoe UI", sans-serif` overalt. Der er ingen webfonte, så siden loader hurtigt og ser hjemmevant ud på alle systemer.
- **Overskrifter** er tunge og tætte: vægt 800 med negativ bogstavafstand.
- **Flydende størrelser:** de store overskrifter skalerer med skærmen. Tokens angiver den største størrelse, og CSS bruger:
  - `display`: `clamp(38px, 6vw, 68px)`
  - `headline`: `clamp(30px, 4.4vw, 46px)`
  - `banner`: `clamp(30px, 4.6vw, 50px)`
- **Tal i kontrollerne** bruger tabeltal (`tnum`), så de ikke hopper, når de ændrer sig.
- Kontrollerne er 13px på store skærme og 12.5px på mobil.

## Layout

- Indholdsbredden er højst `container` (1100px) med `gutter` (24px) i siderne.
- Sektioner har 80–90px luft foroven og forneden. Hero har 130/90px.
- Gitre bruger `repeat(auto-fit, minmax(…, 1fr))` med `grid-gap` (18px). Minimumsbredden er 280px for kort og citater, 270px for priser og 190px for tal.
- Sektionsoverskrifter er centreret med højst 640px bredde og `heading-gap` (48px) luft under.
- Hero er to kolonner (1.1fr og 0.9fr med 48px mellemrum) og bliver til én kolonne under 820px.

## Elevation & Depth

Skygger er bløde og violet-tonede, aldrig grå.

| Skygge | Brug |
|---|---|
| `0 10px 30px rgba(60,40,140,.07)` | Kort i hvile |
| `0 18px 40px rgba(60,40,140,.14)` | Kort ved hover (løfter sig 4px) |
| `0 30px 60px rgba(60,40,140,.22)` | Mock-vindue |
| `0 30px 60px rgba(109,74,255,.35)` | Populær plan |
| `0 8px 20px rgba(20,18,43,.22)` | Mørke knapper |

Kontrol-laget bruger ingen skygge, men `backdrop-filter: blur(12px)`, så siden skinner sløret igennem. Lagene ligger i denne rækkefølge fra bunden: siden (canvas), hint (9), kontrolpanel (10), status-pille (11) og Justér-panel (12).

## Shapes

Jo større element, jo rundere hjørner. Små mærker og statusfelter er helt runde piller (`pill`). Banneret har den største radius (32px), kort og planer har 20–24px, knapper og paneler 14–16px, og de små kontrolknapper 10–11px. Avatarer og prikker er cirkler.

## Motion

- **Scroll** glider mod målet (`scroll += (mål − scroll) · dt · 10`). På touch fortsætter scrollen og bremser ned (fart × 0,04 pr. sekund).
- **Hul der dukker op** vokser på 220 ms med en lille overshoot (`hole-open`, svarer til `easeOutBack`).
- **Heling:** hullet står i den indstillede tid (standard 2 s) og lukker sig derefter blødt over 9 s (`hole-heal`).
- **Skudøjeblikket:** trykbølge (0,6 s), flyvende glassplinter (0,45 s) og krudtrøg, der stiger og driver i 3,2 s.
- **Rystelse:** skærmen ryster ved hvert skud og falder hurtigt (× 0,03 pr. sekund).
- **Knusning:** jo flere huller på samme tid, jo mere revner hele skærmen. Til sidst tipper skårene, glider ned og forsvinder et ad gangen.
- **Hint** fader ud på 0,6 s efter første skud eller efter 9 s.
- **Kort** løfter sig 4px ved hover.
- Når intet bevæger sig, tegnes der ingen frames.

## Voice & Content Strategy

- Dansk overalt.
- Seriøst SaaS-sprog, der handler om at lave ingenting, fx "Den første app, der ingenting gør" og "Alle rettigheder udskudt".
- Knapperne på siden svarer igen med undskyldninger, når man klikker: "Det er for tidligt", "Prøv i morgen".
- Kontrollerne er derimod nøgterne og korte. Til/fra-knapper skriver deres tilstand i teksten ("Heling: til", "Lyd: fra").
- Hintet tilpasser sig input: "Klik for at skyde · Scroll for at bladre" med mus, "Tryk for at skyde · Træk for at bladre" på touch.

## Components

**Marketing-sitet**

- **Knap** (`button-primary`): mørk med hvid tekst og skygge. `button-ghost` er hvid med tynd indvendig kant (`border-strong`). På farvede flader (populær plan, banner) bliver knappen hvid med mørk tekst.
- **Eyebrow:** lille violet pille over hver sektionsoverskrift.
- **Menu** (`nav`): 64px høj, 88 % hvid med tynd bundlinje. Den ligger fast øverst. Logoet har et violet ™.
- **Kort** (`card`): hvidt med et pastel-ikonfelt på 48×48px med emoji.
- **Mock-vindue:** falsk app med tre grå "trafiklys", et stort tal, søjlediagram og et grønt succesmærke (`badge-success`).
- **Tal:** gennemsigtige felter (7 % hvid) på mørk baggrund med gradient-tal.
- **Citat** (`quote`): hvidt kort med rund gradient-avatar, navn og titel.
- **Priskort** (`plan`): hvidt med mint-flueben. `plan-popular` er i virkeligheden en violet-pink gradient med hvide flueben. Knappen står altid nederst.
- **Banner:** mørk lilla gradient med centreret tekst.

**Kontrol-laget**

- **Kontrolpanel** (`hud`): centreret nederst og over iPhone-kanten (`env(safe-area-inset-bottom)`). Stilvalget er en segmenteret gruppe. Den aktive knap er hvid (`hud-button-active`).
- **Justér-panel** (`tune-panel`): står til højre lige over kontrolpanelet, styret af CSS-variablen `--hudTop`. Hver række har et navn til venstre, en værdi i lyseblå til højre og en hvid skyder under. Nederst er der en knap i fuld bredde til at nulstille.
- **Status-pille** (`status-pill`): øverst til venstre med en grøn eller gul prik. Den folder en infoboks ud.
- **Hint:** mørk pille øverst i midten.

## Do's and Don'ts

- **Gør:** hold siden pæn og troværdig, så skaden virker voldsommere.
- **Gør:** lad lyset komme oppefra til venstre i alle effekter.
- **Gør:** brug violet-tonede skygger og gradienter mellem violet og pink.
- **Gør:** giv nye indstillinger en skyder i Justér-panelet frem for at gætte på en værdi.
- **Undgå:** webfonte, billedfiler og lydfiler. Alt er system-skrift, CSS, shader og Web Audio.
- **Undgå:** grå skygger og pink som ensfarvet flade.
- **Undgå:** at tegne frames, når intet bevæger sig.
- **Obs:** violet tekst på eyebrow-baggrunden (`eyebrow`) har en kontrast på cirka 4,3:1, lidt under WCAG AA's 4,5:1 for lille tekst. Mørkere violet eller fed tekst i større størrelse løser det.

## Responsive

| Bredde | Ændring |
|---|---|
| ≤ 820px | Hero bliver én kolonne, og menupunkterne skjules (kun logo og knap). |
| ≤ 560px | Kontrolpanelet fylder bredden. Stilvalget og hul-tælleren får hver deres linje. Knapperne bliver større at ramme (9px polstring). Justér-panelet fylder bredden, og status-pillen viser kun prikken. |
| `hover: none` | Hover-farver slås fra, så knapper ikke "hænger" efter et tryk. |
| `pointer: coarse` | Hintet skifter til touch-teksten. |

**Input:** en mus skyder ved klik. På touch skyder et tryk, og et træk scroller med fart, når man slipper. Hjul og tastatur (pile, Page Up/Down, mellemrum, Home og End) scroller blødt.

## Effects

Glasskud skal ligne et ægte skud gennem en skærm.

1. **Krater:** en takket stjerne med spidse splinter, dyb og mørk i midten. Indervæggen er grønlig og lysest på den side, der vender mod lyset.
2. **Frostet zone:** hvidt, knust glas med radiale striber lige uden for krateret og en svag sod-plet.
3. **Revner:** 13 hovedrevner og 29 fine grene. De er takkede, tyndere mod spidsen og har en lys og en mørk side. Ringrevnerne er lige stykker mellem nabo-revner, som i et edderkoppespind.
4. **Skår:** hvert skår hælder lidt, er forskudt og fanger lyset forskelligt.
5. **Lys:** regnbuespaltning langs revnerne, glimt der vandrer rundt og glitrende gnister.
6. **Skudøjeblikket:** mundingsglimt, glassplinter der flyver ud, en trykbølge over skærmen og krudtrøg i tre lag.
7. **Skadet skærm:** blæk, der løber ud om hullet, og døde LCD-striber bag de skår, der er faldet ud.

**Smeltende** er den legende modsætning: en blød, vuggende kant, som suger siden ind, med en glitchet og omvendt udgave af siden indeni.

## Sound

Al lyd laves i Web Audio, så der er ingen lydfiler. Standard lydstyrke er 0 %, og man slår lyden til i Justér-panelet.

- **Glasskud:** et knald (støj gennem lowpass fra 6000 til 250 Hz), en dyb bas (160 til 38 Hz) og 6–11 små glasklirrelyde.
- **Smeltende:** et sjovt "bloop" med to toner, der glider.
- **Knusning:** et langt brag, dyb bas og 28 glasklirrelyde.
