param(
    [switch]$Force,
    [string[]]$Targets
)

$ErrorActionPreference = 'Stop'
$src = $PSScriptRoot

if (-not $Targets -or $Targets.Count -eq 0) {
    $Targets = @(
        (Join-Path $HOME '.agents\skills\fivem-dev'),
        (Join-Path $HOME '.claude\skills\fivem-dev'),
        (Join-Path $HOME '.codex\skills\fivem-dev')
    )
}

foreach ($target in $Targets) {
    $resolved = $target
    try { $resolved = (Resolve-Path -LiteralPath $target -ErrorAction Stop).Path } catch { }

    if ($resolved -eq (Resolve-Path -LiteralPath $src).Path) {
        Write-Output "skip (this is the source): $target"
        continue
    }

    if ((Test-Path -LiteralPath $target) -and -not $Force) {
        Write-Output "skip (exists, use -Force to overwrite): $target"
        continue
    }

    if (Test-Path -LiteralPath $target) { Remove-Item -LiteralPath $target -Recurse -Force }
    New-Item -ItemType Directory -Force -Path $target | Out-Null

    Get-ChildItem -LiteralPath $src -Force |
        Where-Object { $_.Name -notin @('.git', '.github', 'install.ps1', 'install.sh') } |
        ForEach-Object { Copy-Item -LiteralPath $_.FullName -Destination $target -Recurse -Force }

    Write-Output "installed: $target"
}

Write-Output ''
Write-Output 'Codex has no skill loader. If ~/.codex/AGENTS.md does not already reference the skill, add:'
Write-Output '  When a task involves FiveM resources or Lua files under a FiveM resource folder, read ~/.codex/skills/fivem-dev/SKILL.md before writing code.'
