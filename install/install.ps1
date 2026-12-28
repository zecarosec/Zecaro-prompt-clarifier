<#
.SYNOPSIS
  Install the prompt-clarifier skill for Hermes Agent or Claude Code.

.DESCRIPTION
  Copies prompt-clarifier/ into the skills folder, moves an earlier copy aside
  (prompt-clarifier.bak-<timestamp>), replaces [data folder] in the installed
  SKILL.md with the -Data path and creates the data folder layout.

.EXAMPLE
  .\install\install.ps1 -Data "$HOME\prompt-clarifier-data"

.EXAMPLE
  .\install\install.ps1 -Claude -Data "$HOME\prompt-clarifier-data"

.EXAMPLE
  .\install\install.ps1 -To "C:\custom\skills\productivity" -Data "C:\data\prompt-clarifier"
#>
param(
  [string]$To = "",
  [string]$Data = "",
  [switch]$Claude
)

$ErrorActionPreference = "Stop"

$SrcDir = Join-Path (Split-Path -Parent $PSScriptRoot) "prompt-clarifier"
if (-not (Test-Path (Join-Path $SrcDir "SKILL.md"))) {
  throw "SKILL.md not found at $SrcDir"
}

$CustomTo = -not [string]::IsNullOrWhiteSpace($To)
if (-not $CustomTo) {
  if ($Claude) {
    $To = Join-Path $HOME ".claude\skills"
  } else {
    $HermesHome = $env:HERMES_HOME
    if ([string]::IsNullOrWhiteSpace($HermesHome)) {
      $HermesHome = Join-Path $env:LOCALAPPDATA "hermes"
    }
    $To = Join-Path $HermesHome "skills\productivity"
  }
}

# Backups stay outside the skills tree: Hermes scans skills/ recursively and would list
# a backup copy as one more skill.
if ($CustomTo) {
  $BackupDir = Join-Path (Split-Path -Parent $To) ".skill-backups"
} elseif ($Claude) {
  $BackupDir = Join-Path $HOME ".claude\skill-backups"
} else {
  $BackupDir = Join-Path $HermesHome "skill-backups"
}

$Dest = Join-Path $To "prompt-clarifier"
Write-Host "Source: $SrcDir"
Write-Host "Target: $Dest"

New-Item -ItemType Directory -Force -Path $To | Out-Null

if (Test-Path $Dest) {
  $Stamp = Get-Date -Format "yyyyMMdd-HHmmss"
  $Backup = Join-Path $BackupDir "prompt-clarifier.bak-$Stamp"
  New-Item -ItemType Directory -Force -Path $BackupDir | Out-Null
  Move-Item -Path $Dest -Destination $Backup
  Write-Host "Previous version moved to: $Backup"
}

Copy-Item -Path $SrcDir -Destination $Dest -Recurse -Force

if (-not (Test-Path (Join-Path $Dest "SKILL.md"))) {
  throw "Copy failed, SKILL.md missing in $Dest"
}

$SkillFile = Join-Path $Dest "SKILL.md"
if (-not [string]::IsNullOrWhiteSpace($Data)) {
  $text = Get-Content -Path $SkillFile -Raw -Encoding UTF8
  $text = $text.Replace("[data folder]", $Data)
  Set-Content -Path $SkillFile -Value $text -Encoding UTF8 -NoNewline
  New-Item -ItemType Directory -Force -Path (Join-Path $Data "sources\inputs") | Out-Null
  New-Item -ItemType Directory -Force -Path (Join-Path $Data "artifacts") | Out-Null
  New-Item -ItemType Directory -Force -Path (Join-Path $Data "runs") | Out-Null
  $Journal = Join-Path $Data "runs\journal.md"
  if (-not (Test-Path $Journal)) { New-Item -ItemType File -Path $Journal | Out-Null }
  Write-Host "Data folder set: $Data"
} else {
  Write-Host "NOTE: data folder not set - replace [data folder] in $SkillFile"
}

if ((Get-Content -Path $SkillFile -Raw -Encoding UTF8).Contains("[data folder]")) {
  Write-Warning "SKILL.md still contains [data folder] - the skill will not find its data folder"
}

Write-Host "Installed: $Dest"
Write-Host ""
$Hermes = Get-Command hermes -ErrorAction SilentlyContinue
if ($Hermes) {
  Write-Host "Checking the skills list (new process):"
  $list = & hermes skills list --source local 2>$null
  $line = $list | Select-String -Pattern "prompt-clarifier" -SimpleMatch
  if ($line) { $line } else { Write-Host "  (not listed yet - restart the app and check again)" }
}
Write-Host ""
Write-Host "Restart Hermes Desktop (close and reopen) or run /exit then hermes, so the skill shows up in new chats."
