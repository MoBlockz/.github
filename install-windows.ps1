$ErrorActionPreference = "Stop"

$RulesUrl = "https://raw.githubusercontent.com/MoBlockz/.github/main/GLOBAL_AGENTS.md"
$StartMarker = "<!-- moblockz-rules:start -->"
$EndMarker = "<!-- moblockz-rules:end -->"

Write-Host "Downloading MoBlockz global agent rules..." -ForegroundColor Cyan
$RulesBody = (Invoke-WebRequest -UseBasicParsing -Uri $RulesUrl).Content.Trim()
$Block = "$StartMarker`n$RulesBody`n$EndMarker"

$Targets = @(
  (Join-Path $env:USERPROFILE ".claude\CLAUDE.md"),
  (Join-Path $env:USERPROFILE ".codex\AGENTS.md"),
  (Join-Path $env:USERPROFILE ".gemini\config\AGENTS.md")
)

foreach ($Target in $Targets) {
  $Dir = Split-Path -Parent $Target
  if (-not (Test-Path $Dir)) {
    New-Item -ItemType Directory -Path $Dir -Force | Out-Null
  }

  if (Test-Path $Target) {
    $Existing = Get-Content -Path $Target -Raw -ErrorAction SilentlyContinue
    if ($null -eq $Existing) { $Existing = "" }
    $Pattern = [regex]::Escape($StartMarker) + "[\s\S]*?" + [regex]::Escape($EndMarker)
    if ($Existing -match $Pattern) {
      $Updated = [regex]::Replace($Existing, $Pattern, [System.Text.RegularExpressions.MatchEvaluator]{ param($m) $Block })
    } elseif ($Existing.Trim().Length -gt 0) {
      $Updated = $Existing.TrimEnd() + "`n`n" + $Block + "`n"
    } else {
      $Updated = $Block + "`n"
    }
  } else {
    $Updated = $Block + "`n"
  }

  [System.IO.File]::WriteAllText($Target, $Updated, (New-Object System.Text.UTF8Encoding($false)))
  Write-Host "Updated: $Target" -ForegroundColor Green
}

$PlaybookDir = Join-Path $env:USERPROFILE ".moblockz\oss-playbook"
if (-not (Test-Path $PlaybookDir)) {
  New-Item -ItemType Directory -Path $PlaybookDir -Force | Out-Null
}

$PlaybookFiles = @(
  @{ Name = "OSS_PLAYBOOK.md"; Url = "https://raw.githubusercontent.com/MoBlockz/.github/main/OSS_PLAYBOOK.md" },
  @{ Name = "EXECUTIVE_BRIEF.md"; Url = "https://raw.githubusercontent.com/Ty-Robb/agentic-oss-assessments/main/synthesis/EXECUTIVE_BRIEF.md" },
  @{ Name = "PLAYBOOK.md"; Url = "https://raw.githubusercontent.com/Ty-Robb/agentic-oss-assessments/main/synthesis/PLAYBOOK.md" },
  @{ Name = "upgrade-prompt.txt"; Url = "https://raw.githubusercontent.com/Ty-Robb/agentic-oss-assessments/main/distribution/upgrade-prompt.txt" },
  @{ Name = "chunk-06-skill-stacks.md"; Url = "https://raw.githubusercontent.com/Ty-Robb/agentic-oss-assessments/main/chunks/chunk-06-skill-stacks/SUMMARY.md" }
)

Write-Host "`nSyncing OSS Engineering Playbook into $PlaybookDir ..." -ForegroundColor Cyan
foreach ($Item in $PlaybookFiles) {
  $Dest = Join-Path $PlaybookDir $Item.Name
  $Content = (Invoke-WebRequest -UseBasicParsing -Uri $Item.Url).Content
  [System.IO.File]::WriteAllText($Dest, $Content, (New-Object System.Text.UTF8Encoding($false)))
  Write-Host "Synced: $Dest" -ForegroundColor Green
}

Write-Host "`nDone! MoBlockz rules and the 35-repo OSS Playbook are ready for Claude Code, Codex, and Antigravity." -ForegroundColor Cyan
