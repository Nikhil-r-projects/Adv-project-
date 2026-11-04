# Vivado Synthesis Script for ntt_core with Production Arithmetic
# Target: Xilinx Artix-7 (xc7a100tcsg324-1)
# Authors: Person 1 (Architecture), Person 2 (Arithmetic), Person 3 (Verification)

set_param general.maxThreads 8

# Create in-memory project
create_project -in_memory -part xc7a100tcsg324-1

# Read Production RTL files (Person 1 + Person 2)
read_verilog -sv {
    rtl/arith/barrett_reduce.sv
    rtl/arith/mod_add.sv
    rtl/arith/mod_sub.sv
    rtl/arith/mod_mul.sv
    rtl/ntt/butterfly.sv
    rtl/ntt/ntt_memory.sv
    rtl/ntt/twiddle_rom.sv
    rtl/ntt/ntt_controller.sv
    rtl/ntt/ntt_core.sv
}

# Read timing constraints (100 MHz clock)
read_xdc scripts/constraints.xdc

# Run Out-Of-Context synthesis targeting Artix-7
synth_design -top ntt_core -part xc7a100tcsg324-1 -mode out_of_context

# Generate detailed reports
report_utilization -file docs/utilization_synth.rpt
report_timing_summary -file docs/timing_synth.rpt
report_power -file docs/power_synth.rpt

# Export Synthesized Gate-Level Functional Netlist
write_verilog -force -mode funcsim docs/netlist_gate_level.v

puts "Production Synthesis completed successfully!"
exit
