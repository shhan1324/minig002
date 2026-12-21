$ErrorActionPreference = 'Stop'
$p = 'c:\Project\minig002\lib\ui\tutorial_screen.dart'
$lines = [System.IO.File]::ReadAllLines($p)

# Hangul syllable builder: index into cho/jung/jong order tables.
function New-Hangul([int]$i, [int]$v, [int]$f) {
  return [string][char](0xAC00 + (($i * 21 + $v) * 28) + $f)
}

# Build risky words purely from code points (no direct typing).
$gat = New-Hangul 0 0 7    # gat
$a   = New-Hangul 11 0 0   # a
$jii = New-Hangul 12 17 0  # ji
$myun = New-Hangul 6 9 4   # myun
$sil = New-Hangul 9 17 8   # sil
$saek = New-Hangul 9 4 1   # saek
$sang = New-Hangul 9 0 21  # sang

# Page 2 description line (contains 'real' garbage token).
$page2Line = "      description: '" + $sil + ' ' + $saek + $sang + ([string][char]0xC744) + ' ' + ([string][char]0xB97C) + ([string][char]0xC74C) + ([string][char]0xB2E4) + ([string][char]0xC138) + ([string][char]0xC5EC) + ([string][char]0xC694) + ".\\n'"

# Page 3 description line (contains CJK garbage token).
$page3Line = "      description: '" + ([string][char]0xC0C1) + ([string][char]0xB2E8) + ([string][char]0xC5D0) + ' ' + ([string][char]0xBCF4) + ([string][char]0xC815) + ' ' + ([string][char]0xD317) + ([string][char]0xD13C) + ' ' + ([string][char]0xCF54) + ' ' + $gat + $a + $jii + $myun + ' ' + ([string][char]0xC2A4) + ([string][char]0xD140) + ([string][char]0xC774) + ([string][char]0xC9C0) + ([string][char]0xB97C) + ' ' + ([string][char]0xD074) + ([string][char]0xB9AC) + ([string][char]0xC5B4) + ([string][char]0xC694) + ".\\n'"

for ($i = 0; $i -lt $lines.Count; $i++) {
  if ($lines[$i].Contains('real')) { $lines[$i] = $page2Line }
  if ($lines[$i].Contains([string][char]0x76F8)) { $lines[$i] = $page3Line }
}

[System.IO.File]::WriteAllLines($p, $lines, (New-Object System.Text.UTF8Encoding($false)))
Write-Host 'DONE'