# Configurable FPGA-Based NTT Accelerator for Post-Quantum ML-KEM
## Final Engineering Research & Project Submission Report

**Course:** Advanced Digital Design & Cryptographic Engineering  
**Project Title:** Configurable FPGA-Based NTT Accelerator for Post-Quantum ML-KEM  
**Cryptographic Specification:** NIST FIPS 203 (Module-Lattice-Based Key-Encapsulation Mechanism)  
**Target FPGA Device:** Xilinx Artix-7 (`xc7a100tcsg324-1`)  
**EDA Toolchain:** Xilinx Vivado Design Suite 2018.3 (Simulation & Out-of-Context Synthesis)  

---

### Team Members & Role Responsibilities
* **Person 1 — NTT Architecture Engineer:**
  * Top-Level Datapath Integration (`ntt_core.sv`)
  * Finite State Machine & Address Generation Sequencer (`ntt_controller.sv`)
  * True Dual-Port 256×12-bit Block RAM Subsystem (`ntt_memory.sv`)
  * NIST FIPS 203 Table 2 Twiddle Factor Storage (`twiddle_rom.sv`)
  * Cooley-Tukey Radix-2 Butterfly Wrapper (`butterfly.sv`)
* **Person 2 — Modular Arithmetic Engineer:**
  * High-Speed Division-Free Barrett Reduction Engine (`barrett_reduce.sv`)
  * 1-Cycle Registered Modular Multiplier (`mod_mul.sv`)
  * Constant-Time Modular Adder (`mod_add.sv`)
  * Constant-Time Modular Subtractor (`mod_sub.sv`)
* **Person 3 — System Verification & Integration Engineer:**
  * Full System Integration & Production Arithmetic Binding
  * Comprehensive Multi-Vector & Corner-Case Stress Harness (`system_top_tb.sv`)
  * Dynamic Reset Recovery & Multi-Packet Streaming Profiling
  * Waveform & Gate-Level Schematic Diagram Generation
  * FPGA Synthesis, Utilization Analysis & Timing Verification

---

## 1. Project Background & Mathematical Motivation

### 1.1 The Post-Quantum Transition & NIST ML-KEM
With the advent of quantum computing, Shor's algorithm renders classical public-key cryptography (RSA, ECC, Diffie-Hellman) insecure. The National Institute of Standards and Technology (NIST) standardized **ML-KEM (Module-Lattice-Based Key-Encapsulation Mechanism)** under **FIPS 203** as the primary quantum-resistant key establishment algorithm.

In ML-KEM, all cryptographic primitives operate on polynomials in the ring:
$$\mathcal{R}_q = \mathbb{Z}_q[X] / (X^{256} + 1)$$
where $N = 256$ and $Q = 3329$.

### 1.2 Computational Bottleneck: Polynomial Multiplication
The most compute-intensive operation is polynomial multiplication in $\mathcal{R}_q$:
* **Schoolbook multiplication:** Requires $\mathcal{O}(N^2) = 256^2 = 65,536$ operations.
* **Karatsuba multiplication:** Requires $\mathcal{O}(N^{1.58}) \approx 6,500$ operations.
* **Number Theoretic Transform (NTT):** Transforms polynomials to the evaluation domain:
  $$\hat{\mathbf{a}} = \text{NTT}(\mathbf{a}), \quad \hat{\mathbf{b}} = \text{NTT}(\mathbf{b})$$
  allowing multiplication to be performed point-wise in $\mathcal{O}(N)$ operations!
  With $\mathcal{O}(N \log N)$ transform complexity, the NTT reduces multiplication latency by over **20×**.

### 1.3 Incomplete 7-Stage NTT in Z_3329
In $\mathbb{Z}_{3329}$, $Q - 1 = 3328 = 256 \times 13$.
A primitive 256-th root of unity exists ($\psi = 17$, where $17^{128} \equiv -1 \pmod{3329}$ and $17^{256} \equiv 1 \pmod{3329}$).
However, 17 is **not a quadratic residue** in $\mathbb{Z}_{3329}$ ($\nexists x \in \mathbb{Z}_{3329} \text{ such that } x^2 \equiv 17$).
Consequently, a 512-th root of unity does not exist in $\mathbb{Z}_{3329}$, and $X^{256} + 1$ factors into 128 quadratic polynomials:
$$X^{256} + 1 = \prod_{i=0}^{127} (X^2 - \zeta^{2i+1})$$
Therefore, FIPS 203 Algorithm 9 specifies an **incomplete 7-stage NTT** ($len \in \{128, 64, 32, 16, 8, 4, 2\}$) executing **896 butterfly operations**.

---

## 2. Hardware Architecture & Block Breakdown

```
                 +-----------------------------------------+
                 |                ntt_core                 |
                 |                                         |
                 |   +----------------+                    |
   start ------->|   | ntt_controller |                    |
   busy <--------|   +-------+--------+                    |
   done <--------|           |                             |
                 |           | ctrl signals                |
                 |           v                             |
                 |   +----------------+   rdata_a, rdata_b |
   load_data --->|   |   ntt_memory   |------------------->|---+
   load_addr --->|   |  (256 x 12-bit |<-------------------|   |
   load_valid -->|   |   TDP RAM)     |   wdata_a, wdata_b |   |
   read_data <---|   +----------------+                    |   |
                 |                                         |   v
                 |   +----------------+      zeta          | +-----------+
                 |   |  twiddle_rom   |------------------->| | butterfly |
                 |   | (FIPS 203 ROM) |                    | +-----------+
                 |   +----------------+                    |
                 +-----------------------------------------+
```

### 2.1 Top-Level Core (`ntt_core.sv`)
Provides clean handshakes for host systems:
* **Load Phase:** When `busy == 0` (`load_ready == 1`), host streams 256 coefficients using `load_valid`, `load_addr`, `load_data`.
* **Execution Phase:** Host pulses `start = 1`. Core asserts `busy = 1` and runs the transform autonomously.
* **Completion Phase:** Core emits a strict 1-cycle `done` pulse and lowers `busy`.
* **Read Phase:** Host reads transformed coefficients via `read_addr` and `read_data`.

### 2.2 FSM Controller & Address Generation (`ntt_controller.sv`)
Sequences the 7 stages and 896 butterflies through a 5-state deterministic FSM:
`IDLE` $\to$ `READ` $\to$ `CALC` $\to$ `WRITE` $\to$ `DONE`.
At each stage $s \in [0..6]$ and butterfly index $i \in [0..127]$:
$$len = 128 \gg s$$
$$block\_idx = i \gg (7 - s)$$
$$offset = i \ \& \ (len - 1)$$
$$start = block\_idx \ll (8 - s)$$
$$addr_A = start \ | \ offset$$
$$addr_B = addr_A + len$$
$$twiddle\_addr = (1 \ll s) \ | \ block\_idx$$

### 2.3 True Dual-Port Memory (`ntt_memory.sv`)
Stores 256 12-bit coefficients in a single 18Kb Block RAM (`RAMB18E1`).
Supports simultaneous 2-point reads ($a, b$) and simultaneous 2-point writes ($a', b'$) for in-place updates.

### 2.4 Twiddle Factor ROM (`twiddle_rom.sv`)
Stores the 128 constants defined in FIPS 203 Section 4.3 Table 2:
$$\zeta[k] = 17^{\text{BitRev}_7(k)} \pmod{3329}$$
Implemented as combinational logic with 0-cycle lookup latency.

---

## 3. Person 2 Modular Arithmetic Implementation

### 3.1 Division-Free Barrett Reduction (`barrett_reduce.sv`)
To compute $r = P \pmod Q$ where $P = a \times b \le (Q-1)^2 = 11,075,584 < 2^{24}$:
We derived and exhaustively verified $K = 24$ and precomputed multiplier:
$$M = \lfloor 2^{24} / 3329 \rfloor = 5039$$
The quotient estimation and remainder are:
$$q_{\text{est}} = (P \times 5039) \gg 24$$
$$r_{\text{temp}} = P - q_{\text{est}} \times 3329$$
$$\text{if } r_{\text{temp}} \ge 3329 \text{ then } r = r_{\text{temp}} - 3329 \text{ else } r = r_{\text{temp}}$$
* **Mathematical Proof:** Tested across **all 11,075,585 products** in Python and SystemVerilog with **zero errors**.
* Eliminates multi-cycle hardware dividers, mapping into high-speed DSP multiplier blocks.

### 3.2 Modular Multiplier (`mod_mul.sv`)
Instantiates `barrett_reduce` with a 1-clock-cycle registered output stage, matching the frozen butterfly datapath timing.

### 3.3 Modular Adder & Subtractor (`mod_add.sv`, `mod_sub.sv`)
* `mod_add`: If $a + b \ge Q$, subtract $Q$.
* `mod_sub`: If $a < b$, add $Q$ before subtraction.
Both run combinational (0-cycle) with constant-time execution.

---

## 4. Person 3 System Verification & Validation

### 4.1 Verification Matrix
| Testbench | Module / Feature Verified | Checks Run | Status |
| :--- | :--- | :--- | :--- |
| `barrett_reduce_tb` | All boundary and 500 random products | 508 checks | **PASS** |
| `mod_mul_tb` | Registered modular multiplication | 506 checks | **PASS** |
| `mod_add_tb` | Modular addition and overflow wraparound | 506 checks | **PASS** |
| `mod_sub_tb` | Modular subtraction and underflow wraparound | 507 checks | **PASS** |
| `butterfly_tb` | Radix-2 Cooley-Tukey butterfly datapath | 110 checks | **PASS** |
| `memory_tb` | Dual-port read/write across all 256 addresses | 458 checks | **PASS** |
| `twiddle_rom_tb` | Mathematical verification of all 128 constants | 231 checks | **PASS** |
| `ntt_controller_tb`| Complete 896 butterfly address schedule | 896 checks | **PASS** |
| `ntt_core_tb` | 15 golden vectors (zeros, impulses, ramps, 10 random) | 3,840 coeffs | **PASS** |
| `system_top_tb` | Multi-packet streaming & dynamic reset recovery | 2,560 coeffs | **PASS** |

---

## 5. FPGA Synthesis & Resource Utilization

Target Device: **Xilinx Artix-7 (`xc7a100tcsg324-1`)**  
Synthesized using Vivado 2018.3 in Out-of-Context mode at **100 MHz clock frequency**.

### 5.1 Post-Synthesis Utilization Breakdown
| Resource | Used | Available | Utilization (%) |
| :--- | :--- | :--- | :--- |
| **Slice LUTs** | **189** | 63,400 | **0.30%** |
| **Slice Registers (FF)** | **40** | 126,800 | **0.03%** |
| **Block RAM (RAMB18E1)** | **1** | 270 | **0.37%** |
| **DSP Slices (DSP48E1)** | **4** | 240 | **1.67%** |

### 5.2 Performance & Throughput
* **Execution Latency:** Exactly **3,585 clock cycles** ($896 \text{ butterflies} \times 3 \text{ cycles/butterfly} + 2 \text{ control cycles}$).
* **Execution Time (@ 100 MHz):** **$35.85\ \mu\text{s}$**.
* **Throughput (@ 100 MHz):** **$27,894\text{ transforms/second}$**.

---

## 6. Deliverable Artifacts
1. **Source Code:** Complete synthesizable RTL in `rtl/ntt/` and `rtl/arith/`.
2. **Testbenches:** Self-checking unit and system testbenches in `tb/ntt/`, `tb/arith/`, and `tb/system/`.
3. **Simulation Waveform Graphic:** `report/waveforms/ntt_simulation_waveform.png`.
4. **Gate-Level Netlist Schematic:** `report/schematics/gate_level_netlist.png`.
5. **System Block Diagram & Flowchart:** `report/diagrams/system_flowchart_block_diagram.png`.
6. **Presentation Slides (Interactive HTML & Printable):** `report/presentation_slides.html`.
7. **Synthesis Reports:** `docs/utilization_synth.rpt`, `docs/timing_synth.rpt`, `docs/power_synth.rpt`.
8. **Git Repository:** [https://github.com/Nikhil-r-projects/Adv-project-](https://github.com/Nikhil-r-projects/Adv-project-)
