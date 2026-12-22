# Student Grade Processing System (Project #33)

**Course:** CSC322 — Operating Systems Lab (Fall 2026)  
**Institution:** COMSATS University Islamabad  
**Instructor:** Mam Manahil  
**Group Members:**
- Adam Khan (`FA24-BCS-011`)
- Ihtisham Khan (`FA24-BCS-039`)

## Overview
The **Student Grade Processing System** is a portable Bash and `awk` command-line tool built for the CSC322 Operating Systems Lab. It reads student marks from a CSV file, assigns letter grades (`A`–`F`), flags students below a configurable passing threshold, calculates summary statistics (`Count`, `Min`, `Max`, `Mean`, `Median`), and writes a formatted report to disk while displaying it in the terminal.

## Key Features & OS Concepts
- **Strict Shell Execution:** Uses `#!/usr/bin/env bash` and `set -euo pipefail` so errors, unset variables, and pipeline failures stop immediately.
- **Arguments & Defaults:** Accepts `<input_csv> [passing_threshold] [output_report]` (defaults: `data/students.csv`, `50`, `output/grade_report.txt`).
- **Validation & Setup:** Checks that the input CSV exists (`[[ -f "$IN" ]]`) and creates any missing output directory (`mkdir -p "$(dirname "$OUT")"`).
- **Grading & Flagging:** Uses `awk -F,` with `NR>1` (skipping the header row) to map marks into `A` (90+), `B` (80–89), `C` (70–79), `D` (60–69), `E` (50–59), and `F` (<50), marking records below the threshold as `FLAGGED` or `PASS`.
- **Portable Statistics Pipeline:** Avoids GNU-only `asort()` errors under Ubuntu's default `mawk` by piping numeric marks through `sort -n` before computing `Count`, `Min`, `Max`, `Mean`, and `Median`.

## Repository Structure
Student-Grade-Processing-System/
├── data/
│   └── students.csv          # Input dataset (8 student records)
├── output/
│   └── grade_report.txt      # Generated report and summary statistics
├── src/
│   └── grade_system.sh       # Executable Bash + awk processing script
├── .gitignore                # Ignores *.tmp, *.swp, *.bak, .DS_Store
└── README.md                 # Project documentation

## Installation & Execution
1. Clone the repository:
   ```bash
   git clone [https://github.com/adamkhan-dev/Student-Grade-Processing-System.git](https://github.com/adamkhan-dev/Student-Grade-Processing-System.git)
   cd Student-Grade-Processing-System