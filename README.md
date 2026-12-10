# WebGL-legeplads

Et læreprojekt: små, sjove og gerne fjollede browserprojekter, der lærer WebGL ved at man leger med dem. Man udforsker gennem knapper, skydere og udfordringer i selve siderne.

Hver side er én selvstændig HTML-fil med rå WebGL/WebGL2, inline CSS og JS. Ingen build, ingen afhængigheder, ingen biblioteker.

## Siderne

| Fil | Hvad |
|---|---|
| `farvebolger.html` | Farvebølger-laboratoriet: fragment-shader med skydere, udfordringer og quiz |
| `farvebolger-ui.html` | HTML-in-canvas med glas-UI |
| `dovenskab.html` | Fjollet marketing-site, hvor man skyder huller i siden (glas, røg, heling, knusning, skadeskort) |
| `dovenskab-levende.html` | Samme site i darkmode med gelé-knapper og baggrundslys |
| `forklaring.html` | Interaktiv forklaring af de to dovenskab-sider |
| `radar.html` | Live-radar over København |
| `vejrbolger.html` | Temperaturer styrer fem bølge-striber |

Idéer og status ligger i `ideer.md`. Designet for dovenskab-siderne ligger i `DESIGN.md`.

## Kør siderne

HTML-in-canvas virker ikke fra `file://`, så siderne serveres lokalt:

```powershell
& .\_testvaerktoej\serve.ps1 -Port 8080
```

Åbn derefter fx `http://localhost:8080/dovenskab.html`.

Dovenskab-siderne bruger det eksperimentelle HTML-in-canvas i Chrome. Slå det til med `chrome://flags/#canvas-draw-element`. Uden det vises en almindelig side.

## Arbejdsgang

- Fejl og idéer samles som **issues** med labels (`fejl`, `idé`, `ydelse`, `side: …`).
- Testværktøj ligger i `_testvaerktoej/`, og Claude-agenterne (`hic-tester`, `stresstester`, `fixer`, `reviewer`) i `.claude/agents/`.
- Projektets regler for Claude står i `CLAUDE.md`.
