<#
.SYNOPSIS
PowerShell runner for standalone skill repository str-board-meeting-deck-preparation.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/str-board-meeting-deck-preparation'
)

$ErrorActionPreference = 'Stop'
$SkillId = '394'
$SkillSlug = 'str-board-meeting-deck-preparation'
$RepoUrl = 'https://github.com/vbc-official/str-board-meeting-deck-preparation.git'

$RequiredInputs = @(
    @{ Field = 'Quarterly Actuals vs Plan'; Detail = 'ARR, NRR, gross margin, burn, ending cash, and BvA variance vs AOP.' },
    @{ Field = 'Departmental Highlights'; Detail = 'Concise updates from Product/Eng, GTM/Sales, and People/Hiring.' },
    @{ Field = 'Top 2-3 Strategic Topics'; Detail = 'Specific decisions or debates needing board input (e.g., pricing, GTM shift, M&A, raise timing).' },
    @{ Field = 'Governance & Admin Items'; Detail = 'Option grants, 409A updates, prior minutes approval, and closed session items.' }
)
$Checklist = @(
    '1-page Executive Board Pre-Read Memo',
    'Time-boxed 90-minute Board Meeting Agenda',
    '10-12 slide Core Board Deck (KPI Scorecard, BvA, 2-3 Decision Deep Dives)',
    'Governance Consent & Post-Meeting Action Tracker'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Preparing Action-Oriented Board Decks and Pre-Read Memos'
            Category = 'Startup, SaaS & Business Finance'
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
