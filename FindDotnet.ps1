# Looks for .NET SDKs that are already installed. Prints:  <path to dotnet.exe>|<major version>
# Prefers SDK 8, otherwise the highest SDK 9+. Downloads nothing.
$cands = New-Object System.Collections.Generic.List[string]
$w = Get-Command dotnet -ErrorAction SilentlyContinue
if ($w) { $cands.Add($w.Source) }
foreach ($drive in (Get-PSDrive -PSProvider FileSystem)) {
  foreach ($sub in 'Program Files\dotnet', 'Program Files (x86)\dotnet', 'dotnet') {
    $p = Join-Path $drive.Root ($sub + '\dotnet.exe')
    if (Test-Path $p) { $cands.Add($p) }
  }
}
$best = $null; $bestMajor = 0; $bestScore = 0
foreach ($c in ($cands | Select-Object -Unique)) {
  $sdks = $null
  try { $sdks = & $c --list-sdks 2>$null } catch { continue }
  foreach ($line in $sdks) {
    if ($line -match '^(\d+)\.') {
      $m = [int]$Matches[1]
      if ($m -lt 8) { continue }
      $score = $m; if ($m -eq 8) { $score = 1000 }
      if ($score -gt $bestScore) { $bestScore = $score; $best = $c; $bestMajor = $m }
    }
  }
}
if ($best) { Write-Output ($best + '|' + $bestMajor) }
