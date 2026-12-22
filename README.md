# Student Grade Processing System (Project #33)
CSC322 Operating Systems Lab Terminal Project — COMSATS University Islamabad

**Group Members:**
- Adam Khan (FA24-BCS-011)
- Ihtisham Khan (FA24-BCS-039)

## Overview
A Bash + `awk` script that reads student marks from a CSV file, assigns letter grades (A–F), flags students below a passing threshold, and calculates summary statistics (`Count`, `Min`, `Max`, `Mean`, `Median`).

## Folder Structure
- `data/students.csv` — Input dataset (8 student records)
- `src/grade_system.sh` — Bash processing script
- `output/grade_report.txt` — Generated report

## Usage
```bash
chmod +x src/grade_system.sh
./src/grade_system.sh data/students.csv 50 output/grade_report.txt