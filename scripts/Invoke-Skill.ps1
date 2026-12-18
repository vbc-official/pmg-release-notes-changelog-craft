<#
.SYNOPSIS
PowerShell runner for standalone skill repository pmg-release-notes-changelog-craft.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/pmg-release-notes-changelog-craft'
)

$ErrorActionPreference = 'Stop'
$SkillId = '274'
$SkillSlug = 'pmg-release-notes-changelog-craft'
$RepoUrl = 'https://github.com/vbc-official/pmg-release-notes-changelog-craft.git'

$RequiredInputs = @(
    @{ Field = 'Merged PRs / Shipped Tickets'; Detail = 'List of completed features, improvements, bug fixes, and breaking changes for the release.' },
    @{ Field = 'Target Audience'; Detail = 'End-users/business buyers, developers/integrators, or both (requiring dual outputs).' },
    @{ Field = 'Version & Plan Availability'; Detail = 'Release version (SemVer if applicable), release date, and which pricing tiers or regions receive it.' },
    @{ Field = 'Supporting Assets'; Detail = 'Links to updated docs, API references, screenshots, or short GIFs/videos.' }
)
$Checklist = @(
    'Benefit-led user release notes grouped by theme with tier tags and doc links.',
    'SemVer / Keep-a-Changelog formatted developer changelog (if applicable) with top-level Breaking Changes block.',
    'Internal GTM/Support summary noting any workflow changes or known caveats.',
    'Pre-publish verification confirming all listed items are live in production.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Writing User-Facing Release Notes and Clear Developer Changelogs'
            Category = 'Product Management & Agile'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
