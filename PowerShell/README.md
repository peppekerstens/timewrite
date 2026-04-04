# PowerShell Timesheet Solution

## Overview
This PowerShell-based timesheet solution supports rule-based calculation logic. It reads configuration from `config.json`, including hour types and rules for multipliers and time windows.

## Usage
1. Edit `config.json` to define hour types and rules (see below).
2. Run the script. Input work entries as shown in the example.
3. View output totals by type, with rules applied.

## Example
```
$entries = @()
$entries += New-WorkEntry -Type 'billable' -Work 'ProjectX' -Hours 8 -Date (Get-Date '2026-03-31 08:00')
$entries += New-WorkEntry -Type 'non-billable' -Work 'Meeting' -Hours 2 -Date (Get-Date '2026-03-31 16:00')
$entries += New-WorkEntry -Type 'weekend' -Work 'ProjectX' -Hours 8 -Date (Get-Date '2026-03-31 08:00')
$entries += New-WorkEntry -Type 'evening' -Work 'ProjectX' -Hours 2 -Date (Get-Date '2026-03-31 19:00')
$config = Load-Config './config.json'
$totals = Calculate-Totals -Entries $entries -Config $config
Output-Totals -Totals $totals
```

## Config Example
```
{
	"hour_types": ["billable", "non-billable", "weekend", "evening"],
	"rules": [
		{"name": "weekend", "multiplier": 2.0},
		{"name": "evening", "start_time": "18:00", "end_time": "23:00", "multiplier": 1.25}
	],
	"default_contracted_hours": 40
}
```

## Features
- Rule-based calculation logic (multipliers, time windows)
- Configurable hour types
- JSON config

## Next Steps
- Add YAML config support
- CLI input for work entries
