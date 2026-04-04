"""
Timesheet Python Solution (Scaffold)
This script provides a minimal timesheet solution as described in the requirements.
"""
import json
from typing import List, Dict


from datetime import datetime, time

class WorkEntry:
    def __init__(self, date: str, type_: str, work: str, hours: float, start_time: str = None):
        self.date = date
        self.type = type_
        self.work = work
        self.hours = hours
        self.start_time = start_time  # Optional, for time window rules

    def to_dict(self):
        return {
            'date': self.date,
            'type': self.type,
            'work': self.work,
            'hours': self.hours,
            'start_time': self.start_time
        }

def load_config(path: str):
    if path.endswith('.json'):
        with open(path, 'r') as f:
            return json.load(f)
    else:
        raise ValueError('Only JSON config supported in this scaffold.')

def calculate_totals(entries: List[WorkEntry], config: Dict) -> Dict[str, float]:
    totals = {}
    rules = config.get('rules', [])
    for entry in entries:
        hours = entry.hours
        # Find rule for this type
        rule = next((r for r in rules if r.get('name') == entry.type), None)
        if rule:
            # Apply multiplier if present
            if 'multiplier' in rule:
                # If rule has time window, check if entry is within window
                if 'start_time' in rule and 'end_time' in rule and entry.start_time:
                    fmt = '%H:%M'
                    entry_time = datetime.strptime(entry.start_time, fmt).time()
                    start = datetime.strptime(rule['start_time'], fmt).time()
                    end = datetime.strptime(rule['end_time'], fmt).time()
                    if start <= entry_time <= end:
                        hours *= rule['multiplier']
                else:
                    hours *= rule['multiplier']
        if entry.type not in totals:
            totals[entry.type] = 0.0
        totals[entry.type] += hours
    return totals

def output_totals(totals: Dict[str, float]):
    for type_, hours in totals.items():
        print(f"{type_}: {hours} hours")

# Example usage
if __name__ == "__main__":
    config = load_config('config.json')
    entries = [
        WorkEntry('2026-03-31', 'billable', 'ProjectX', 8, '09:00'),
        WorkEntry('2026-03-31', 'non-billable', 'Meeting', 2, '16:00'),
        WorkEntry('2026-03-31', 'weekend', 'ProjectX', 8, '09:00'),
        WorkEntry('2026-03-31', 'evening', 'ProjectX', 2, '19:00')
    ]
    totals = calculate_totals(entries, config)
    output_totals(totals)
