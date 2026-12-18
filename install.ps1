$Source = "$PSScriptRoot\AGENTS.md"

$Targets = @(
    "$HOME\.claude\CLAUDE.md",
    "$HOME\.gemini\GEMINI.md",
    "$HOME\.codex\AGENTS.md"
)

foreach ($Target in $Targets) {
    $Dir = Split-Path $Target
    if (!(Test-Path $Dir)) { New-Item -ItemType Directory -Path $Dir -Force | Out-Null }
    if (Test-Path $Target) { Remove-Item $Target -Force }
    New-Item -ItemType SymbolicLink -Path $Target -Target $Source | Out-Null
    Write-Host "Linked: $Target -> $Source" -ForegroundColor Green
}
