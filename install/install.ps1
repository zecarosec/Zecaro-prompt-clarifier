<#
.SYNOPSIS
  Install the Zecaro prompt clarifier skill for Hermes Agent, Claude Code or another Agent Skills harness.

.DESCRIPTION
  Copies prompt-clarifier/ into the skills folder, moves an earlier copy aside
  (prompt-clarifier.bak-<timestamp>), replaces [data folder] in the installed
  SKILL.md with the -Data path and creates the data folder layout.

  Harness targets: -Hermes (default), -Claude, -Agents (universal ~/.agents/skills),
  -Codex (same universal root), -Dsh, -Zcode, -Opencode, -Cursor, -Copilot, -Gemini,
  -Antigravity, -Openclaw, or an explicit -To <dir>.

.EXAMPLE
  .\install\install.ps1 -Data "$HOME\prompt-clarifier-data"

.EXAMPLE
  .\install\install.ps1 -Claude -Data "$HOME\prompt-clarifier-data"

.EXAMPLE
  .\install\install.ps1 -Agents -Data "$HOME\prompt-clarifier-data"

.EXAMPLE
  .\install\install.ps1 -To "C:\custom\skills\productivity" -Data "C:\data\prompt-clarifier"
#>
param(
  [string]$To = "",
  [string]$Data = "",
  [switch]$Hermes,
  [switch]$Claude,
  [switch]$Agents,
  [switch]$Codex,
  [switch]$Dsh,
  [switch]$Zcode,
  [switch]$Opencode,
  [switch]$Cursor,
  [switch]$Copilot,
  [switch]$Gemini,
  [switch]$Antigravity,
  [switch]$Openclaw
)

$ErrorActionPreference = "Stop"

$SrcDir = Join-Path (Split-Path -Parent $PSScriptRoot) "prompt-clarifier"
if (-not (Test-Path (Join-Path $SrcDir "SKILL.md"))) {
  throw "SKILL.md not found at $SrcDir"
}

$Modes = @()
if ($Claude) { $Modes += "claude" }
if ($Agents) { $Modes += "agents" }
if ($Codex) { $Modes += "codex" }
if ($Dsh) { $Modes += "dsh" }
if ($Zcode) { $Modes += "zcode" }
if ($Opencode) { $Modes += "opencode" }
if ($Cursor) { $Modes += "cursor" }
if ($Copilot) { $Modes += "copilot" }
if ($Gemini) { $Modes += "gemini" }
if ($Antigravity) { $Modes += "antigravity" }
if ($Openclaw) { $Modes += "openclaw" }
if ($Hermes) { $Modes += "hermes" }
if ($Modes.Count -gt 1) {
  throw "Choose one harness target, not: $($Modes -join ', ')"
}
$Mode = if ($Modes.Count -eq 1) { $Modes[0] } else { "hermes" }

$CustomTo = -not [string]::IsNullOrWhiteSpace($To)
$HermesHome = ""
if (-not $CustomTo) {
  switch ($Mode) {
    "hermes" {
      $HermesHome = $env:HERMES_HOME
      if ([string]::IsNullOrWhiteSpace($HermesHome)) {
        $HermesHome = Join-Path $env:LOCALAPPDATA "hermes"
      }
      $To = Join-Path $HermesHome "skills\productivity"
    }
    "claude" { $To = Join-Path $HOME ".claude\skills" }
    "agents" { $To = Join-Path $HOME ".agents\skills" }
    "codex" { $To = Join-Path $HOME ".agents\skills" }
    "dsh" {
      $DshHome = $env:DSH_HOME
      if ([string]::IsNullOrWhiteSpace($DshHome)) { $DshHome = Join-Path $HOME ".dsh" }
      $To = Join-Path $DshHome "skills"
    }
    "zcode" { $To = Join-Path $HOME ".zcode\skills" }
    "opencode" {
      $XdgConfig = $env:XDG_CONFIG_HOME
      if ([string]::IsNullOrWhiteSpace($XdgConfig)) { $XdgConfig = Join-Path $HOME ".config" }
      $To = Join-Path $XdgConfig "opencode\skills"
    }
    "cursor" { $To = Join-Path $HOME ".cursor\skills" }
    "copilot" { $To = Join-Path $HOME ".copilot\skills" }
    "gemini" { $To = Join-Path $HOME ".gemini\skills" }
    "antigravity" { $To = Join-Path $HOME ".gemini\config\skills" }
    "openclaw" {
      $OcState = $env:OPENCLAW_STATE_DIR
      if ([string]::IsNullOrWhiteSpace($OcState)) { $OcState = Join-Path $HOME ".openclaw" }
      $To = Join-Path $OcState "skills"
    }
  }
}

# Backups stay outside the skills tree: Hermes and the other harnesses scan skills/ and would
# list a backup copy as one more skill.
if ($CustomTo) {
  $BackupDir = Join-Path (Split-Path -Parent $To) ".skill-backups"
} elseif ($Mode -eq "hermes") {
  $BackupDir = Join-Path $HermesHome "skill-backups"
} else {
  $BackupDir = Join-Path (Split-Path -Parent $To) "skill-backups"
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
if ($Mode -eq "hermes") {
  $HermesCmd = Get-Command hermes -ErrorAction SilentlyContinue
  if ($HermesCmd) {
    Write-Host "Checking the skills list (new process):"
    $list = & hermes skills list --source local 2>$null
    $line = $list | Select-String -Pattern "prompt-clarifier" -SimpleMatch
    if ($line) { $line } else { Write-Host "  (not listed yet - restart the app and check again)" }
  }
  Write-Host ""
  Write-Host "Restart Hermes Desktop (close and reopen) or run /exit then hermes, so the skill shows up in new chats."
} elseif ($Mode -eq "claude") {
  Write-Host "Start a new Claude Code session: the skill shows up as /prompt-clarifier."
} elseif ($Mode -eq "agents" -or $Mode -eq "codex") {
  Write-Host "One install covers Codex CLI, DeepSeek Harness, ZCode, OpenCode, OpenClaw (default state dir), Gemini CLI, Copilot CLI, Antigravity and Kilo Code (root: $To)."
  Write-Host "Start a new session in your harness: Codex lists it under /skills and invokes it as `$prompt-clarifier."
} elseif ($Mode -eq "openclaw") {
  Write-Host "Start a new session in OpenClaw (/new) or run 'openclaw gateway restart': the skill is read from $Dest; invoke /skill prompt-clarifier or /prompt-clarifier."
} else {
  Write-Host "Start a new session in your harness: the skill is read from $Dest."
}
