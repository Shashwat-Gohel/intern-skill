[CmdletBinding()]
param(
    [ValidateSet("Global", "Project", "Both")]
    [string]$Scope = "Global",

    [string]$ProjectPath,

    [switch]$Force,

    [string]$UserHome = $HOME,

    [switch]$SkipPathUpdate
)

$ErrorActionPreference = "Stop"
$SkillName = "shashwat-engineering-skill"
$MarkerStart = "<!-- BEGIN SHASHWAT-ENGINEERING-SKILL -->"
$MarkerEnd = "<!-- END SHASHWAT-ENGINEERING-SKILL -->"
$SourceSkill = Join-Path $PSScriptRoot "."

function Write-Status([string]$Message) {
    Write-Host "[shashwat-skill] $Message" -ForegroundColor Cyan
}

function Resolve-ValidatedProjectPath([string]$Path) {
    if ([string]::IsNullOrWhiteSpace($Path)) {
        throw "ProjectPath is required for -Scope Project or -Scope Both. Pass -ProjectPath 'C:\path\to\project'."
    }

    if (-not (Test-Path -LiteralPath $Path)) {
        throw "ProjectPath does not exist: $Path"
    }

    $resolvedProject = (Resolve-Path -LiteralPath $Path).Path
    if (-not (Test-Path -LiteralPath $resolvedProject -PathType Container)) {
        throw "ProjectPath is not a directory: $resolvedProject"
    }

    return $resolvedProject
}

function Install-SkillCopy([string]$Destination) {
    $source = (Resolve-Path -LiteralPath $SourceSkill).Path
    $sourceManifest = Join-Path $source "SKILL.md"
    if (-not (Test-Path -LiteralPath $sourceManifest -PathType Leaf)) {
        throw "Source SKILL.md not found at: $sourceManifest"
    }

    $destinationParent = Split-Path -Parent $Destination
    if (-not (Test-Path -LiteralPath $destinationParent)) {
        New-Item -ItemType Directory -Path $destinationParent -Force | Out-Null
    }

    if ((Test-Path -LiteralPath $Destination) -and -not $Force) {
        $existingManifest = Join-Path $Destination "SKILL.md"
        if (-not (Test-Path -LiteralPath $existingManifest -PathType Leaf)) {
            throw "Destination exists but is not a recognized skill folder: $Destination. Use -Force only after reviewing it."
        }
    }

    $staging = "$Destination.tmp-$PID"
    $backup = "$Destination.bak-$PID"

    if (Test-Path -LiteralPath $staging) {
        Remove-Item -LiteralPath $staging -Recurse -Force
    }
    if (Test-Path -LiteralPath $backup) {
        Remove-Item -LiteralPath $backup -Recurse -Force
    }

    try {
        New-Item -ItemType Directory -Path $staging -Force | Out-Null

        # Stage the skill payload first so a copy failure never breaks an existing install.
        Copy-Item -LiteralPath $sourceManifest -Destination $staging -Force
        foreach ($folder in @("references", "scripts", "assets", "examples")) {
            $from = Join-Path $source $folder
            if (Test-Path -LiteralPath $from) {
                Copy-Item -LiteralPath $from -Destination $staging -Recurse -Force
            }
        }

        if (-not (Test-Path -LiteralPath (Join-Path $staging "SKILL.md") -PathType Leaf)) {
            throw "Verification failed: SKILL.md missing in staged install."
        }

        if (Test-Path -LiteralPath $Destination) {
            Move-Item -LiteralPath $Destination -Destination $backup -Force
        }

        Move-Item -LiteralPath $staging -Destination $Destination -Force

        if (Test-Path -LiteralPath $backup) {
            Remove-Item -LiteralPath $backup -Recurse -Force
        }
    }
    catch {
        if (Test-Path -LiteralPath $staging) {
            Remove-Item -LiteralPath $staging -Recurse -Force -ErrorAction SilentlyContinue
        }
        if ((Test-Path -LiteralPath $backup) -and -not (Test-Path -LiteralPath $Destination)) {
            Move-Item -LiteralPath $backup -Destination $Destination -Force -ErrorAction SilentlyContinue
        }
        throw
    }

    Write-Status "Installed $SkillName -> $Destination"
}

function Add-ManagedInstruction([string]$FilePath, [string]$SkillPath, [string]$AgentLabel) {
    $parent = Split-Path -Parent $FilePath
    if (-not (Test-Path -LiteralPath $parent)) {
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
    if (Test-Path -LiteralPath $FilePath) {
        $existing = Get-Content -LiteralPath $FilePath -Raw
    }

    $escapedStart = [regex]::Escape($MarkerStart)
    $escapedEnd = [regex]::Escape($MarkerEnd)
    $pattern = "(?s)$escapedStart.*?$escapedEnd"
    if ($existing -match $pattern) {
        $evaluator = [System.Text.RegularExpressions.MatchEvaluator]{ param($m) $block }
        $updated = [regex]::Replace($existing, $pattern, $evaluator)
    }
    elseif ([string]::IsNullOrWhiteSpace($existing)) {
        $updated = $block + "`r`n"
    }
    else {
        $updated = $existing.TrimEnd() + "`r`n`r`n" + $block + "`r`n"
    }

    Set-Content -LiteralPath $FilePath -Value $updated -Encoding UTF8 -NoNewline
    Write-Status "Updated $AgentLabel instruction entry point -> $FilePath"
}

function Add-UserPathEntry([string]$BinDir) {
    $currentUserPath = [Environment]::GetEnvironmentVariable("Path", "User")
    $entries = @()
    if (-not [string]::IsNullOrWhiteSpace($currentUserPath)) {
        $entries = $currentUserPath.Split(';') | Where-Object { -not [string]::IsNullOrWhiteSpace($_) }
    }

    $normalizedTarget = $BinDir.TrimEnd('\')
    $alreadyPresent = $false
    foreach ($entry in $entries) {
        if ($entry.TrimEnd('\') -ieq $normalizedTarget) {
            $alreadyPresent = $true
            break
        }
    }

    if (-not $alreadyPresent) {
        $newPath = if ($entries.Count -gt 0) { ($entries + $BinDir) -join ';' } else { $BinDir }
        [Environment]::SetEnvironmentVariable("Path", $newPath, "User")
        Write-Status "Added $BinDir to User PATH"
    }
    else {
        Write-Status "User PATH already contains $BinDir"
    }

    if ($env:Path -notmatch [regex]::Escape($normalizedTarget)) {
        $env:Path = "$BinDir;$env:Path"
    }
}

function Install-CliCommand([string]$TargetHome) {
    $source = (Resolve-Path -LiteralPath $SourceSkill).Path
    $cliScript = Join-Path $source "intern-skill.ps1"
    if (-not (Test-Path -LiteralPath $cliScript -PathType Leaf)) {
        throw "intern-skill.ps1 not found at: $cliScript"
    }

    $cliRoot = Join-Path $TargetHome ".shashwat-skill"
    $payloadDir = Join-Path $cliRoot "payload"
    $binDir = Join-Path $cliRoot "bin"

    Install-SkillCopy $payloadDir
    Copy-Item -LiteralPath (Join-Path $source "install.ps1") -Destination (Join-Path $payloadDir "install.ps1") -Force

    if (-not (Test-Path -LiteralPath $binDir)) {
        New-Item -ItemType Directory -Path $binDir -Force | Out-Null
    }

    Copy-Item -LiteralPath $cliScript -Destination (Join-Path $binDir "intern-skill.ps1") -Force

    $cmdWrapper = "@echo off`r`npowershell.exe -NoProfile -ExecutionPolicy Bypass -File `"%~dp0intern-skill.ps1`" %*`r`nexit /b %ERRORLEVEL%`r`n"
    Set-Content -LiteralPath (Join-Path $binDir "intern-skill.cmd") -Value $cmdWrapper -Encoding ASCII -NoNewline

    Write-Status "Installed intern-skill command -> $binDir"

    if (-not $SkipPathUpdate) {
        Add-UserPathEntry $binDir
    }
}

function Install-Global([string]$TargetHome) {
    $codexSkill = Join-Path $TargetHome ".agents\skills\$SkillName"
    $claudeSkill = Join-Path $TargetHome ".claude\skills\$SkillName"
    $antigravitySkill = Join-Path $TargetHome ".gemini\config\skills\$SkillName"

    Install-SkillCopy $codexSkill
    Install-SkillCopy $claudeSkill
    Install-SkillCopy $antigravitySkill

    # User-level instruction entry points. Each file is updated idempotently.
    Add-ManagedInstruction (Join-Path $TargetHome ".codex\AGENTS.md") (Join-Path $codexSkill "SKILL.md") "Codex"
    Add-ManagedInstruction (Join-Path $TargetHome ".claude\CLAUDE.md") (Join-Path $claudeSkill "SKILL.md") "Claude Code"
    Add-ManagedInstruction (Join-Path $TargetHome ".gemini\GEMINI.md") (Join-Path $antigravitySkill "SKILL.md") "Antigravity"

    $sourceCli = Join-Path (Resolve-Path -LiteralPath $SourceSkill).Path "intern-skill.ps1"
    if (Test-Path -LiteralPath $sourceCli -PathType Leaf) {
        Install-CliCommand $TargetHome
    }
}

function Install-Project([string]$ResolvedProject) {
    $agentsSkill = Join-Path $ResolvedProject ".agents\skills\$SkillName"
    $claudeSkill = Join-Path $ResolvedProject ".claude\skills\$SkillName"

    Install-SkillCopy $agentsSkill
    Install-SkillCopy $claudeSkill

    Add-ManagedInstruction (Join-Path $ResolvedProject "AGENTS.md") (Join-Path ".agents\skills\$SkillName" "SKILL.md") "Codex / Antigravity"
    Add-ManagedInstruction (Join-Path $ResolvedProject "CLAUDE.md") (Join-Path ".claude\skills\$SkillName" "SKILL.md") "Claude Code"
    Add-ManagedInstruction (Join-Path $ResolvedProject "GEMINI.md") (Join-Path ".agents\skills\$SkillName" "SKILL.md") "Antigravity"
}

$resolvedProjectPath = $null
if ($Scope -in @("Project", "Both")) {
    $resolvedProjectPath = Resolve-ValidatedProjectPath $ProjectPath
}

Write-Status "Starting installation (scope: $Scope)"

if ($Scope -in @("Global", "Both")) {
    Install-Global $UserHome
}

if ($Scope -in @("Project", "Both")) {
    Install-Project $resolvedProjectPath
}

Write-Status "Installation completed."
Write-Host "Restart or reload your coding agent (and open a new terminal to use 'intern-skill')." -ForegroundColor Green
