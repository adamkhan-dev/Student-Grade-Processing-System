#!/usr/bin/env bash
set -euo pipefail
IN="${1:-data/students.csv}"; THR="${2:-50}"; OUT="${3:-output/grade_report.txt}"
[[ -f "$IN" ]] || { echo "Missing: $IN" >&2; exit 1; }
mkdir -p "$(dirname "$OUT")"
awk -F, 'NR>1{g=($3>=90?"A":$3>=80?"B":$3>=70?"C":$3>=60?"D":$3>=50?"E":"F");st=($3<t?"FLAGGED":"PASS");printf "%-14s %-22s %-6s %-4s %s\n",$1,$2,$3,g,st}' t="$THR" "$IN" > "$OUT"
awk -F, 'NR>1{print $3+0}' "$IN" | sort -n | awk '{a[NR]=$1;s+=$1}END{n=NR;m=(n%2)?a[(n+1)/2]:(a[n/2]+a[n/2+1])/2;printf "Count=%d Min=%.2f Max=%.2f Mean=%.2f Median=%.2f\n",n,a[1],a[n],s/n,m}' >> "$OUT"
cat "$OUT"
