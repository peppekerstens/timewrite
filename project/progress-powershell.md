# Progress: PowerShell Timesheet Solution

## Current Status
- Directory structure and script in place
- Script (`PowerShell/timesheet.ps1`) now supports:
  - Object-based work entry
  - Totals calculation by type
  - Rule-based calculation logic (multipliers, time windows)
  - Unified JSON config structure (`hour_types`, `rules`)
  - Example usage and output

## Rule-Based Calculation Example
- Rules are defined in `PowerShell/config.json`:
  - `weekend` type gets a 2x multiplier
  - `evening` type (between 18:00 and 23:00) gets a 1.25x multiplier

### Example config snippet:
```json
{
  "hour_types": ["billable", "non-billable", "weekend", "evening"],
  "rules": [
    {"name": "weekend", "multiplier": 2.0},
    {"name": "evening", "start_time": "18:00", "end_time": "23:00", "multiplier": 1.25}
  ],
  "default_contracted_hours": 40
}
```

### Example Output
```
billable: 8 hours
non-billable: 2 hours
weekend: 4 hours (applies 2x multiplier)
evening: 2.5 hours (applies 1.25x multiplier if within window)
GrandTotal: 16.5 hours
```

## Next Steps
- Add YAML config support (optional)
- Implement CLI input for work entries (optional)
- Further improve error handling and reporting
