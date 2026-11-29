[CmdletBinding()]
param(
    [string]$ProjectPath,

    [switch]$Force
)

$ErrorActionPreference = "Stop"

$PayloadDir = Join-Path (Split-Path -Parent $PSScriptRoot) "payload"
$InstallerPath = Join-Path $PayloadDir "install.ps1"
$RequiredFiles = @(
    "SKILL.md",
    "references\workflow-checklist.md",
    "references\compatibility.md",
    "references\decision-and-architecture.md",
    "references\security-review.md",
    "references\ci-cd-standards.md"
)

function Resolve-ProjectRoot([string]$ExplicitPath) {
    if (-not [string]::IsNullOrWhiteSpace($ExplicitPath)) {
        if (-not (Test-Path -LiteralPath $ExplicitPath)) {
            throw "ProjectPath does not exist: $ExplicitPath"
        }
        $resolved = (Resolve-Path -LiteralPath $ExplicitPath).Path
        if (-not (Test-Path -LiteralPath $resolved -PathType Container)) {
            throw "ProjectPath is not a directory: $resolved"
        }
        return $resolved
    }

    $current = (Get-Location).Path
    $cursor = $current
    while (-not [string]::IsNullOrWhiteSpace($cursor)) {
        if (Test-Path -LiteralPath (Join-Path $cursor ".git")) {
            return $cursor
        }
        $parent = Split-Path -Parent $cursor
        if ($parent -eq $cursor) { break }
        $cursor = $parent
    }

    return $current
}

if (-not (Test-Path -LiteralPath $PayloadDir -PathType Container) -or -not (Test-Path -LiteralPath $InstallerPath -PathType Leaf)) {
    throw "Global shashwat-engineering-skill installation not found at '$PayloadDir'. Re-run install.ps1 -Scope Global."
}

$missing = @()
foreach ($rel in $RequiredFiles) {
    if (-not (Test-Path -LiteralPath (Join-Path $PayloadDir $rel) -PathType Leaf)) {
        $missing += $rel
    }
}
if ($missing.Count -gt 0) {
    throw "Global skill installation is incomplete (missing: $($missing -join ', ')). Re-run install.ps1 -Scope Global."
}

$targetRoot = Resolve-ProjectRoot $ProjectPath
Write-Host "[intern-skill] Activating shashwat-engineering-skill in project: $targetRoot" -ForegroundColor Cyan

$installArgs = @{
    Scope       = "Project"
    ProjectPath = $targetRoot
}
if ($Force) {
    $installArgs.Force = $true
}

& $InstallerPath @installArgs
