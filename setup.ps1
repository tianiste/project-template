<#
Turns a fresh copy of this template into a project (Windows). Same steps as setup.sh.

  .\setup.ps1 -Name "My Project"                      # repo name defaults to the folder name
  .\setup.ps1 -Name "My Project" -Repo my-project -Build "npm run build"

  - fills {{PROJECT_NAME}} and {{BUILD_COMMAND}} in AGENTS.md and PROGRESS.md
  - replaces the README with a one-line project README
  - git-ignores and untracks the local working notes: AGENTS.md, CLAUDE.md, PROGRESS.md, .claude/
  - points origin at the new repo if it still points at the template
  - deletes both setup scripts
#>
param(
    [Parameter(Mandatory = $true)][string]$Name,
    [string]$Repo = '',
    [string]$Build = ''
)
$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot
if ($Repo -eq '') { $Repo = Split-Path -Leaf $root }
$utf8 = New-Object System.Text.UTF8Encoding($false)

function Write-Utf8([string]$path, [string]$text) {
    [System.IO.File]::WriteAllText($path, $text, $utf8)
}

foreach ($file in 'AGENTS.md', 'PROGRESS.md') {
    $path = Join-Path $root $file
    $text = [System.IO.File]::ReadAllText($path, $utf8).Replace('{{PROJECT_NAME}}', $Name)
    if ($Build -ne '') { $text = $text.Replace('{{BUILD_COMMAND}}', $Build) }
    Write-Utf8 $path $text
}

Write-Utf8 (Join-Path $root 'README.md') "# $Name`n"

$ignore = Join-Path $root '.gitignore'
$existing = ''
if (Test-Path $ignore) { $existing = [System.IO.File]::ReadAllText($ignore, $utf8) }
if ($existing -notmatch '(?m)^AGENTS\.md\r?$') {
    $block = "`n# Local agent working notes (never committed)`nAGENTS.md`nCLAUDE.md`nPROGRESS.md`n.claude/`n"
    Write-Utf8 $ignore ($existing.TrimEnd() + "`n" + $block)
}

if (Test-Path (Join-Path $root '.git')) {
    Push-Location $root
    try {
        git rm -r --cached --quiet --ignore-unmatch AGENTS.md CLAUDE.md PROGRESS.md .claude setup.ps1 setup.sh | Out-Null
        if (@(git remote) -contains 'origin') {
            $url = git remote get-url origin
            if ($url -match '^(.*/)project-template(\.git)?$') {
                git remote set-url origin "$($Matches[1])$Repo.git"
                Write-Host "origin is now $(git remote get-url origin). Create that repo if it doesn't exist yet."
            }
        }
    } finally { Pop-Location }
}

Write-Host "Set up '$Name'. Commit the changes, then start an agent: it fills the remaining placeholders in AGENTS.md."
Remove-Item -LiteralPath (Join-Path $root 'setup.sh') -Force -ErrorAction SilentlyContinue
Remove-Item -LiteralPath $PSCommandPath -Force
