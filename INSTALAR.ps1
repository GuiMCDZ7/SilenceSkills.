[CmdletBinding()]
param([string]$Root, [switch]$DryRun)
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version 2.0

function Get-Sha256([string]$Path) {
    $stream = [IO.File]::OpenRead($Path)
    $algorithm = [Security.Cryptography.SHA256]::Create()
    try { return ([BitConverter]::ToString($algorithm.ComputeHash($stream))).Replace('-','').ToLowerInvariant() }
    finally { $stream.Dispose(); $algorithm.Dispose() }
}

function Assert-PlainPath([string]$Path) {
    $part = [IO.Path]::GetFullPath($Path)
    while ($part) {
        if (Test-Path -LiteralPath $part) {
            $item = Get-Item -LiteralPath $part -Force
            if ($item.Attributes -band [IO.FileAttributes]::ReparsePoint) { throw "Linked path refused: $part" }
        }
        $parent = [IO.Directory]::GetParent($part)
        if ($null -eq $parent) { break }
        $part = $parent.FullName
    }
}
function Get-TreeHash([string]$Path) {
    Assert-PlainPath $Path
    if (!(Test-Path -LiteralPath $Path -PathType Container)) { return 'NOT-A-DIRECTORY' }
    $base = [IO.Path]::GetFullPath($Path).TrimEnd('\')
    $queue = New-Object 'System.Collections.Generic.Queue[string]'
    $lines = New-Object 'System.Collections.Generic.List[string]'
    $queue.Enqueue($base)
    while ($queue.Count -gt 0) {
        $dir = $queue.Dequeue()
        foreach ($item in @(Get-ChildItem -LiteralPath $dir -Force)) {
            if ($item.Attributes -band [IO.FileAttributes]::ReparsePoint) { throw "Linked item refused: $($item.FullName)" }
            $rel = $item.FullName.Substring($base.Length + 1).Replace('\','/').ToLowerInvariant()
            if ($item.PSIsContainer) { $lines.Add("D|$rel"); $queue.Enqueue($item.FullName) }
            else { $hash = Get-Sha256 $item.FullName; $lines.Add("F|$rel|$hash") }
        }
    }
    $sorted = $lines.ToArray()
    [Array]::Sort($sorted, [StringComparer]::Ordinal)
    $sha = [Security.Cryptography.SHA256]::Create()
    try { return ([BitConverter]::ToString($sha.ComputeHash([Text.Encoding]::UTF8.GetBytes(($sorted -join "`n"))))).Replace('-','').ToLowerInvariant() }
    finally { $sha.Dispose() }
}
function Get-SafeChild([string]$Base, [string]$Relative) {
    if ([IO.Path]::IsPathRooted($Relative) -or $Relative -match '(^|[\\/])\.\.([\\/]|$)' -or $Relative.Contains(':')) { throw "Unsafe relative path: $Relative" }
    $full = [IO.Path]::GetFullPath((Join-Path $Base $Relative))
    if (!$full.StartsWith($Base.TrimEnd('\')+'\',[StringComparison]::OrdinalIgnoreCase)) { throw "Path outside target: $Relative" }
    Assert-PlainPath $full
    return $full
}

try {
    $bundle = [IO.Path]::GetFullPath($PSScriptRoot)
    Assert-PlainPath $bundle
    $manifestPath = Join-Path $bundle 'package-manifest.json'
    Assert-PlainPath $manifestPath
    $manifest = Get-Content -LiteralPath $manifestPath -Raw -Encoding UTF8 | ConvertFrom-Json
    if ($manifest.package -ne 'claude-code-desktop-skills' -or $manifest.version -ne 3) { throw 'Wrong package manifest.' }
    foreach ($file in $manifest.files) {
        $src = Get-SafeChild $bundle $file.path
        if (!(Test-Path -LiteralPath $src -PathType Leaf) -or (Get-Sha256 $src) -ne $file.sha256) { throw "Package integrity failure: $($file.path)" }
    }
    if (!$Root) {
        if ($env:CLAUDE_CONFIG_DIR) { $Root = $env:CLAUDE_CONFIG_DIR }
        else { $Root = Join-Path $env:USERPROFILE '.claude' }
    }
    if (![IO.Path]::IsPathRooted($Root)) { throw 'Use an absolute configuration directory.' }
    $Root = [IO.Path]::GetFullPath($Root).TrimEnd('\')
    if ($Root.Length -le 3 -or $Root -eq $bundle -or $bundle.StartsWith($Root+'\',[StringComparison]::OrdinalIgnoreCase) -or $Root.StartsWith($bundle+'\',[StringComparison]::OrdinalIgnoreCase)) { throw 'Unsafe configuration directory.' }
    Assert-PlainPath $Root
    if ((Test-Path -LiteralPath $Root) -and !(Test-Path -LiteralPath $Root -PathType Container)) { throw 'Configuration directory is a file.' }
    $skills = Get-SafeChild $Root 'skills'
    if ((Test-Path -LiteralPath $skills) -and !(Test-Path -LiteralPath $skills -PathType Container)) { throw 'Skills directory is a file.' }
    $plan = New-Object 'System.Collections.Generic.List[object]'
    $names = @{}
    foreach ($profile in $manifest.profiles) {
        $name = [string]$profile.name
        if ($name -notmatch '^dev-[a-z0-9-]+$' -or $names.ContainsKey($name)) { throw 'Invalid or repeated profile name.' }
        $names[$name] = $true
        $src = Get-SafeChild $bundle ('plugins/dev-profiles/skills/'+$name)
        if ((Get-TreeHash $src) -ne $profile.treeHash) { throw "Unexpected package content: $name" }
        $dst = Get-SafeChild $skills $name
        $cmd = Get-SafeChild $Root ('commands/'+$name+'.md')
        $before = if (Test-Path -LiteralPath $dst) { Get-TreeHash $dst } else { 'ABSENT' }
        $status = if (Test-Path -LiteralPath $cmd) { 'CONFLICT' }
            elseif ($before -eq 'ABSENT') { 'NEW' }
            elseif ($before -eq $profile.treeHash) { 'UNCHANGED' }
            elseif (@($profile.previousTreeHashes) -contains $before) { 'UPDATE' }
            else { 'CONFLICT' }
        $plan.Add([pscustomobject]@{name=$name;status=$status;before=$before;after=$profile.treeHash})
    }
    $rule = Get-SafeChild $Root 'rules/dev-workflow.md'
    $ruleStatus = 'ABSENT'
    if (Test-Path -LiteralPath $rule) {
        if ((Test-Path -LiteralPath $rule -PathType Leaf) -and (Get-Sha256 $rule) -eq $manifest.legacyRuleSha256) { $ruleStatus = 'BACKUP-AND-REMOVE' }
        else { $ruleStatus = 'KEEP-CUSTOM' }
    }
    Write-Host "Target: $Root"
    $plan | Format-Table name,status -AutoSize | Out-Host
    Write-Host "Legacy rule: $ruleStatus"
    $conflicts = @($plan | Where-Object status -eq 'CONFLICT').Count
    if ($DryRun) { Write-Host 'Dry run. No files changed.'; if ($conflicts -gt 0 -or $ruleStatus -eq 'KEEP-CUSTOM') { exit 2 }; exit 0 }
    $changes = @($plan | Where-Object { $_.status -in @('NEW','UPDATE') })
    if ($changes.Count -eq 0 -and $ruleStatus -ne 'BACKUP-AND-REMOVE') {
        Write-Host 'Nothing to install.'
        if ($conflicts -gt 0 -or $ruleStatus -eq 'KEEP-CUSTOM') { exit 2 }; exit 0
    }
    $backupBase = Get-SafeChild $Root 'dev-profiles-backups'
    $backup = Get-SafeChild $backupBase ((Get-Date -Format 'yyyyMMdd-HHmmss')+'-'+[guid]::NewGuid().ToString('N'))
    New-Item -ItemType Directory -Path $backup -Force | Out-Null
    $staging = Get-SafeChild $backup 'staging'
    New-Item -ItemType Directory -Path $staging | Out-Null
    $journal = [pscustomobject]@{version=3;target=$Root;created=(Get-Date -Format o);plan=$plan.ToArray();legacyRule=$ruleStatus;state='PREPARING'}
    $journalPath = Join-Path $backup 'installation.json'
    $journal | ConvertTo-Json -Depth 8 | Set-Content -LiteralPath $journalPath -Encoding UTF8
    foreach ($change in $changes) {
        $src = Get-SafeChild $bundle ('plugins/dev-profiles/skills/'+$change.name)
        $stage = Get-SafeChild $staging $change.name
        Copy-Item -LiteralPath $src -Destination $stage -Recurse
        if ((Get-TreeHash $stage) -ne $change.after) { throw "Staging failure: $($change.name)" }
    }
    New-Item -ItemType Directory -Path $skills -Force | Out-Null
    $applied = New-Object 'System.Collections.Generic.List[object]'
    $ruleMoved = $false
    try {
        foreach ($change in $changes) {
            $dst = Get-SafeChild $skills $change.name
            $now = if (Test-Path -LiteralPath $dst) { Get-TreeHash $dst } else { 'ABSENT' }
            if ($now -ne $change.before) { throw "Target changed during install: $($change.name)" }
            $old = Get-SafeChild $backup ('originals/'+$change.name)
            $entry = [pscustomobject]@{destination=$dst;original=$old;hadOriginal=($now -ne 'ABSENT');installed=$false;hash=$change.after}
            if ($entry.hadOriginal) {
                New-Item -ItemType Directory -Path (Split-Path -Parent $old) -Force | Out-Null
                Move-Item -LiteralPath $dst -Destination $old
            }
            $applied.Add($entry)
            Move-Item -LiteralPath (Get-SafeChild $staging $change.name) -Destination $dst
            $entry.installed = $true
            if ((Get-TreeHash $dst) -ne $change.after) { throw "Installed content mismatch: $($change.name)" }
        }
        if ($ruleStatus -eq 'BACKUP-AND-REMOVE') {
            Assert-PlainPath $rule
            if ((Get-Sha256 $rule) -ne $manifest.legacyRuleSha256) { throw 'Legacy rule changed during install.' }
            Move-Item -LiteralPath $rule -Destination (Join-Path $backup 'dev-workflow.md')
            $ruleMoved = $true
        }
        $journal.state = 'COMPLETE'
        $journal | ConvertTo-Json -Depth 8 | Set-Content -LiteralPath $journalPath -Encoding UTF8
    } catch {
        $failure = $_
        $rollbackIssues = New-Object 'System.Collections.Generic.List[string]'
        if ($ruleMoved) {
            try { if (Test-Path -LiteralPath $rule) { throw 'Rule target now exists.' }; Move-Item -LiteralPath (Get-SafeChild $backup 'dev-workflow.md') -Destination $rule }
            catch { $rollbackIssues.Add($_.Exception.Message) }
        }
        for ($i=$applied.Count-1; $i -ge 0; $i--) {
            $entry = $applied[$i]
            try {
                if ($entry.installed) {
                    if ((Get-TreeHash $entry.destination) -ne $entry.hash) { throw "Changed installed profile kept: $($entry.destination)" }
                    $failedDir = Get-SafeChild $backup ('rolled-back/'+(Split-Path -Leaf $entry.destination))
                    New-Item -ItemType Directory -Path (Split-Path -Parent $failedDir) -Force | Out-Null
                    Move-Item -LiteralPath $entry.destination -Destination $failedDir
                }
                if ($entry.hadOriginal) {
                    Assert-PlainPath $entry.original
                    Assert-PlainPath $entry.destination
                    if (Test-Path -LiteralPath $entry.destination) { throw 'Restore destination exists.' }
                    Move-Item -LiteralPath $entry.original -Destination $entry.destination
                }
            } catch { $rollbackIssues.Add($_.Exception.Message) }
        }
        $journal.state = if ($rollbackIssues.Count) { 'MANUAL-RESTORE-NEEDED' } else { 'ROLLED-BACK' }
        $journal | ConvertTo-Json -Depth 8 | Set-Content -LiteralPath $journalPath -Encoding UTF8
        foreach ($issue in $rollbackIssues) { Write-Warning $issue }
        throw $failure
    }
    Write-Host "Backup and report: $backup"
    Write-Host 'Restart Claude Desktop and open a new local Code session. Type /dev-.'
    if ($conflicts -gt 0 -or $ruleStatus -eq 'KEEP-CUSTOM') { Write-Warning 'Custom files preserved. Review conflicts before assuming all profiles are V3.'; exit 2 }
    exit 0
} catch { Write-Host ('ERROR: '+$_.Exception.Message) -ForegroundColor Red; exit 1 }
