# Project Documentation: Timesheet Solutions

## Overview
This project provides a minimal timesheet solution in both PowerShell and Python, acting as an intermediate between different time registration applications. The focus is on outputting daily and/or weekly totals based on inputted work, with configurable hour types and calculation rules.

## Structure
- **PowerShell/**: PowerShell-based implementation
- **Python/**: Python-based implementation
- **project/**: Progress and documentation files
- **AI/**: Task and requirements

## Features (Scaffold)
- Input hours worked per day
- Tag hours by type (configurable)
- Calculate and output totals by type
- Configuration via JSON files (YAML planned)
- Object-based data model

## Progress Tracking
See `progress-powershell.md` and `progress-python.md` in the `project` folder for detailed progress and next steps for each solution.

## Next Iterations
- Add YAML config support
- Implement CLI input for work entries
- Add rule-based calculation logic
- Improve documentation and error handling

## Example Output
billable: 8 hours
non-billable: 2 hours
```

## Updates as of March 31, 2026

### Created and Changed Today
- **Unified rule-based calculation logic**: Both PowerShell and Python solutions now use a shared config structure (`hour_types` and `rules` array) for hour types and calculation rules.
- **Config files updated**: `PowerShell/config.json` and `Python/config.json` now match, supporting multipliers and time windows for hour types (e.g., weekend, evening).
- **Scripts enhanced**: Both `PowerShell/timesheet.ps1` and `Python/timesheet.py` apply rules from config, supporting multipliers and time-based logic.
- **Progress files updated**: `progress-powershell.md` and `progress-python.md` now reflect the new logic, config, and example outputs.
- **Documentation improved**: This README and progress files now document the rule-based logic, config structure, and example usage/output.

### Example Output (Rule-Based)
```
billable: 8 hours
non-billable: 2 hours
weekend: 4 hours (applies 2x multiplier)
evening: 2.5 hours (applies 1.25x multiplier if within window)
GrandTotal: 16.5 hours
```
