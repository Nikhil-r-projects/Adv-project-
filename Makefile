# ============================================================================
# ML-KEM NTT Accelerator — convenience targets (Linux / macOS / WSL)
#   make            -> full regression on Icarus Verilog
#   make test T=ntt_core_intt_tb   -> one testbench
#   make lint       -> Verilator lint of the synthesizable RTL
#   make vectors    -> regenerate golden NTT/INTT vectors from Python
#   make synth      -> Vivado synthesis (needs Vivado on PATH)
#   make report     -> rebuild the technical design report PDF (needs Playwright)
# ============================================================================

RTL := rtl/arith/barrett_reduce.sv rtl/arith/mod_add.sv rtl/arith/mod_sub.sv \
       rtl/arith/mod_mul.sv rtl/ntt/butterfly.sv rtl/ntt/ntt_memory.sv \
       rtl/ntt/twiddle_rom.sv rtl/ntt/ntt_controller.sv rtl/ntt/ntt_core.sv

.PHONY: all regression test lint vectors synth report clean

all: regression

regression:
	./scripts/run_regression.sh

test:
	./scripts/run_regression.sh $(T)

lint:
	verilator --lint-only -Wall -Wno-MULTIDRIVEN -Wno-PINCONNECTEMPTY -Wno-UNUSEDSIGNAL \
	  -Wno-UNUSEDPARAM -Wno-WIDTHEXPAND -Wno-WIDTHTRUNC --top-module ntt_core $(RTL)

vectors:
	python3 python/reference/mlkem_ntt_ref.py

synth:
	vivado -mode batch -source scripts/synth.tcl

report:
	./scripts/run_regression.sh ntt_core_tb
	python3 report/technical/build_report.py ntt_core.vcd

clean:
	rm -rf build *.vcd xsim.dir .Xil *.jou *.log *.pb
