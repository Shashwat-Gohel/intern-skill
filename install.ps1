[CmdletBinding()]
param(
    [ValidateSet("Global", "Project", "Both")]
    [string]$Scope = "Global",

    [ValidateSet("Claude", "Antigravity", "Codex", "All")]
    [string]$Agent = "All",

    [string]$ProjectPath,

    [switch]$Force,

    [string]$UserHome = $HOME,

    [switch]$SkipPathUpdate
)

$ErrorActionPreference = "Stop"
$SkillName = "shashwat-engineering-skill"
$MarkerStart = "<!-- BEGIN SHASHWAT-ENGINEERING-SKILL -->"
$MarkerEnd = "<!-- END SHASHWAT-ENGINEERING-SKILL -->"
$SourceSkill = (Resolve-Path -LiteralPath $PSScriptRoot).Path

. (Join-Path $SourceSkill "adapter-lib.ps1")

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
    $sourceManifest = Join-Path $SourceSkill "SKILL.md"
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

        # Stage the canonical skill payload first so a copy failure never breaks an existing install.
        Copy-Item -LiteralPath $sourceManifest -Destination $staging -Force
        foreach ($folder in @("references", "scripts", "assets", "examples")) {
            $from = Join-Path $SourceSkill $folder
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
    $cliScript = Join-Path $SourceSkill "intern-skill.ps1"
    if (-not (Test-Path -LiteralPath $cliScript -PathType Leaf)) {
        throw "intern-skill.ps1 not found at: $cliScript"
    }

    $cliRoot = Join-Path $TargetHome ".shashwat-skill"
    $payloadDir = Join-Path $cliRoot "payload"
    $binDir = Join-Path $cliRoot "bin"

    Install-SkillCopy $payloadDir
    Copy-Item -LiteralPath (Join-Path $SourceSkill "install.ps1") -Destination (Join-Path $payloadDir "install.ps1") -Force
    Copy-Item -LiteralPath (Join-Path $SourceSkill "adapter-lib.ps1") -Destination (Join-Path $payloadDir "adapter-lib.ps1") -Force
    Copy-Item -LiteralPath (Join-Path $SourceSkill "adapters") -Destination $payloadDir -Recurse -Force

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

function Install-Global([string]$TargetHome, [object[]]$SelectedAdapters) {
    $cliRoot = Join-Path $TargetHome ".shashwat-skill"
    $globalOwnership = Get-OwnershipFilePath -BaseDir $cliRoot

    foreach ($adapter in $SelectedAdapters) {
        $skillDest = Join-Path $TargetHome $adapter.global_skill_dir
        $instDest = Join-Path $TargetHome $adapter.global_instruction_file

        Install-SkillCopy $skillDest
        Add-ManagedInstruction $instDest (Join-Path $skillDest "SKILL.md") $adapter.display_name
        Add-PathOwner -OwnershipFilePath $globalOwnership -TargetKey "global-cli" -OwnerId $adapter.id
    }

    $sourceCli = Join-Path $SourceSkill "intern-skill.ps1"
    if (Test-Path -LiteralPath $sourceCli -PathType Leaf) {
        Install-CliCommand $TargetHome
    }
}

function Install-Project([string]$ResolvedProject, [object[]]$SelectedAdapters) {
    $projectOwnership = Get-OwnershipFilePath -BaseDir $ResolvedProject

    foreach ($adapter in $SelectedAdapters) {
        $skillDest = Join-Path $ResolvedProject $adapter.project_skill_dir
        $instDest = Join-Path $ResolvedProject $adapter.project_instruction_file
        $relSkillManifest = Join-Path $adapter.project_skill_dir "SKILL.md"

        Install-SkillCopy $skillDest
        Add-ManagedInstruction $instDest $relSkillManifest $adapter.display_name
        Add-PathOwner -OwnershipFilePath $projectOwnership -TargetKey $adapter.project_skill_dir -OwnerId $adapter.id
    }
}

# Validate all inputs before making any filesystem changes.
$selectedAdapters = @(Get-SkillAdapters -Agent $Agent -AdaptersRoot (Join-Path $SourceSkill "adapters"))
$skillVersion = Get-CanonicalSkillVersion -SkillManifestPath (Join-Path $SourceSkill "SKILL.md")

$resolvedProjectPath = $null
if ($Scope -in @("Project", "Both")) {
    $resolvedProjectPath = Resolve-ValidatedProjectPath $ProjectPath
}

Write-Status "Starting installation (version: $skillVersion, scope: $Scope, agent: $Agent)"

if ($Scope -in @("Global", "Both")) {
    Install-Global $UserHome $selectedAdapters
}

if ($Scope -in @("Project", "Both")) {
    Install-Project $resolvedProjectPath $selectedAdapters
}

Write-Status "Installation completed."
Write-Host "Restart or reload your coding agent (and open a new terminal to use 'intern-skill')." -ForegroundColor Green
