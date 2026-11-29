Set-StrictMode -Version Latest

function Get-CanonicalSkillVersion {
    param(
        [Parameter(Mandatory = $true)]
        [string]$SkillManifestPath
    )

    if (-not (Test-Path -LiteralPath $SkillManifestPath -PathType Leaf)) {
        throw "Canonical SKILL.md not found at: $SkillManifestPath"
    }

    $raw = Get-Content -LiteralPath $SkillManifestPath -Raw
    if ($raw -notmatch '(?m)^\s*version:\s*"([^"]+)"') {
        throw "Could not read metadata.version from: $SkillManifestPath"
    }
    return $Matches[1]
}

function Read-AdapterMetadata {
    param(
        [Parameter(Mandatory = $true)]
        [string]$AdapterFilePath
    )

    if (-not (Test-Path -LiteralPath $AdapterFilePath -PathType Leaf)) {
        throw "Adapter file not found: $AdapterFilePath"
    }

    $raw = Get-Content -LiteralPath $AdapterFilePath -Raw
    $parsed = $raw | ConvertFrom-Json
    if ($null -eq $parsed) {
        throw "Adapter file is empty or invalid JSON: $AdapterFilePath"
    }

    $meta = @{}
    foreach ($prop in $parsed.PSObject.Properties) {
        $meta[$prop.Name] = [string]$prop.Value
    }

    $requiredKeys = @(
        'id',
        'display_name',
        'project_skill_dir',
        'global_skill_dir',
        'project_instruction_file',
        'global_instruction_file',
        'invocation',
        'discovery_status'
    )
    foreach ($k in $requiredKeys) {
        if (-not $meta.ContainsKey($k) -or [string]::IsNullOrWhiteSpace($meta[$k])) {
            throw "Adapter '$AdapterFilePath' is missing required metadata key: $k"
        }
    }

    return [pscustomobject]$meta
}

function Get-SkillAdapters {
    param(
        [ValidateSet('Codex', 'Claude', 'Antigravity', 'All')]
        [string]$Agent = 'All',

        [Parameter(Mandatory = $true)]
        [string]$AdaptersRoot
    )

    if (-not (Test-Path -LiteralPath $AdaptersRoot -PathType Container)) {
        throw "Adapters directory not found: $AdaptersRoot"
    }

    $requestedIds = if ($Agent -eq 'All') {
        @('codex', 'claude', 'antigravity')
    } else {
        @($Agent.ToLowerInvariant())
    }

    $result = @()
    foreach ($id in $requestedIds) {
        $adapterPath = Join-Path $AdaptersRoot "$id\adapter.json"
        $result += Read-AdapterMetadata -AdapterFilePath $adapterPath
    }
    return $result
}

function Get-OwnershipFilePath {
    param(
        [Parameter(Mandatory = $true)]
        [string]$BaseDir
    )
    return (Join-Path $BaseDir '.shashwat-skill-owners.json')
}

function Read-OwnershipManifest {
    param(
        [Parameter(Mandatory = $true)]
        [string]$OwnershipFilePath
    )

    if (-not (Test-Path -LiteralPath $OwnershipFilePath -PathType Leaf)) {
        return @{}
    }

    $raw = Get-Content -LiteralPath $OwnershipFilePath -Raw
    if ([string]::IsNullOrWhiteSpace($raw)) {
        return @{}
    }

    $parsed = $raw | ConvertFrom-Json
    $map = @{}
    if ($null -ne $parsed) {
        foreach ($prop in $parsed.PSObject.Properties) {
            $map[$prop.Name] = @($prop.Value)
        }
    }
    return $map
}

function Write-OwnershipManifest {
    param(
        [Parameter(Mandatory = $true)]
        [string]$OwnershipFilePath,

        [Parameter(Mandatory = $true)]
        [hashtable]$Manifest
    )

    if ($Manifest.Count -eq 0) {
        if (Test-Path -LiteralPath $OwnershipFilePath -PathType Leaf) {
            Remove-Item -LiteralPath $OwnershipFilePath -Force
        }
        return
    }

    $parent = Split-Path -Parent $OwnershipFilePath
    if (-not (Test-Path -LiteralPath $parent)) {
        New-Item -ItemType Directory -Path $parent -Force | Out-Null
    }

    $json = $Manifest | ConvertTo-Json -Depth 4
    Set-Content -LiteralPath $OwnershipFilePath -Value ($json + "`r`n") -Encoding UTF8 -NoNewline
}

function Add-PathOwner {
    param(
        [Parameter(Mandatory = $true)]
        [string]$OwnershipFilePath,

        [Parameter(Mandatory = $true)]
        [string]$TargetKey,

        [Parameter(Mandatory = $true)]
        [string]$OwnerId
    )

    $manifest = Read-OwnershipManifest -OwnershipFilePath $OwnershipFilePath
    $owners = @()
    if ($manifest.ContainsKey($TargetKey) -and $null -ne $manifest[$TargetKey]) {
        foreach ($item in @($manifest[$TargetKey])) {
            if (-not [string]::IsNullOrWhiteSpace([string]$item)) {
                $owners += [string]$item
            }
        }
    }
    if ($owners -notcontains $OwnerId) {
        $owners += $OwnerId
    }
    [string[]]$sorted = @($owners | Sort-Object -Unique)
    $manifest[$TargetKey] = $sorted
    Write-OwnershipManifest -OwnershipFilePath $OwnershipFilePath -Manifest $manifest
}

function Remove-PathOwner {
    param(
        [Parameter(Mandatory = $true)]
        [string]$OwnershipFilePath,

        [Parameter(Mandatory = $true)]
        [string]$TargetKey,

        [Parameter(Mandatory = $true)]
        [string]$OwnerId
    )

    $manifest = Read-OwnershipManifest -OwnershipFilePath $OwnershipFilePath
    if (-not $manifest.ContainsKey($TargetKey)) {
        return @()
    }

    $remaining = @($manifest[$TargetKey] | Where-Object { $_ -ne $OwnerId })
    if ($remaining.Count -eq 0) {
        $manifest.Remove($TargetKey)
    } else {
        $manifest[$TargetKey] = $remaining
    }

    Write-OwnershipManifest -OwnershipFilePath $OwnershipFilePath -Manifest $manifest
    return $remaining
}
