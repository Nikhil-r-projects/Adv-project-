# Complete User & Execution Guide: ML-KEM NTT Accelerator

This guide provides step-by-step instructions on the required prerequisites, software installations, how to run simulations, view waveforms, generate golden test vectors, and execute FPGA synthesis for the **256-point ML-KEM NTT Accelerator**.

---

## Table of Contents
1. [Prerequisites & Software Downloads](#1-prerequisites--software-downloads)
2. [Environment Setup](#2-environment-setup)
3. [One-Click Automated Verification](#3-one-click-automated-verification)
4. [Running Individual Testbenches](#4-running-individual-testbenches)
5. [Python Golden Reference & Vector Generation](#5-python-golden-reference--vector-generation)
6. [Waveform Inspection (GTKWave & Vivado)](#6-waveform-inspection-gtkwave--vivado)
7. [FPGA Synthesis & Timing Reports](#7-fpga-synthesis--timing-reports)
8. [Team Member Integration (Person 2 & Person 3)](#8-team-member-integration-person-2--person-3)
9. [Troubleshooting & FAQ](#9-troubleshooting--faq)

---

## 1. Prerequisites & Software Downloads

To run, verify, and synthesize this project, you need the following tools:

### Required Tools

| Tool | Purpose | Recommended Version | Download Link |
| :--- | :--- | :--- | :--- |
| **Python** | Golden reference calculations & test vector generation | 3.8 or newer (3.13 tested) | [python.org](https://www.python.org/downloads/) |
| **HDL Simulator** | Compiling & simulating SystemVerilog testbenches | Vivado Simulator, Icarus Verilog, or ModelSim | [Xilinx Vivado](https://www.xilinx.com/support/download.html) / [Icarus Verilog](https://bleyer.org/icarus/) |
| **Git** | Version control & remote synchronization | 2.30+ | [git-scm.com](https://git-scm.com/downloads) |

### Optional Tools

| Tool | Purpose | Download Link |
| :--- | :--- | :--- |
| **GTKWave** | Free, open-source waveform viewer for `.vcd` files | [gtkwave.sourceforge.net](http://gtkwave.sourceforge.net/) |
| **Xilinx Vivado** | FPGA Synthesis, Place & Route, and Resource Reports | [Xilinx Downloads (Vivado HLx WebPACK)](https://www.xilinx.com/support/download.html) |

---

## 2. Environment Setup

### Windows Installation Steps

1. **Install Python:**
   * Download the Python installer from [python.org](https://www.python.org/downloads/).
   * **Important:** Check the box **"Add python.exe to PATH"** during installation.
   * Verify in Command Prompt / PowerShell:
     ```cmd
     python --version
     ```

2. **Install HDL Simulator (Choose one):**
   * **Option A: Xilinx Vivado (Recommended):**
     * Download the free Vivado HLx WebPACK edition (2018.3 or newer).
     * Ensure `xvlog.bat`, `xelab.bat`, and `xsim.bat` are in your system PATH, or located in `C:\Xilinx\Vivado\<VERSION>\bin`.
   * **Option B: Icarus Verilog (Free lightweight alternative):**
     * Download the Windows installer from [bleyer.org/icarus](https://bleyer.org/icarus/).
     * Ensure `iverilog` and `vvp` are checked to be added to PATH.

3. **Install GTKWave (Optional, for waveforms):**
   * Download and extract GTKWave, or install via winget:
     ```cmd
     winget install --id TonyBybell.GTKWave
     ```

---

### Linux (Ubuntu / Debian) Installation Steps

Run in terminal:
```bash
# Update package lists
sudo apt update

# Install Python, Git, and build tools
sudo apt install -y python3 python3-pip git

# Install Icarus Verilog and GTKWave
sudo apt install -y iverilog gtkwave
```

---

## 3. One-Click Automated Verification

The repository includes automated scripts that compile all RTL modules, run all 5 testbenches sequentially, check for errors, and output pass/fail summaries.

### On Windows
Open Command Prompt (`cmd.exe`) or PowerShell, navigate to the project directory, and run:
```cmd
cd path\to\mlkem-ntt-fpga
scripts\run_all_tests.bat
```

### On Linux / macOS
```bash
cd path/to/mlkem-ntt-fpga
chmod +x scripts/run_all_tests.sh
./scripts/run_all_tests.sh
```

If Vivado is not installed, `run_all_tests.sh` automatically runs the free
open-source regression instead (all 11 testbenches on Icarus Verilog):
```bash
sudo apt install -y iverilog verilator
make                          # same as ./scripts/run_regression.sh
make test T=ntt_core_intt_tb  # one testbench
```

### Expected Output
```text
============================================================================
  ML-KEM NTT ACCELERATOR — HIERARCHICAL VERIFICATION SUITE
============================================================================

[TEST 1/5] Compiling and Running butterfly_tb...
>> BUTTERFLY TEST PASSED << (110/110 checks passed)

[TEST 2/5] Compiling and Running memory_tb...
>> MEMORY TEST PASSED << (458/458 operations passed)

[TEST 3/5] Compiling and Running twiddle_rom_tb...
>> TWIDDLE ROM TEST PASSED << (231/231 checks passed)

[TEST 4/5] Compiling and Running ntt_controller_tb...
>> NTT CONTROLLER TEST PASSED << (896/896 operations passed)

[TEST 5/5] Compiling and Running ntt_core_tb...
>> FULL 256-POINT ML-KEM NTT TEST PASSED << (15/15 vectors passed)

============================================================================
  ALL 5 VERIFICATION SUITES PASSED SUCCESSFULLY!
  Waveform output available: ntt_core.vcd
============================================================================
```

---

## 4. Running Individual Testbenches

If you want to test or debug an individual module, compile and run its dedicated testbench using Vivado Simulator commands:

### 4.1. Butterfly Unit Test (`butterfly_tb.sv`)
Tests modular multiplication, addition, subtraction, modular wraparound, boundaries ($Q-1=3328$), and 100 random cases.
```cmd
xvlog -sv rtl/ntt/butterfly.sv tb/stubs/mod_mul.sv tb/stubs/mod_add.sv tb/stubs/mod_sub.sv tb/ntt/butterfly_tb.sv
xelab -debug typical butterfly_tb -s butterfly_sim
xsim butterfly_sim -R
```

### 4.2. Memory Unit Test (`memory_tb.sv`)
Tests simultaneous dual-port writes, reads across all 256 locations, and boundary addresses 0 and 255.
```cmd
xvlog -sv rtl/ntt/ntt_memory.sv tb/ntt/memory_tb.sv
xelab -debug typical memory_tb -s memory_sim
xsim memory_sim -R
```

### 4.3. Twiddle ROM Unit Test (`twiddle_rom_tb.sv`)
Mathematically calculates $17^{\text{BitRev}_7(k)} \pmod{3329}$ in the testbench and validates all 128 constants in the ROM.
```cmd
xvlog -sv rtl/ntt/twiddle_rom.sv tb/ntt/twiddle_rom_tb.sv
xelab -debug typical twiddle_rom_tb -s twiddle_rom_sim
xsim twiddle_rom_sim -R
```

### 4.4. Controller & Address Sequencer Unit Test (`ntt_controller_tb.sv`)
Monitors the FSM, verifies all 896 butterfly address triplets `(addr_a, addr_b, twiddle_addr)`, ensures no butterfly is skipped or duplicated, and verifies the 1-cycle `done` pulse.
```cmd
xvlog -sv rtl/ntt/ntt_controller.sv tb/ntt/ntt_controller_tb.sv
xelab -debug typical ntt_controller_tb -s controller_sim
xsim controller_sim -R
```

### 4.5. Full System Core Integration Test (`ntt_core_tb.sv`)
Simulates the complete accelerator against 15 test vectors, measures clock cycle latency, and dumps `ntt_core.vcd`.
```cmd
xvlog -sv rtl/ntt/butterfly.sv rtl/ntt/ntt_memory.sv rtl/ntt/twiddle_rom.sv rtl/ntt/ntt_controller.sv rtl/ntt/ntt_core.sv tb/stubs/mod_mul.sv tb/stubs/mod_add.sv tb/stubs/mod_sub.sv tb/ntt/ntt_core_tb.sv
xelab -debug typical ntt_core_tb -s core_sim
xsim core_sim -R
```

---

## 5. Python Golden Reference & Vector Generation

The Python script `python/reference/mlkem_ntt_ref.py` implements an independent reference model of NIST FIPS 203 Section 4.3 (Algorithm 9).

### How to Run
```cmd
python python/reference/mlkem_ntt_ref.py
```

### What this script does:
1. Calculates the 128 twiddle constants $\zeta[k]$ according to the FIPS 203 specification.
2. Generates deterministic test vectors:
   * `vec_000_all_zeros`: All-zero polynomial
   * `vec_001_impulse_0`: Single impulse at $X^0$
   * `vec_002_impulse_128`: Single impulse at $X^{128}$
   * `vec_003_linear_ramp`: Linear coefficient ramp
   * `vec_004_alternating_max`: Alternating $3328$ and $0$
   * `vec_005_random` to `vec_014_random`: 10 pseudorandom vectors generated with fixed seed `12345`.
3. Writes 256-line `.hex` files to `vectors/` for direct consumption by `$readmemh` in SystemVerilog.

---

## 6. Waveform Inspection (GTKWave & Vivado)

When `ntt_core_tb` runs, it generates `ntt_core.vcd`.

### Opening in GTKWave:
```cmd
gtkwave ntt_core.vcd
```

### Opening in Vivado Simulator GUI:
```cmd
xsim core_sim -gui
```

### Key Signals to Inspect in Waveforms:
* **Clock & Reset:** `clk`, `rst`
* **Handshake Signals:** `start`, `busy`, `done`
* **Controller State:** `u_controller/state_q`, `u_controller/stage_q`, `u_controller/bfly_q`
* **Memory Addresses:** `u_controller/mem_addr_a`, `u_controller/mem_addr_b`, `u_controller/mem_we`
* **Twiddle Factor:** `u_controller/twiddle_addr`, `u_twiddle_rom/zeta`
* **Butterfly Inputs/Outputs:** `u_butterfly/a_in`, `u_butterfly/b_in`, `u_butterfly/a_out`, `u_butterfly/b_out`, `u_butterfly/valid_out`

---

## 7. FPGA Synthesis & Timing Reports

To synthesize the complete accelerator targeting a Xilinx Artix-7 FPGA (`xc7a100tcsg324-1`):

### Run Vivado Batch Synthesis:
```cmd
vivado -mode batch -source scripts/synth.tcl -nojournal -nolog
```

### Output Reports:
* **Utilization Report:** [`docs/utilization_synth.rpt`](docs/utilization_synth.rpt)
  * Slice LUTs: **373** (0.59%)
  * Slice Registers: **40** (0.03%)
  * Block RAMs (`RAMB18E1`): **1** (0.37%)
  * DSP Slices (`DSP48E1`): **1** (0.42%)
* **Timing Summary:** [`docs/timing_synth.rpt`](docs/timing_synth.rpt)

---

## 8. Team Member Integration (Person 2 & Person 3)

### For Person 2 (Arithmetic Engineer)
Your modules (`mod_mul.sv`, `mod_add.sv`, `mod_sub.sv`) interface directly with `rtl/ntt/butterfly.sv`.
* Read [`docs/interface.md`](docs/interface.md) for exact port widths, signals, and timing conventions.
* Replace the temporary stubs in `tb/stubs/` with your optimized synthesizable RTL.
* The butterfly and controller support 1-cycle registered latency or pipelined valid/ready handshakes.

### For Person 3 (System Verification Engineer)
Your top-level test harness connects to `rtl/ntt/ntt_core.sv`.
* Read [`docs/interface.md`](docs/interface.md) for host loading (`load_valid`, `load_addr`, `load_data`), execution trigger (`start`, `busy`, `done`), and reading (`read_addr`, `read_data`).
* Read [`docs/verification.md`](docs/verification.md) to inspect baseline test coverage and vector manifests.

---

## 9. Troubleshooting & FAQ

#### Q1: `'xvlog'` or `'xsim'` is not recognized as an internal or external command.
* **Fix:** The Vivado binary path is not in your system environment variable `PATH`.
* In Windows, add `C:\Xilinx\Vivado\<VERSION>\bin` to your PATH, or run from the **Vivado Command Prompt** included in your Windows Start Menu under *Xilinx Design Tools*.

#### Q2: `'python'` is not recognized.
* **Fix:** Reinstall Python from [python.org](https://www.python.org/downloads/) and ensure **"Add python.exe to PATH"** is selected.

#### Q3: Why does `ntt_core_tb` take 3,585 clock cycles?
* **Answer:** Each butterfly requires 3 clock cycles (1 cycle memory read, 1 cycle butterfly calculation, 1 cycle memory write). With 128 butterflies per stage across 7 stages ($128 \times 7 = 896$ butterflies):
  $$\text{Latency} = 896 \times 3 + 2 \text{ (FSM control)} = 3,585 \text{ cycles}$$
  At 100 MHz, this equates to **$35.85\ \mu\text{s}$**.
