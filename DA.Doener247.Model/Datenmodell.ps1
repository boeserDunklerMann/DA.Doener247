<#
.SYNOPSIS
	Erzeugt Datenmodell.svg (Klassendiagramm der Datenklassen in DA.Doener247.Model).
.DESCRIPTION
	Klassen, Member und Positionen sind hier von Hand gepflegt, nicht aus dem Code gelesen.
	Bei Änderungen an den Datenklassen dieses Skript anpassen und neu ausführen:
	  pwsh ./Datenmodell.ps1
#>
param([string]$Out = (Join-Path $PSScriptRoot 'Datenmodell.svg'))

$sb = [System.Text.StringBuilder]::new()
function Add([string]$s) { [void]$script:sb.AppendLine($s) }
function Esc([string]$s) { [System.Security.SecurityElement]::Escape($s) }

$colors = @{
	base   = @{ head = '#455a64'; body = '#eceff1'; line = '#37474f' }
	model  = @{ head = '#1565c0'; body = '#e3f2fd'; line = '#0d47a1' }
	bew    = @{ head = '#00796b'; body = '#e0f2f1'; line = '#004d40' }
	helper = @{ head = '#6a1b9a'; body = '#f3e5f5'; line = '#4a148c' }
	enum   = @{ head = '#ef6c00'; body = '#fff3e0'; line = '#e65100' }
}

# Members: prefix "_" = static (unterstrichen)
function Box($name, $stereo, $x, $y, $w, $attrs, $methods, $c) {
	$col = $colors[$c]
	$hh = if ($stereo) { 46 } else { 36 }
	$ah = if ($attrs.Count) { $attrs.Count * 18 + 12 } else { 0 }
	$mh = if ($methods.Count) { $methods.Count * 18 + 12 } else { 0 }
	$h = $hh + $ah + $mh
	Add "<g>"
	Add "<rect x='$($x+3)' y='$($y+3)' width='$w' height='$h' rx='6' fill='#000' opacity='0.08'/>"
	Add "<rect x='$x' y='$y' width='$w' height='$h' rx='6' fill='$($col.body)' stroke='$($col.line)' stroke-width='1.2'/>"
	Add "<path d='M$x,$($y+$hh) V$($y+6) a6,6 0 0 1 6,-6 H$($x+$w-6) a6,6 0 0 1 6,6 V$($y+$hh) Z' fill='$($col.head)'/>"
	$cx = $x + $w / 2
	if ($stereo) {
		Add "<text x='$cx' y='$($y+17)' class='st'>$(Esc $stereo)</text>"
		Add "<text x='$cx' y='$($y+36)' class='nm'>$(Esc $name)</text>"
	} else {
		Add "<text x='$cx' y='$($y+23)' class='nm'>$(Esc $name)</text>"
	}
	$cy = $y + $hh
	foreach ($part in @(@{ items = $attrs; hgt = $ah }, @{ items = $methods; hgt = $mh })) {
		if (-not $part.items.Count) { continue }
		Add "<line x1='$x' y1='$cy' x2='$($x+$w)' y2='$cy' stroke='$($col.line)' stroke-width='0.8'/>"
		$ty = $cy + 19
		foreach ($m in $part.items) {
			$cls = 'mb'
			if ($m.StartsWith('_')) { $m = $m.Substring(1); $cls = 'mb us' }
			Add "<text x='$($x+10)' y='$ty' class='$cls'>$(Esc $m)</text>"
			$ty += 18
		}
		$cy += $part.hgt
	}
	Add "</g>"
}

function Label($x, $y, $t, $anchor = 'start') {
	Add "<text x='$x' y='$y' class='lb' text-anchor='$anchor'>$(Esc $t)</text>"
}

$W = 1700; $H = 1030
Add "<svg xmlns='http://www.w3.org/2000/svg' width='$W' height='$H' viewBox='0 0 $W $H' font-family='Segoe UI, Helvetica, Arial, sans-serif'>"
Add @"
<defs>
  <style>
    .nm { font-size: 14px; font-weight: 600; fill: #fff; text-anchor: middle; }
    .st { font-size: 11px; fill: #fff; opacity: .85; text-anchor: middle; font-style: italic; }
    .mb { font-family: Consolas, 'Courier New', monospace; font-size: 12px; fill: #212121; }
    .us { text-decoration: underline; }
    .lb { font-size: 11.5px; fill: #37474f; }
    .ttl { font-size: 22px; font-weight: 600; fill: #263238; }
    .sub { font-size: 13px; fill: #607d8b; }
    .ln { fill: none; stroke: #546e7a; stroke-width: 1.4; }
    .dash { stroke-dasharray: 6 4; }
  </style>
  <marker id='inh' viewBox='0 0 16 16' refX='15' refY='8' markerWidth='16' markerHeight='16' orient='auto-start-reverse' markerUnits='userSpaceOnUse'>
    <path d='M1,1 L15,8 L1,15 Z' fill='#fff' stroke='#546e7a' stroke-width='1.4'/>
  </marker>
  <marker id='arr' viewBox='0 0 12 12' refX='11' refY='6' markerWidth='12' markerHeight='12' orient='auto-start-reverse' markerUnits='userSpaceOnUse'>
    <path d='M1,1 L11,6 L1,11' fill='none' stroke='#546e7a' stroke-width='1.4'/>
  </marker>
  <marker id='dia' viewBox='0 0 20 12' refX='19' refY='6' markerWidth='20' markerHeight='12' orient='auto-start-reverse' markerUnits='userSpaceOnUse'>
    <path d='M1,6 L10,1 L19,6 L10,11 Z' fill='#546e7a' stroke='#546e7a' stroke-width='1'/>
  </marker>
</defs>
<rect width='100%' height='100%' fill='#fafbfc'/>
<text x='30' y='38' class='ttl'>DA.Doener247.Model – Datenmodell</text>
<text x='30' y='58' class='sub'>Klassendiagramm (Stand 29.11.2026)</text>
"@

# ---------- Linien (unter den Boxen) ----------
# Vererbung: Bus
Add "<path class='ln' d='M750,240 V194' marker-end='url(#inh)'/>"
Add "<path class='ln' d='M115,240 H1530'/>"
foreach ($cx in 115, 315, 560, 885, 1210, 1530) { Add "<path class='ln' d='M$cx,300 V240'/>" }

# GuidV7 <- DoenerBase
Add "<path class='ln dash' d='M620,108 H502' marker-end='url(#arr)'/>"
Label 560 101 '«use»' 'middle'

# DoenerKebap -> Salat / Sosse
Add "<path class='ln' d='M440,400 H315 V368' marker-end='url(#arr)'/>"
Label 322 386 'Salate  0..*'
Add "<path class='ln' d='M440,440 H115 V368' marker-end='url(#arr)'/>"
Label 122 386 'Sossen  0..*'

# DoenerKebap -> DoenerBistro
Add "<path class='ln' d='M680,340 H758' marker-end='url(#arr)'/>"
Label 754 333 'Bistro' 'end'
Label 754 356 '0..1' 'end'

# DoenerBewertung -> DoenerBistro (FK)
Add "<path class='ln' d='M1090,340 H1012' marker-end='url(#arr)'/>"
Label 1050 333 'BistroId (FK)' 'middle'
Label 1016 356 '1'
Label 1084 356 '*' 'end'

# KategorieBewertung -> DoenerBewertung (Komposition)
Add "<path class='ln' d='M1400,340 H1330' marker-end='url(#dia)'/>"
Label 1365 333 'BewertungId' 'middle'
Label 1394 356 '*' 'end'
Label 1336 356 '1'

# DoenerBewertung -> DoenerKebap (FK)
Add "<path class='ln' d='M1130,458 V790 H560 V476' marker-end='url(#arr)'/>"
Label 845 782 'DoenerKebapId (FK)' 'middle'
Label 568 494 '1'
Label 1138 476 '*'

# DoenerBistro -> Address
Add "<path class='ln dash' d='M885,524 V578' marker-end='url(#arr)'/>"
Label 893 548 '«mappt» Address*-Spalten'

# KategorieBewertung -> Gewichtung
Add "<path class='ln dash' d='M1530,488 V578' marker-end='url(#arr)'/>"
Label 1538 536 '«use»  MaxPunkte'

# Gewichtung -> BewertungsKategorie
Add "<path class='ln dash' d='M1400,742 V778' marker-end='url(#arr)'/>"
Label 1408 764 '«use»'

# ---------- Klassen ----------
Box 'DoenerBase' '' 620 60 260 @('+ Id : Guid', '+ ChangeDate : DateTime?', '+ CreationDate : DateTime?') @('_+ Create<T>() : T') 'base'
Box 'GuidV7' '«internal»' 330 70 170 @() @('_+ Create() : Guid') 'helper'

Box 'Sosse' '' 30 300 170 @('+ Bezeichnung : string') @() 'model'
Box 'Salat' '' 230 300 170 @('+ Bezeichnung : string') @() 'model'
Box 'DoenerKebap' '' 440 300 240 @(
	'+ Fleisch : FleischArt', '+ Sossen : List<Sosse>', '+ Salate : List<Salat>',
	'+ Verzehr : VerzehrArt', '+ Produkt : ProduktArt', '+ Bemerkung : string',
	'+ Bistro : DoenerBistro?') @() 'model'
Box 'DoenerBistro' '' 760 300 250 @(
	'+ Name : string', '+ AddressStreet : string?', '+ AddressHouseNr : string?',
	'+ AddressZip : string?', '+ AddressCity : string?', '+ AddressLat : double?',
	'+ AddressLong : double?', '+ /Address : Address') @('+ SetAddress(Address) : void') 'model'
Box 'DoenerBewertung' '' 1090 300 240 @(
	'+ DoenerKebapId : Guid', '+ BistroId : Guid', '+ BesuchDatum : DateTime',
	'+ Preis : decimal?', '+ WiederKaufen : bool?', '+ Bemerkung : string?') @() 'bew'
Box 'KategorieBewertung' '' 1400 300 270 @(
	'+ BewertungId : Guid', '+ Kategorie : BewertungsKategorie', '+ Punkte : int',
	'+ Bemerkung : string?', '+ /MaxPunkte : int', '+ /IstGueltig : bool') @('+ SetPunkte(int) : void') 'bew'

Box 'Address' '«struct»' 760 580 250 @(
	'+ Street : string?', '+ HouseNr : string?', '+ Zip : string?',
	'+ City : string?', '+ Lat : double?', '+ Long : double?') @() 'helper'
Box 'Gewichtung' '«static»' 1270 580 400 @(
	'_+ Max : IReadOnlyDictionary<BewertungsKategorie, int>', '_+ /MaxGesamt : int') @(
	'_+ MaxPunkte(BewertungsKategorie) : int', '_+ Gesamtpunkte(IEnumerable<KategorieBewertung>) : int',
	'_+ Prozent(IEnumerable<KategorieBewertung>) : double') 'helper'

Box 'FleischArt' '«enumeration»' 30 490 170 @('Kalb', 'Gefluegel', 'gemischt') @() 'enum'
Box 'VerzehrArt' '«enumeration»' 30 630 170 @('ZumMitnehmen', 'VorOrt') @() 'enum'
Box 'ProduktArt' '«enumeration»' 230 490 190 @('Doener', 'DoenerVegetarisch', 'DoenerVegan', 'DoenerTeller', 'DoenerBox', 'Dueruem', 'Lahmacun', 'sonstiges') @() 'enum'
Box 'BewertungsKategorie' '«enumeration»' 1300 780 220 @(
	'Fleisch  (max 20)', 'Brot  (max 5)', 'Salat  (max 5)', 'Sosse  (max 5)', 'Zutaten  (max 5)',
	'Portionsgroesse  (max 5)', 'Zubereitung  (max 5)', 'PreisLeistung  (max 5)', 'Gesamteindruck  (max 5)') @() 'enum'

# ---------- Legende ----------
$lx = 30; $ly = 850
Add "<rect x='$lx' y='$ly' width='560' height='150' rx='6' fill='#fff' stroke='#cfd8dc'/>"
Add "<text x='$($lx+14)' y='$($ly+24)' style='font-size:13px;font-weight:600;fill:#263238'>Legende</text>"
$items = @(
	@('base', 'Basisklasse (Id, Zeitstempel)'), @('model', 'Namespace …Model'),
	@('bew', 'Namespace …Model.Bewertung'), @('helper', 'Hilfstypen (struct / static / internal)'),
	@('enum', 'Namespace …Model.Enums'))
$i = 0
foreach ($it in $items) {
	$yy = $ly + 42 + $i * 21
	Add "<rect x='$($lx+14)' y='$($yy-11)' width='14' height='14' rx='3' fill='$($colors[$it[0]].head)'/>"
	Add "<text x='$($lx+36)' y='$yy' class='lb'>$(Esc $it[1])</text>"
	$i++
}
$rx = $lx + 290
$rows = @(
	@("<path class='ln' d='M$($rx),{0} H$($rx+46)' marker-end='url(#inh)'/>", 'Vererbung'),
	@("<path class='ln' d='M$($rx),{0} H$($rx+46)' marker-end='url(#arr)'/>", 'Assoziation / Fremdschlüssel'),
	@("<path class='ln' d='M$($rx),{0} H$($rx+46)' marker-end='url(#dia)'/>", 'Komposition (Teil von)'),
	@("<path class='ln dash' d='M$($rx),{0} H$($rx+46)' marker-end='url(#arr)'/>", 'Abhängigkeit («use»)'))
$i = 0
foreach ($r in $rows) {
	$yy = $ly + 42 + $i * 21
	Add ($r[0] -f ($yy - 4))
	Add "<text x='$($rx+56)' y='$yy' class='lb'>$(Esc $r[1])</text>"
	$i++
}
Add "<text x='$($rx)' y='$($ly+136)' class='lb'>/x = berechnet · unterstrichen = static</text>"

Add "</svg>"
[System.IO.File]::WriteAllText($Out, $sb.ToString(), [System.Text.UTF8Encoding]::new($false))
