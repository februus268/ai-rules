$ErrorActionPreference = 'Stop'

$Source = Join-Path $PSScriptRoot 'AGENTS.md'
if (!(Test-Path -LiteralPath $Source -PathType Leaf)) {
    throw "Rule source does not exist: $Source"
}

$Targets = @(
    "$HOME\.claude\CLAUDE.md",
    "$HOME\.gemini\GEMINI.md",
    "$HOME\.codex\AGENTS.md"
)

foreach ($Target in $Targets) {
    [System.IO.Directory]::CreateDirectory((Split-Path -LiteralPath $Target)) | Out-Null
    $Existing = Get-Item -LiteralPath $Target -Force -ErrorAction SilentlyContinue

    if ($Existing.LinkType -eq 'SymbolicLink' -and $Existing.Target -eq $Source) {
        Write-Host "Already linked: $Target -> $Source"
        continue
    }

    $Backup = $null
    if ($Existing) {
        if ($Existing.PSIsContainer) {
            throw "Rule path is a directory: $Target"
        }

        $Backup = "$Target.backup.$([guid]::NewGuid().ToString('N'))"
        Move-Item -LiteralPath $Target -Destination $Backup
        Write-Host "Backed up: $Target -> $Backup"
    }

    try {
        New-Item -ItemType SymbolicLink -Path $Target -Target $Source | Out-Null
    } catch {
        if ($Backup -and !(Get-Item -LiteralPath $Target -Force -ErrorAction SilentlyContinue)) {
            try {
                Move-Item -LiteralPath $Backup -Destination $Target
                Write-Host "Restored: $Target"
            } catch {
                Write-Warning "Could not restore $Target. The backup is at $Backup."
            }
        }
        throw
    }

    Write-Host "Linked: $Target -> $Source" -ForegroundColor Green
}
