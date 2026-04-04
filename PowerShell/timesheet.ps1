# Timesheet PowerShell Solution (Scaffold)
# This script provides a minimal timesheet solution as described in the requirements.

# Load configuration (YAML or JSON)
function Load-Config {
    param([string]$Path)
    if ($Path.EndsWith('.json')) {
        return Get-Content $Path | ConvertFrom-Json
    } elseif ($Path.EndsWith('.yml') -or $Path.EndsWith('.yaml')) {
        Write-Error 'YAML not supported in this scaffold. Use JSON.'
        return $null
    } else {
        Write-Error 'Unsupported config format.'
        return $null
    }
}

# Data model for work entry
class Entry {
    [string]$Type
    [string]$Work
    [datetime]$StartTime
    [datetime]$EndTime
}

# Input work entries (object-based)
function New-WorkEntry {
    param([string]$Type, [string]$Work, [int]$Hours, [datetime]$Date)
    $StartTime = $Date
    $EndTime = $Date.AddHours($Hours)
    return [Entry]@{Type=$Type; Work=$Work; StartTime=$StartTime; EndTime=$EndTime}
}

function Get-Rules {
    param([object]$Config)
    return $Config.rules
}

# Calculate totals by type
function Calculate-ItemTotals {
    param([array]$Entries, [object]$Config)
    $totals = @{}
    foreach ($entry in $Entries) {
        $hours = ($entry.EndTime - $entry.StartTime).TotalHours
        $rule = ($Config.rules | Where-Object { $_.name -eq $entry.Type })
        If ($rule) {
            $hours *= $rule.multiplier
        }
        if (-not $totals.ContainsKey($entry.Type)) { $totals[$entry.Type] = 0 }
        $totals[$entry.Type] += $hours
    }
    return $totals
}

function Calculate-Totals {
    param([array]$Entries, [object]$Config)
    $itemTotals = Calculate-ItemTotals -Entries $Entries -Config $Config
    $grand = ($itemTotals.values | Measure-Object -Sum).Sum
    return @{GrandTotal=$grand}
}

# Output totals
function Output-Totals {
    param([hashtable]$Totals)
    foreach ($type in $Totals.Keys) {
        Write-Output ("$($type): $($Totals[$type]) hours")
    }
}

# Example usage
# $config = Load-Config './config.json'
# $entries = @()
# $entries += New-WorkEntry -Type 'billable' -Work 'ProjectX' -Hours 8 -Date (Get-Date '2026-03-31 08:00')
# $entries += New-WorkEntry -Type 'non-billable' -Work 'Meeting' -Hours 2 -Date (Get-Date '2026-03-31 16:00')
# $entries += New-WorkEntry -Type 'weekend' -Work 'ProjectX' -Hours 8 -Date (Get-Date '2026-03-31 08:00')
# $entries += New-WorkEntry -Type 'weekend' -Work 'Meeting' -Hours 2 -Date (Get-Date '2026-03-31 16:00')
# $totals = Calculate-Totals -Entries $entries -Config $config
# Output-Totals -Totals $totals

# Documentation and further logic to be added in next iterations.
