# Laver en midlertidig testkopi af en side med simuleret HTML-in-canvas (mock-hic.html) indsat
# før sidens første <script>. Kopien lægges i projektmappen, så den kan åbnes på http://localhost:8080/.
# Brug:  & .\_testvaerktoej\lav-testkopi.ps1 -Side dovenskab.html -Navn _test-noget.html
# Husk at slette kopien bagefter.
param(
  [Parameter(Mandatory = $true)][string]$Side,
  [Parameter(Mandatory = $true)][string]$Navn
)
$projekt = Split-Path $PSScriptRoot -Parent
if ($Navn -notlike '_test-*.html') { throw "Navnet skal hedde _test-*.html, så kopien ikke forveksles med en rigtig side." }
$kilde = Join-Path $projekt $Side
if (-not (Test-Path $kilde)) { throw "Siden findes ikke: $kilde" }
$src = [IO.File]::ReadAllText($kilde, [Text.Encoding]::UTF8)
$mock = [IO.File]::ReadAllText((Join-Path $PSScriptRoot 'mock-hic.html'), [Text.Encoding]::UTF8)
$i = $src.IndexOf('<script>')
if ($i -lt 0) { throw "Fandt intet <script> i $Side" }
$ud = Join-Path $projekt $Navn
[IO.File]::WriteAllText($ud, $src.Substring(0, $i) + $mock + $src.Substring($i), (New-Object Text.UTF8Encoding $false))
"Testkopi: http://localhost:8080/$Navn"
