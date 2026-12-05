<#
.SYNOPSIS
  Applies labels.json to every BLOMPU repository (creates missing labels, updates existing ones).

.DESCRIPTION
  Needs the GitHub CLI (gh), signed in with an account that can edit the repositories:
    winget install GitHub.cli
    gh auth login
  Labels that exist on a repository but are not in labels.json are left alone.

.EXAMPLE
  ./scripts/sync-labels.ps1
  ./scripts/sync-labels.ps1 -Repos BLOMPU-Desktop
#>
param(
  [string]$Org = "BLOMPU",
  [string[]]$Repos = @("BLOMPU", "BLOMPU-Desktop", "BLOMPU-Android", "BLOMPU-Apple", "BLOMPU-WEB", ".github")
)

$ErrorActionPreference = "Stop"

if (-not (Get-Command gh -ErrorAction SilentlyContinue)) {
  throw "GitHub CLI (gh) is not installed. Run: winget install GitHub.cli ; then: gh auth login"
}

$labelsPath = Join-Path $PSScriptRoot "..\labels.json"
$labels = Get-Content -Raw -Encoding UTF8 $labelsPath | ConvertFrom-Json

foreach ($repo in $Repos) {
  Write-Host "== $Org/$repo" -ForegroundColor Magenta
  foreach ($label in $labels) {
    gh label create $label.name --repo "$Org/$repo" --color $label.color --description $label.description --force | Out-Null
    if ($LASTEXITCODE -ne 0) {
      Write-Warning "Failed: $($label.name) on $repo"
    } else {
      Write-Host "  ok  $($label.name)"
    }
  }
}
