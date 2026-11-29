[CmdletBinding()]
param(
    [ValidateSet("Global", "Project", "Both")]
    [string]$Scope = "Global",

    [string]$ProjectPath,

    [string]$UserHome = $HOME,

    [switch]$SkipPathUpdate
)

$ErrorActionPreference = "Stop"
$SkillName = "shashwat-engineering-skill"
$MarkerStart = "<!-- BEGIN SHASHWAT-ENGINEERING-SKILL -->"
$MarkerEnd = "<!-- END SHASHWAT-ENGINEERING-SKILL -->"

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

$resolvedProjectPath = $null
if ($Scope -in @("Project", "Both")) {
    $resolvedProjectPath = Resolve-ValidatedProjectPath $ProjectPath
}

if ($Scope -in @("Global", "Both")) {
    Remove-Skill (Join-Path $UserHome ".agents\skills\$SkillName")
    Remove-Skill (Join-Path $UserHome ".claude\skills\$SkillName")
    Remove-Skill (Join-Path $UserHome ".gemini\config\skills\$SkillName")
    Remove-ManagedInstruction (Join-Path $UserHome ".codex\AGENTS.md")
    Remove-ManagedInstruction (Join-Path $UserHome ".claude\CLAUDE.md")
    Remove-ManagedInstruction (Join-Path $UserHome ".gemini\GEMINI.md")

    $cliRoot = Join-Path $UserHome ".shashwat-skill"
    if (-not $SkipPathUpdate) {
        Remove-UserPathEntry (Join-Path $cliRoot "bin")
    }
    Remove-Skill $cliRoot
}

if ($Scope -in @("Project", "Both")) {
    Remove-Skill (Join-Path $resolvedProjectPath ".agents\skills\$SkillName")
    Remove-Skill (Join-Path $resolvedProjectPath ".claude\skills\$SkillName")
    Remove-ManagedInstruction (Join-Path $resolvedProjectPath "AGENTS.md")
    Remove-ManagedInstruction (Join-Path $resolvedProjectPath "CLAUDE.md")
    Remove-ManagedInstruction (Join-Path $resolvedProjectPath "GEMINI.md")
}

Write-Host "[shashwat-skill] Uninstall completed." -ForegroundColor Green
