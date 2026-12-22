#!/bin/bash
# Runs everything. Usage, from this folder: bash run.sh <package folder>   (it holds materials/ and work/, see README.md)
set -euo pipefail
P="$(cd "$1" && pwd)"; C="$(cd "$(dirname "$0")" && pwd)"; R="$C"; W="$R/work"; O="$R/out"; mkdir -p "$W" "$O"
go(){ local s=$1 l=$2; shift 2; echo "== $l"; Rscript --vanilla "$C/$s.R" "$P" "$W" "$C" "$@" 2>&1 | tee "$O/$l.txt"; }
go fig1 fig1
go table5 table5-shipped-percentiles
go table5 table5-own-percentiles "$W/inddot77means6098-centiles-ours.rds"
go table6 table6
go shares share-regressions
go panel_e main_output
go panel_c_note panel-c-note
cp "$W/fig1-check.tsv" "$W/share-regressions.tsv" "$O/"
