# Python Timesheet Solution

## Overview
This Python-based timesheet solution supports rule-based calculation logic. It reads configuration from `config.json`, including hour types and rules for multipliers and time windows.

## Usage
1. Edit `config.json` to define hour types and rules (see below).
2. Run the script. Input work entries as shown in the example.
3. View output totals by type, with rules applied.

## Example
```
entries = [
        WorkEntry('2026-03-31', 'billable', 'ProjectX', 8, '09:00'),
        WorkEntry('2026-03-31', 'non-billable', 'Meeting', 2, '16:00'),
        WorkEntry('2026-03-31', 'weekend', 'ProjectX', 8, '09:00'),
        WorkEntry('2026-03-31', 'evening', 'ProjectX', 2, '19:00')
]
totals = calculate_totals(entries, config)
output_totals(totals)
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
