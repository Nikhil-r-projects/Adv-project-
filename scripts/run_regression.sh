#!/usr/bin/env bash
# ============================================================================
# ML-KEM NTT Accelerator — Full Open-Source Regression (Linux / macOS / WSL)
#
# Runs every testbench in the project against the production RTL using free
# tools, so no Vivado licence or Windows machine is needed:
#   - Icarus Verilog (iverilog/vvp)  -> default simulator
#   - Verilator (--binary --timing)  -> SIM=verilator
#
# Usage:
#   ./scripts/run_regression.sh              # all testbenches, Icarus
#   SIM=verilator ./scripts/run_regression.sh
#   ./scripts/run_regression.sh ntt_core_tb  # just one testbench
#
# Exit code is non-zero if any testbench fails, so this is CI-friendly.
# ============================================================================

set -u
cd "$(dirname "$0")/.."

SIM="${SIM:-iverilog}"
BUILD="build/sim"
mkdir -p "$BUILD"

ARITH="rtl/arith/barrett_reduce.sv rtl/arith/mod_add.sv rtl/arith/mod_sub.sv rtl/arith/mod_mul.sv"
NTT="rtl/ntt/butterfly.sv rtl/ntt/ntt_memory.sv rtl/ntt/twiddle_rom.sv rtl/ntt/ntt_controller.sv rtl/ntt/ntt_core.sv"

# name | sources | pass marker
TESTS=(
  "barrett_reduce_tb|rtl/arith/barrett_reduce.sv tb/arith/barrett_reduce_tb.sv|BARRETT REDUCTION TEST PASSED"
  "mod_mul_tb|$ARITH tb/arith/mod_mul_tb.sv|MODULAR MULTIPLIER TEST PASSED"
  "mod_add_tb|$ARITH tb/arith/mod_add_tb.sv|MODULAR ADDER TEST PASSED"
  "mod_sub_tb|$ARITH tb/arith/mod_sub_tb.sv|MODULAR SUBTRACTOR TEST PASSED"
  "butterfly_tb|$ARITH rtl/ntt/butterfly.sv tb/ntt/butterfly_tb.sv|BUTTERFLY TEST PASSED"
  "memory_tb|rtl/ntt/ntt_memory.sv tb/ntt/memory_tb.sv|MEMORY TEST PASSED"
  "twiddle_rom_tb|rtl/ntt/twiddle_rom.sv tb/ntt/twiddle_rom_tb.sv|TWIDDLE ROM TEST PASSED"
  "ntt_controller_tb|rtl/ntt/ntt_controller.sv tb/ntt/ntt_controller_tb.sv|NTT CONTROLLER TEST PASSED"
  "ntt_core_tb|$ARITH $NTT tb/ntt/ntt_core_tb.sv|FULL 256-POINT ML-KEM NTT TEST PASSED"
  "ntt_core_intt_tb|$ARITH $NTT tb/ntt/ntt_core_intt_tb.sv|INVERSE NTT + ROUND-TRIP TEST PASSED"
  "system_top_tb|$ARITH $NTT tb/system/system_top_tb.sv|SYSTEM VERIFICATION 100% PASSED"
)

compile_and_run() {
  local name="$1" srcs="$2" log="$BUILD/$1.log"
  case "$SIM" in
    iverilog)
      # shellcheck disable=SC2086
      iverilog -g2012 -s "$name" -o "$BUILD/$name.vvp" $srcs >"$log" 2>&1 || return 1
      vvp -n "$BUILD/$name.vvp" >>"$log" 2>&1
      ;;
    verilator)
      # shellcheck disable=SC2086
      verilator --binary --timing -Wno-fatal -Wno-lint -Wno-style -Wno-MULTIDRIVEN \
        --top-module "$name" -Mdir "$BUILD/vl_$name" -o sim $srcs >"$log" 2>&1 || return 1
      "$BUILD/vl_$name/sim" >>"$log" 2>&1
      ;;
    *)
      echo "Unknown SIM='$SIM' (use iverilog or verilator)"; exit 2 ;;
  esac
}

echo "============================================================================"
echo "  ML-KEM NTT ACCELERATOR — FULL REGRESSION ($SIM)"
echo "============================================================================"

pass=0; fail=0; failed_names=()
total=0
for entry in "${TESTS[@]}"; do
  IFS='|' read -r name srcs marker <<<"$entry"
  if [ $# -gt 0 ] && [[ " $* " != *" $name "* ]]; then continue; fi
  total=$((total + 1))
  printf "  %-20s " "$name"
  compile_and_run "$name" "$srcs"
  if grep -qF ">> $marker" "$BUILD/$name.log"; then
    summary=$(grep -E "Summary|Passed|Butterflies" "$BUILD/$name.log" | head -1 | sed 's/^ *//')
    echo "PASS   $summary"
    pass=$((pass + 1))
  else
    echo "FAIL   (see $BUILD/$name.log)"
    grep -E "FAIL|ERROR|error|Mismatch" "$BUILD/$name.log" | head -5 | sed 's/^/      /'
    fail=$((fail + 1)); failed_names+=("$name")
  fi
done

echo "============================================================================"
if [ "$fail" -eq 0 ]; then
  echo "  ALL $pass/$total TESTBENCHES PASSED"
else
  echo "  $fail/$total TESTBENCHES FAILED: ${failed_names[*]}"
fi
echo "============================================================================"
[ "$fail" -eq 0 ]
