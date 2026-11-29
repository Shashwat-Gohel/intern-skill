[CmdletBinding()]
param(
    [ValidateSet("Global", "Project", "Both")]
    [string]$Scope = "Global",
    [string]$ProjectPath
)

$ErrorActionPreference = "Stop"
$SkillName = "shashwat-engineering-skill"
$MarkerStart = "<!-- BEGIN SHASHWAT-ENGINEERING-SKILL -->"
$MarkerEnd = "<!-- END SHASHWAT-ENGINEERING-SKILL -->"

function Remove-ManagedInstruction([string]$FilePath) {
    if (-not (Test-Path -LiteralPath $FilePath)) { return }
    $content = Get-Content -LiteralPath $FilePath -Raw
    $pattern = "(?s)\r?\n?$([regex]::Escape($MarkerStart)).*?$([regex]::Escape($MarkerEnd))"
    $updated = [regex]::Replace($content, $pattern, "")
    if ([string]::IsNullOrWhiteSpace($updated)) {
        Remove-Item -LiteralPath $FilePath -Force
    } else {
        Set-Content -LiteralPath $FilePath -Value $updated.TrimEnd() -Encoding UTF8
    }
}

function Remove-Skill([string]$Path) {
    if (Test-Path -LiteralPath $Path) {
        Remove-Item -LiteralPath $Path -Recurse -Force
        Write-Host "[shashwat-skill] Removed $Path" -ForegroundColor Yellow
    }
}

if ($Scope -in @("Global", "Both")) {
    $home = $HOME
    Remove-Skill (Join-Path $home ".agents\skills\$SkillName")
    Remove-Skill (Join-Path $home ".claude\skills\$SkillName")
    Remove-Skill (Join-Path $home ".gemini\config\skills\$SkillName")
    Remove-ManagedInstruction (Join-Path $home ".codex\AGENTS.md")
    Remove-ManagedInstruction (Join-Path $home ".claude\CLAUDE.md")
    Remove-ManagedInstruction (Join-Path $home ".gemini\GEMINI.md")
}

if ($Scope -in @("Project", "Both")) {
    if ([string]::IsNullOrWhiteSpace($ProjectPath)) {
        throw "ProjectPath is required for -Scope Project or -Scope Both."
    }
    $project = (Resolve-Path -LiteralPath $ProjectPath).Path
    Remove-Skill (Join-Path $project ".agents\skills\$SkillName")
    Remove-Skill (Join-Path $project ".claude\skills\$SkillName")
    Remove-ManagedInstruction (Join-Path $project "AGENTS.md")
    Remove-ManagedInstruction (Join-Path $project "CLAUDE.md")
    Remove-ManagedInstruction (Join-Path $project "GEMINI.md")
}

Write-Host "[shashwat-skill] Uninstall completed." -ForegroundColor Green
