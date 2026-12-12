param(
  [Parameter(ValueFromRemainingArguments = $true)]
  [string[]]$PluginNames
)

$ErrorActionPreference = "Stop"

$repoRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$sourcePluginsDir = Join-Path $repoRoot "plugins"
$targetPluginsDir = Join-Path $env:USERPROFILE ".gemini\config\plugins"

if (-not (Test-Path $sourcePluginsDir)) {
  Write-Error "Khong tim thay thu muc plugins tai: $sourcePluginsDir"
}

New-Item -ItemType Directory -Force -Path $targetPluginsDir | Out-Null

$available = Get-ChildItem -Path $sourcePluginsDir -Directory
if ($PluginNames -and $PluginNames.Count -gt 0) {
  $selected = @()
  foreach ($name in $PluginNames) {
    $match = $available | Where-Object { $_.Name -eq $name }
    if (-not $match) {
      Write-Error "Khong tim thay plugin '$name'. Cac plugin co san: $($available.Name -join ', ')"
    }
    $selected += $match
  }
} else {
  $selected = $available
}

foreach ($plugin in $selected) {
  $dest = Join-Path $targetPluginsDir $plugin.Name
  if (Test-Path $dest) {
    Remove-Item -Recurse -Force $dest
  }
  Copy-Item -Path $plugin.FullName -Destination $dest -Recurse -Force
  Write-Host "[OK] Da cai plugin '$($plugin.Name)' -> $dest"
}

Write-Host ""
Write-Host "Hoan tat! Antigravity se tu dong nhan dien cac plugin trong $targetPluginsDir."
Write-Host "Luu y: Khong nen bat song song 'agent-skills' va 'superpowers' cung luc."
