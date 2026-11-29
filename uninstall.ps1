[CmdletBinding()]
param(
    [ValidateSet("Global", "Project", "Both")]
    [string]$Scope = "Global",

    [ValidateSet("Claude", "Antigravity", "Codex", "All")]
    [string]$Agent = "All",

    [string]$ProjectPath,

    [string]$UserHome = $HOME,

    [switch]$SkipPathUpdate
)

$ErrorActionPreference = "Stop"
$MarkerStart = "<!-- BEGIN SHASHWAT-ENGINEERING-SKILL -->"
$MarkerEnd = "<!-- END SHASHWAT-ENGINEERING-SKILL -->"
$SourceSkill = (Resolve-Path -LiteralPath $PSScriptRoot).Path

. (Join-Path $SourceSkill "adapter-lib.ps1")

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

function Remove-ManagedInstruction([string]$FilePath) {
    if (-not (Test-Path -LiteralPath $FilePath -PathType Leaf)) { return }
    $content = Get-Content -LiteralPath $FilePath -Raw
    $pattern = "(?s)\r?\n?$([regex]::Escape($MarkerStart)).*?$([regex]::Escape($MarkerEnd))\r?\n?"
    if ($content -notmatch $pattern) { return }

    $updated = [regex]::Replace($content, $pattern, "`r`n")
    if ([string]::IsNullOrWhiteSpace($updated)) {
        Remove-Item -LiteralPath $FilePath -Force
        Write-Host "[shashwat-skill] Removed empty instruction file $FilePath" -ForegroundColor Yellow
    } else {
        Set-Content -LiteralPath $FilePath -Value ($updated.Trim() + "`r`n") -Encoding UTF8 -NoNewline
        Write-Host "[shashwat-skill] Removed managed block from $FilePath" -ForegroundColor Yellow
    }
}

function Remove-Skill([string]$Path) {
    if (Test-Path -LiteralPath $Path) {
        Remove-Item -LiteralPath $Path -Recurse -Force
        Write-Host "[shashwat-skill] Removed $Path" -ForegroundColor Yellow
    }
}

function Remove-UserPathEntry([string]$BinDir) {
    $currentUserPath = [Environment]::GetEnvironmentVariable("Path", "User")
    if ([string]::IsNullOrWhiteSpace($currentUserPath)) { return }

    $normalizedTarget = $BinDir.TrimEnd('\')
    $entries = $currentUserPath.Split(';') | Where-Object {
        (-not [string]::IsNullOrWhiteSpace($_)) -and ($_.TrimEnd('\') -ine $normalizedTarget)
    }

    $newPath = $entries -join ';'
    if ($newPath -ne $currentUserPath) {
        [Environment]::SetEnvironmentVariable("Path", $newPath, "User")
        Write-Host "[shashwat-skill] Removed $BinDir from User PATH" -ForegroundColor Yellow
    }
}

$selectedAdapters = @(Get-SkillAdapters -Agent $Agent -AdaptersRoot (Join-Path $SourceSkill "adapters"))

$resolvedProjectPath = $null
if ($Scope -in @("Project", "Both")) {
    $resolvedProjectPath = Resolve-ValidatedProjectPath $ProjectPath
}

if ($Scope -in @("Global", "Both")) {
    $cliRoot = Join-Path $UserHome ".shashwat-skill"
    $globalOwnership = Get-OwnershipFilePath -BaseDir $cliRoot

    foreach ($adapter in $selectedAdapters) {
        Remove-Skill (Join-Path $UserHome $adapter.global_skill_dir)
        Remove-ManagedInstruction (Join-Path $UserHome $adapter.global_instruction_file)
        $remainingGlobal = @(Remove-PathOwner -OwnershipFilePath $globalOwnership -TargetKey "global-cli" -OwnerId $adapter.id)
    }

    $stillOwned = @()
    if (Test-Path -LiteralPath $globalOwnership -PathType Leaf) {
        $manifest = Read-OwnershipManifest -OwnershipFilePath $globalOwnership
        if ($manifest.ContainsKey("global-cli")) {
            $stillOwned = @($manifest["global-cli"])
        }
    }

    if ($stillOwned.Count -eq 0) {
        if (-not $SkipPathUpdate) {
            Remove-UserPathEntry (Join-Path $cliRoot "bin")
        }
        Remove-Skill $cliRoot
    }
    else {
        Write-Host "[shashwat-skill] Preserved shared global CLI/payload (still owned by: $($stillOwned -join ', '))" -ForegroundColor Cyan
    }
}

if ($Scope -in @("Project", "Both")) {
    $projectOwnership = Get-OwnershipFilePath -BaseDir $resolvedProjectPath

    foreach ($adapter in $selectedAdapters) {
        Remove-ManagedInstruction (Join-Path $resolvedProjectPath $adapter.project_instruction_file)

        $remaining = @(Remove-PathOwner -OwnershipFilePath $projectOwnership -TargetKey $adapter.project_skill_dir -OwnerId $adapter.id)
        if ($remaining.Count -eq 0) {
            Remove-Skill (Join-Path $resolvedProjectPath $adapter.project_skill_dir)
        }
        else {
            Write-Host "[shashwat-skill] Preserved shared $($adapter.project_skill_dir) (still owned by: $($remaining -join ', '))" -ForegroundColor Cyan
        }
    }
}

Write-Host "[shashwat-skill] Uninstall completed." -ForegroundColor Green
