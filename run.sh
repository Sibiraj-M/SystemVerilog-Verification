#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
sim="${VERILATOR:-verilator}"
if ! command -v "$sim" >/dev/null && [[ "$sim" == verilator ]]; then sim=verilator-cli; fi
work=$(mktemp -d)
echo "Simulation files: $work"
run() {
  local top=$1 dir="$work/$1"
  shift
  mkdir -p "$dir"
  "$sim" --binary --timing --trace -Wno-fatal -j 2 --Mdir "$dir" --top-module "$top" "$@"
  (cd "$dir" && "./V$top" | tee result.log)
  grep -q '^PASS:' "$dir/result.log"
}
run testbench -I01.Half_Adder 01.Half_Adder/01.Design.sv 01.Half_Adder/10.Testbench.sv
run full_adder_tb 02.Full_adder/01.Design.sv 02.Full_adder/06.Exhaustive_tb.sv
