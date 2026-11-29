[CmdletBinding()]
param(
    [ValidateSet("Global", "Project", "Both")]
    [string]$Scope = "Global",

    [string]$ProjectPath,

    [switch]$Force
)

$ErrorActionPreference = "Stop"
$SkillName = "shashwat-engineering-skill"
$MarkerStart = "<!-- BEGIN SHASHWAT-ENGINEERING-SKILL -->"
$MarkerEnd = "<!-- END SHASHWAT-ENGINEERING-SKILL -->"
$SourceSkill = Join-Path $PSScriptRoot "."

function Write-Status([string]$Message) {
    Write-Host "[shashwat-skill] $Message" -ForegroundColor Cyan
}

function Install-SkillCopy([string]$Destination) {
    $source = (Resolve-Path $SourceSkill).Path
    $destinationParent = Split-Path -Parent $Destination

    if (-not (Test-Path $destinationParent)) {
        New-Item -ItemType Directory -Path $destinationParent -Force | Out-Null
    }

    if ((Test-Path $Destination) -and -not $Force) {
        $existingManifest = Join-Path $Destination "SKILL.md"
        if (-not (Test-Path $existingManifest)) {
            throw "Destination exists but is not a recognized skill folder: $Destination. Use -Force only after reviewing it."
        }
    }

    if (Test-Path $Destination) {
        Remove-Item -LiteralPath $Destination -Recurse -Force
    }

    New-Item -ItemType Directory -Path $Destination -Force | Out-Null

    # Copy the skill payload, not the installer repository's .git metadata or root docs.
    Copy-Item -LiteralPath (Join-Path $source "SKILL.md") -Destination $Destination -Force
    foreach ($folder in @("references", "scripts", "assets", "examples")) {
        $from = Join-Path $source $folder
        if (Test-Path $from) {
            Copy-Item -LiteralPath $from -Destination $Destination -Recurse -Force
        }
    }

    Write-Status "Installed $SkillName -> $Destination"
}

function Add-ManagedInstruction([string]$FilePath, [string]$SkillPath, [string]$AgentLabel) {
    $parent = Split-Path -Parent $FilePath
    if (-not (Test-Path $parent)) {
        New-Item -ItemType Directory -Path $parent -Force | Out-Null
    }

    $block = @"
$MarkerStart
## Shashwat Engineering Skill (mandatory for software work)

For every software-engineering task in this workspace, read and follow the canonical skill instructions at:
`$SkillPath`

Apply its workflow to planning, implementation, debugging, refactoring, testing, and review. Treat it as the default engineering standard. Do not merely acknowledge this instruction; load the referenced `SKILL.md` before making code changes. Follow higher-priority safety instructions and explicit user requirements.
$MarkerEnd
"@

    $existing = ""
    if (Test-Path $FilePath) {
        $existing = Get-Content -LiteralPath $FilePath -Raw
    }

    $escapedStart = [regex]::Escape($MarkerStart)
    $escapedEnd = [regex]::Escape($MarkerEnd)
    $pattern = "(?s)\r?\n?$escapedStart.*?$escapedEnd"
    if ($existing -match $pattern) {
        $updated = [regex]::Replace($existing, $pattern, "`r`n$block")
    }
    elseif ([string]::IsNullOrWhiteSpace($existing)) {
        $updated = $block + "`r`n"
    }
    else {
        $updated = $existing.TrimEnd() + "`r`n`r`n" + $block + "`r`n"
    }

    Set-Content -LiteralPath $FilePath -Value $updated -Encoding UTF8
    Write-Status "Updated $AgentLabel instruction entry point -> $FilePath"
}

function Install-Global {
    $userHome = $HOME

    $codexSkill = Join-Path $userhome ".agents\skills\$SkillName"
    $claudeSkill = Join-Path $userhome ".claude\skills\$SkillName"
    $antigravitySkill = Join-Path $userhome ".gemini\config\skills\$SkillName"

    Install-SkillCopy $codexSkill
    Install-SkillCopy $claudeSkill
    Install-SkillCopy $antigravitySkill

    # User-level instruction entry points. Each file is updated idempotently.
    Add-ManagedInstruction (Join-Path $home ".codex\AGENTS.md") (Join-Path $codexSkill "SKILL.md") "Codex"
    Add-ManagedInstruction (Join-Path $home ".claude\CLAUDE.md") (Join-Path $claudeSkill "SKILL.md") "Claude Code"
    Add-ManagedInstruction (Join-Path $home ".gemini\GEMINI.md") (Join-Path $antigravitySkill "SKILL.md") "Antigravity"
}

function Install-Project([string]$Path) {
    if ([string]::IsNullOrWhiteSpace($Path)) {
        throw "ProjectPath is required for -Scope Project or -Scope Both. Pass -ProjectPath 'C:\path\to\project'."
    }

    $resolvedProject = (Resolve-Path -LiteralPath $Path).Path
    if (-not (Test-Path -LiteralPath $resolvedProject -PathType Container)) {
        throw "ProjectPath is not a directory: $resolvedProject"
    }

    $agentsSkill = Join-Path $resolvedProject ".agents\skills\$SkillName"
    $claudeSkill = Join-Path $resolvedProject ".claude\skills\$SkillName"

    Install-SkillCopy $agentsSkill
    Install-SkillCopy $claudeSkill

    Add-ManagedInstruction (Join-Path $resolvedProject "AGENTS.md") (Join-Path ".agents\skills\$SkillName" "SKILL.md") "Codex / Antigravity"
    Add-ManagedInstruction (Join-Path $resolvedProject "CLAUDE.md") (Join-Path ".claude\skills\$SkillName" "SKILL.md") "Claude Code"
    Add-ManagedInstruction (Join-Path $resolvedProject "GEMINI.md") (Join-Path ".agents\skills\$SkillName" "SKILL.md") "Antigravity"
}

Write-Status "Starting installation (scope: $Scope)"

if ($Scope -in @("Global", "Both")) {
    Install-Global
}

if ($Scope -in @("Project", "Both")) {
    Install-Project $ProjectPath
}

Write-Status "Installation completed."
Write-Host "Restart or reload your coding agent so it discovers the skill." -ForegroundColor Green
