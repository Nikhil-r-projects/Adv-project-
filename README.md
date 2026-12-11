# Configurable FPGA-Based NTT Accelerator for Post-Quantum ML-KEM

[![Verification](https://img.shields.io/badge/Verification-100%25%20PASS%20(All%20Suites)-brightgreen.svg)]()
[![Target](https://img.shields.io/badge/FPGA-Xilinx%20Artix--7-blue.svg)]()
[![Cryptographic Spec](https://img.shields.io/badge/Specification-NIST%20FIPS%20203-orange.svg)]()
[![Modular Arithmetic](https://img.shields.io/badge/Barrett-Division--Free-purple.svg)]()

This repository contains the **complete hardware implementation, modular arithmetic core, and system-level verification suite** for an FPGA-accelerated **256-point Number Theoretic Transform (NTT)** designed for **ML-KEM (formerly CRYSTALS-Kyber)** post-quantum cryptography.

---

## 1. Project Specifications

* **Transform Length ($N$):** 256 coefficients
* **Modulus ($Q$):** 3329 (12-bit unsigned representation in $\mathbb{Z}_{3329}$)
* **Primitive Root of Unity:** $\psi = 17$ ($17^{128} \equiv -1 \pmod{3329}$, $17^{256} \equiv 1 \pmod{3329}$)
* **Number of Stages:** 7 stages ($len \in \{128, 64, 32, 16, 8, 4, 2\}$) per FIPS 203 Section 4.3 Algorithm 9
* **Butterflies per Stage:** 128 radix-2 Cooley-Tukey butterflies
* **Total Operations:** 896 butterfly computations
* **Arithmetic Method:** Division-Free Barrett Reduction ($K = 24, M = 5039$)
* **Transforms:** Forward NTT (Algorithm 9) **and** inverse NTT (Algorithm 10, with the $128^{-1}$ scaling), selected by the `inverse` input
* **Total Execution Latency:** Exactly 3,585 clock cycles (35.85 $\mu$s @ 100 MHz), same for NTT and INTT
* **FPGA Resource Footprint:** **189 LUTs**, **40 FFs**, **1 BRAM**, **4 DSPs** (Artix-7)

---

## 2. Team Division & Responsibilities

| Role | Engineer | Implemented Modules & Verification Deliverables |
| :--- | :--- | :--- |
| **Person 1** | NTT Architecture Engineer | `ntt_core.sv`, `ntt_controller.sv`, `ntt_memory.sv`, `twiddle_rom.sv`, `butterfly.sv`, unit TBs |
| **Person 2** | Modular Arithmetic Engineer | `barrett_reduce.sv`, `mod_mul.sv`, `mod_add.sv`, `mod_sub.sv`, arithmetic TBs |
| **Person 3** | System Verification Engineer | `system_top_tb.sv`, full regression suite, waveform rendering, schematic netlist, presentation slides |

---

## 3. Repository Directory Structure

```
mlkem-ntt-fpga/
├── rtl/
│   ├── arith/                 # Person 2: Production Modular Arithmetic
│   │   ├── barrett_reduce.sv  # Fast division-free Barrett reduction (M=5039, K=24)
│   │   ├── mod_mul.sv         # 1-cycle registered modular multiplier
│   │   ├── mod_add.sv         # Constant-time modular adder
│   │   └── mod_sub.sv         # Constant-time modular subtractor
│   └── ntt/                   # Person 1: NTT Core Architecture
│       ├── butterfly.sv       # Cooley-Tukey butterfly datapath
│       ├── ntt_memory.sv      # True Dual-Port 256x12-bit Block RAM
│       ├── twiddle_rom.sv     # 128 verified FIPS 203 twiddle factors ROM
│       ├── ntt_controller.sv  # 5-state FSM sequencer & address generator
│       └── ntt_core.sv        # Top-level integrated accelerator core
│
├── tb/
│   ├── arith/                 # Person 2: Arithmetic Unit Testbenches
│   │   ├── barrett_reduce_tb.sv # 508 boundary & random reduction checks
│   │   ├── mod_mul_tb.sv        # 506 registered multiplier checks
│   │   ├── mod_add_tb.sv        # 506 modular adder checks
│   │   └── mod_sub_tb.sv        # 507 modular subtractor checks
│   ├── ntt/                   # Person 1: Architecture Unit Testbenches
│   │   ├── butterfly_tb.sv      # 110 butterfly datapath checks
│   │   ├── memory_tb.sv         # 458 dual-port RAM checks
│   │   ├── twiddle_rom_tb.sv    # 231 independent twiddle checks
│   │   ├── ntt_controller_tb.sv # 896 butterfly address checks
│   │   ├── ntt_core_tb.sv       # 15 golden vector tests (3,840 coefficients)
│   │   └── ntt_core_intt_tb.sv  # 15 inverse-NTT vectors + NTT->INTT round trips
│   └── system/                # Person 3: System-Level Testbenches
│       └── system_top_tb.sv     # Multi-packet streaming & dynamic reset recovery
│
├── report/                    # Final Submission Deliverables (Teacher Deck)
│   ├── presentation_slides.html # Interactive 16:9 slide presentation deck
│   ├── FINAL_PROJECT_REPORT.md  # Comprehensive technical research report
│   ├── waveforms/
│   │   └── ntt_simulation_waveform.png # High-res EDA simulation waveform
│   ├── schematics/
│   │   └── gate_level_netlist.png      # Synthesized gate-level netlist schematic
│   └── diagrams/
│       └── system_flowchart_block_diagram.png # Architecture flowchart
│
├── python/
│   └── reference/
│       └── mlkem_ntt_ref.py   # Golden Python reference & vector generator
│
├── vectors/                   # 15 golden NTT (vec_*) + 15 golden INTT (intt_*) hex vectors
│
├── scripts/
│   ├── run_regression.sh      # Full open-source regression (Icarus / Verilator), used by CI
│   ├── run_person2_person3_regression.bat # 1-click full project regression (Win)
│   ├── run_all_tests.bat      # 1-click architecture test suite (Win)
│   ├── run_all_tests.sh       # 1-click architecture test suite (Linux)
│   ├── synth.tcl              # Vivado FPGA synthesis script
│   ├── constraints.xdc        # 100 MHz timing constraint
│   ├── generate_waveform_image.py  # High-definition waveform plot generator
│   └── generate_schematic_image.py # Publication-quality schematic generator
│
├── docs/                      # Synthesis and Interface Documentation
│   ├── netlist_gate_level.v   # Exported gate-level functional Verilog netlist
│   ├── utilization_synth.rpt  # Vivado resource utilization report
│   ├── timing_synth.rpt       # Vivado timing summary report
│   ├── power_synth.rpt        # Vivado power estimation report
│   ├── architecture.md        # Detailed theory and microarchitecture
│   └── interface.md           # Frozen module interface contract
│
├── GETTING_STARTED.md         # Step-by-step user and setup guide
└── README.md
```

---

## 4. FPGA Synthesis Results (Xilinx Artix-7 `xc7a100tcsg324-1`)

Synthesized with **Vivado 2018.3** in Out-Of-Context mode with production Barrett reduction:

| Resource Type | Used | Available | Utilization |
| :--- | :--- | :--- | :--- |
| **Slice LUTs** | **189** | 63,400 | **0.30%** |
| **Slice Registers (FF)** | **40** | 126,800 | **0.03%** |
| **Block RAM Tile (RAMB18E1)** | **1** | 270 | **0.37%** |
| **DSP Slices (DSP48E1)** | **4** | 240 | **1.67%** |
| **F7 Muxes** | **12** | 31,700 | **0.04%** |

* **Latency:** Exactly **3,585 clock cycles** ($35.85\ \mu\text{s}$ @ 100 MHz).
* **Throughput:** **$27,894\text{ transforms/second}$**.

---

## 5. Verification Matrix Summary

| Test Suite | File | Checks Run | Result |
| :--- | :--- | :--- | :--- |
| **Barrett Reduction** | `tb/arith/barrett_reduce_tb.sv` | 508 checks | **PASS (100%)** |
| **Modular Multiplier** | `tb/arith/mod_mul_tb.sv` | 506 checks | **PASS (100%)** |
| **Modular Adder** | `tb/arith/mod_add_tb.sv` | 506 checks | **PASS (100%)** |
| **Modular Subtractor** | `tb/arith/mod_sub_tb.sv` | 507 checks | **PASS (100%)** |
| **Butterfly Datapath** | `tb/ntt/butterfly_tb.sv` | 110 checks | **PASS (100%)** |
| **TDP Coefficient Memory**| `tb/ntt/memory_tb.sv` | 458 checks | **PASS (100%)** |
| **Twiddle Factor ROM** | `tb/ntt/twiddle_rom_tb.sv` | 231 checks | **PASS (100%)** |
| **FSM Controller** | `tb/ntt/ntt_controller_tb.sv` | 896 checks | **PASS (100%)** |
| **Full NTT Core (15 Vectors)**| `tb/ntt/ntt_core_tb.sv` | 3,840 coeffs | **PASS (100%)** |
| **System Stress & Recovery**| `tb/system/system_top_tb.sv` | 2,560 coeffs | **PASS (100%)** |

---

| **Inverse NTT + Round Trip** | `tb/ntt/ntt_core_intt_tb.sv` | 15 INTT vectors + 5 NTT→INTT round trips | **PASS (100%)** |

The controller testbench now checks the forward **and** inverse schedules (3 × 896 butterflies), and the butterfly testbench adds 107 Gentleman-Sande checks (217 total).

---

## 6. How to Run

### Open-Source Regression (Linux / macOS / WSL, no Vivado needed)
```bash
sudo apt install -y iverilog verilator   # once
make                                     # all 11 testbenches on Icarus Verilog
make test T=ntt_core_intt_tb             # a single testbench
make lint                                # Verilator lint of the RTL
make vectors                             # regenerate golden NTT/INTT vectors
```
Every push and pull request runs the same regression on GitHub Actions (`.github/workflows/regression.yml`).

### 1-Click Complete Project Regression (Windows)
```cmd
scripts\run_person2_person3_regression.bat
```

---

## 7. Inverse NTT Mode (FIPS 203 Algorithm 10)

`ntt_core` has an `inverse` input that is sampled together with `start`:

| `inverse` | Transform | Butterfly | Twiddle order |
| :---: | :--- | :--- | :--- |
| 0 | Forward NTT (Algorithm 9) | Cooley-Tukey: `a+ζb`, `a−ζb` | `zetas[1] → zetas[127]`, len 128 → 2 |
| 1 | Inverse NTT (Algorithm 10) | Gentleman-Sande: `a+b`, `ζ(b−a)` | `zetas[127] → zetas[1]`, len 2 → 128 |

The final multiplication by $128^{-1} = 3303 \pmod{3329}$ is folded into the last inverse stage (the butterfly scales `a+b` by 3303 and uses $\zeta_1 \cdot 3303 = 1652$ as the twiddle), so the inverse transform takes the same **3,585 cycles** as the forward one with no extra pass over memory. The result stays in coefficient memory, so `NTT → (pointwise multiply) → INTT` can run back to back without reloading, which is the polynomial multiplication used by ML-KEM.

> **Note on synthesis numbers:** the utilization table in Section 4 was produced by Vivado for the forward-only design. The inverse mode adds one more 12×12 modular multiplier (≈1 DSP48E1) plus a few muxes. Re-run `make synth` (or `scripts/synth.tcl`) in Vivado to refresh `docs/*_synth.rpt`.

### Technical Design Report
The full engineering write-up (architecture, verification results, synthesis and timing analysis, open issues and roadmap) is in
[`report/NTT_Accelerator_Technical_Design_Report.pdf`](report/NTT_Accelerator_Technical_Design_Report.pdf).
Its source and figure scripts are in `report/technical/`; rebuild it with `make report`.

### Viewing the Presentation Slide Deck
Open `report/presentation_slides.html` in any web browser (Chrome, Edge, Firefox).
To print or export to PDF, press **Ctrl+P** $\to$ **Save as PDF** (16:9 widescreen slides).
