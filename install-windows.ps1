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

if ($env:MOBLOCKZ_SKIP_SKILLS -ne "1") {
  Write-Host "`nInstalling OSS skill stacks (pstack + mattpocock/skills)..." -ForegroundColor Cyan
  $PrevEap = $ErrorActionPreference
  $ErrorActionPreference = "Continue"

  if (Get-Command npx -ErrorAction SilentlyContinue) {
    & npx --yes open-pstack --yes
    if ($LASTEXITCODE -ne 0) {
      Write-Warning "open-pstack exited with code $LASTEXITCODE. Run 'npx open-pstack' manually to inspect."
    }
  } else {
    Write-Warning "Skipped pstack: 'npx' (Node.js 20+) not found on PATH."
  }

  if (Get-Command claude -ErrorAction SilentlyContinue) {
    & claude plugin install mattpocock-skills@claude-plugins-official
    if ($LASTEXITCODE -ne 0) {
      Write-Warning "Could not install mattpocock-skills for Claude Code."
    }
  }

  if (Get-Command codex -ErrorAction SilentlyContinue) {
    & codex plugin marketplace add mattpocock/skills
    & codex plugin add mattpocock-skills@mattpocock
    if ($LASTEXITCODE -ne 0) {
      Write-Warning "Could not install mattpocock-skills for Codex."
    }
  }

  if (Get-Command agy -ErrorAction SilentlyContinue) {
    $MpCacheRoot = Join-Path $env:USERPROFILE ".claude\plugins\cache\claude-plugins-official\mattpocock-skills"
    $MpCacheDir = $null
    if (Test-Path $MpCacheRoot) {
      $Latest = Get-ChildItem -Path $MpCacheRoot -Directory | Sort-Object Name | Select-Object -Last 1
      if ($null -ne $Latest) { $MpCacheDir = $Latest.FullName }
    }
    if ($null -ne $MpCacheDir) {
      & agy plugin install $MpCacheDir
    } elseif (Get-Command git -ErrorAction SilentlyContinue) {
      $TmpMp = Join-Path ([System.IO.Path]::GetTempPath()) ("moblockz-mp-skills-" + [System.Guid]::NewGuid().ToString("N"))
      & git clone --depth 1 https://github.com/mattpocock/skills.git $TmpMp
      if ($LASTEXITCODE -eq 0) {
        & agy plugin install $TmpMp
      }
      if (Test-Path $TmpMp) { Remove-Item -Path $TmpMp -Recurse -Force -ErrorAction SilentlyContinue }
    }
  }

  $ErrorActionPreference = $PrevEap
}

Write-Host "`nDone! MoBlockz rules, OSS Playbook, pstack, and mattpocock/skills are ready for Claude Code, Codex, and Antigravity." -ForegroundColor Cyan
