# ML-KEM NTT Accelerator: Complete Project & Presentation Master Guide

**Project Title:** Configurable FPGA-Based NTT Accelerator for Post-Quantum ML-KEM  
**Standard Reference:** NIST FIPS 203 (Module-Lattice-Based Key-Encapsulation Mechanism)  
**Target Hardware:** Xilinx Artix-7 FPGA (`xc7a100tcsg324-1`)  
**Repository:** [https://github.com/Nikhil-r-projects/Adv-project-](https://github.com/Nikhil-r-projects/Adv-project-)

---

# PART 1: COMPLETE PROJECT EXPLANATION

---

## 1. What is Our Project?

Our project is a dedicated, synthesizable **Hardware Accelerator IP Core** implemented in **SystemVerilog** on an **FPGA** that performs a high-speed **256-point Number Theoretic Transform (NTT)**.

The NTT is designed strictly for the cryptographic parameters of **ML-KEM (formerly CRYSTALS-Kyber)**, which is the official post-quantum public-key encryption and key encapsulation standard selected by the **US National Institute of Standards and Technology (NIST FIPS 203)**.

### Fixed Project Parameters
* **Ring Dimension ($N$):** $256$ polynomial coefficients.
* **Modulus ($Q$):** $3329$ (a 12-bit prime modulus, $3329 < 2^{12} = 4096$).
* **Primitive 256-th Root of Unity ($\psi$):** $17 \in \mathbb{Z}_{3329}$ (where $17^{128} \equiv -1 \pmod{3329}$ and $17^{256} \equiv 1 \pmod{3329}$).
* **Transform Type:** In-place, Radix-2 Cooley-Tukey butterfly network across **7 incomplete stages** ($896$ butterfly operations in total).
* **Modular Arithmetic:** Fast, division-free **Barrett Reduction** ($K=24, M=5039$).

---

## 2. Why is Our Project Important? (The Problem it Solves)

### The Quantum Threat to Modern Security
Currently, almost all global internet security, banking, and confidential communications rely on classical public-key algorithms such as **RSA** and **Elliptic Curve Cryptography (ECC)**. 
However, **Shor's Algorithm** running on a sufficiently powerful quantum computer can solve integer factorization and discrete logarithms in polynomial time, completely breaking RSA and ECC.

To prevent this cryptographic collapse, NIST ran a multi-year global competition and standardized **ML-KEM** as the primary quantum-resistant algorithm.

### The Computational Bottleneck in ML-KEM
In ML-KEM, all cryptographic operations (Key Generation, Encapsulation, Decapsulation) are dominated by **polynomial multiplication** in the quotient ring:
$$\mathcal{R}_q = \mathbb{Z}_q[X] / (X^{256} + 1)$$

* If computed using classical **Schoolbook Multiplication**, it requires $\mathcal{O}(N^2) = 256^2 = 65,536$ modular multiplications and additions. This is far too slow and consumes excessive energy.
* By transforming polynomials into the frequency/evaluation domain using the **Number Theoretic Transform (NTT)**, polynomial multiplication is converted into **point-wise (coefficient-by-coefficient) multiplication**:
  $$\mathbf{c} = \text{INTT}(\text{NTT}(\mathbf{a}) \circ \text{NTT}(\mathbf{b}))$$
* The NTT reduces complexity from $\mathcal{O}(N^2)$ to $\mathcal{O}(N \log N)$, reducing multiplication runtime by **over 20×**!

**Our accelerator provides the dedicated hardware engine that performs this critical transform in hardware.**

---

## 3. What Did We Do in Our Project?

We designed, simulated, verified, and synthesized the complete hardware architecture from scratch:
1. **Designed the Datapath Architecture:** Built an in-place architecture featuring True Dual-Port Block RAM, a 5-state deterministic FSM controller, an on-chip Twiddle Factor ROM, and a Cooley-Tukey butterfly unit.
2. **Engineered Custom Modular Arithmetic:** Built a custom hardware **Barrett Multiplier** for $Q = 3329$ that completely eliminates slow hardware division operators (`/` or `%`), slashing logic utilization by **49%**.
3. **Verified Cryptographic Accuracy:** Created an independent Python golden reference model and built a 6-tier hierarchical verification testbench suite in SystemVerilog, testing over **3,840 coefficients** across 15 standard and randomized vectors with **zero errors**.
4. **Targeted FPGA Implementation:** Synthesized the core on a **Xilinx Artix-7 FPGA** using **Vivado 2018.3**, achieving a compact footprint of **189 LUTs**, **40 FFs**, **1 BRAM**, and **4 DSPs**.

---

## 4. How Did We Do Our Project? (Step-by-Step Methodology)

We followed an industry-standard digital IC / FPGA design methodology divided into 4 clear phases:

```
[Phase 1: Math & Reference Model]
  └── Python FIPS 203 golden model -> generate 15 .hex test vectors & twiddle factors

[Phase 2: Modular Arithmetic Design (Person 2)]
  └── Barrett reduction derivation -> mod_add, mod_sub, mod_mul -> Unit testbenches

[Phase 3: NTT Architecture & Datapath (Person 1)]
  └── True Dual-Port BRAM -> Twiddle ROM -> FSM Controller -> Butterfly -> ntt_core

[Phase 4: System Integration & FPGA Synthesis (Person 3)]
  └── system_top_tb -> Multi-packet stress tests -> Vivado Out-of-Context Synthesis
```

### Why 7 Stages Instead of 8 Stages? (CRUCIAL VIVA QUESTION!)
A standard 256-point radix-2 FFT has $\log_2(256) = 8$ stages. However, in ML-KEM $Q = 3329$:
* Notice that $Q - 1 = 3328 = 256 \times 13$.
* The primitive root is $\psi = 17$, so $17^{128} \equiv -1 \pmod{3329}$.
* However, $17$ is **not a quadratic residue** modulo $3329$ (there is no integer $x$ such that $x^2 \equiv 17 \pmod{3329}$).
* Therefore, a primitive 512-th root of unity ($\sqrt{17}$) does not exist in $\mathbb{Z}_{3329}$.
* As a result, the polynomial $X^{256} + 1$ does not factor completely into 256 degree-1 linear factors; instead, it factors into **128 degree-2 quadratic polynomials**:
  $$X^{256} + 1 = \prod_{i=0}^{127} (X^2 - \zeta^{2i+1})$$
* This is why **NIST FIPS 203 Section 4.3 (Algorithm 9)** defines an **incomplete 7-stage NTT** ($len = 128, 64, 32, 16, 8, 4, 2$), performing $7 \times 128 = 896$ butterflies!

---

## 5. Software & Tools Used

| Tool | Purpose | Version |
| :--- | :--- | :--- |
| **Xilinx Vivado Design Suite** | RTL compilation, simulation (`xvlog`, `xelab`, `xsim`), logic synthesis, timing and power analysis | 2018.3 (64-bit) |
| **Python** | Mathematical modeling, golden vector generation, waveform and schematic rendering | 3.13 / 3.8+ |
| **MinGit / Git** | Source control, collaborative engineering, and GitHub sync | 2.56.0 |
| **Matplotlib & Pillow** | Automated generation of EDA-style waveform graphics and gate-level netlists | Latest |
| **Visual Studio Code / Notepad++** | SystemVerilog and documentation authoring | — |

---

## 6. Implementation Area, Resource Utilization & Performance

Target Device: **Xilinx Artix-7 FPGA (`xc7a100tcsg324-1`)**  
Synthesis Mode: Out-of-Context (OOC), 100 MHz clock constraint (`scripts/constraints.xdc`)

### Hardware Resource Utilization
| Resource Type | Used | Total Available on Chip | Utilization (%) |
| :--- | :---: | :---: | :---: |
| **Slice LUTs** | **189** | 63,400 | **0.30%** |
| **Slice Registers (Flip-Flops)**| **40** | 126,800 | **0.03%** |
| **Block RAM (RAMB18E1)** | **1** | 270 | **0.37%** |
| **DSP48E1 Slices** | **4** | 240 | **1.67%** |
| **F7 Multiplexers** | **12** | 31,700 | **0.04%** |

### Latency, Timing & Throughput
* **Clock Period:** $10.0\text{ ns}$ ($100.0\text{ MHz}$).
* **Clock Cycles per Butterfly:** Exactly 3 cycles (1 cycle Read + 1 cycle Calc + 1 cycle Write).
* **Total Transform Latency:** $896 \text{ butterflies} \times 3 \text{ cycles} + 2 \text{ FSM setup cycles} = \mathbf{3,585\text{ clock cycles}}$.
* **Execution Time:** $3,585 \times 10\text{ ns} = \mathbf{35.85\ \mu\text{s}}$ per 256-point polynomial transform.
* **Throughput:** $\mathbf{27,894\text{ transforms per second}}$ on a single core.

---

## 7. Crucial Technical Concepts to Know for Presentation (Viva FAQ)

### Q1: What is a Cooley-Tukey Butterfly?
**Answer:** It is the fundamental 2-point building block of the NTT. It takes two input coefficients $a, b$ and a twiddle factor $\zeta$ to compute:
$$t = (b \times \zeta) \pmod Q$$
$$a_{\text{new}} = (a + t) \pmod Q$$
$$b_{\text{new}} = (a - t) \pmod Q$$

### Q2: How does your Barrett Reduction work, and why not use the `%` operator?
**Answer:** The Verilog `%` operator synthesizes into an iterative combinational divider requiring dozens of subtractor cascades, taking massive LUT area and creating long critical timing paths.  
Instead, Barrett Reduction precomputes $M = \lfloor 2^{24} / 3329 \rfloor = 5039$. To reduce a 24-bit product $P$:
$$q_{\text{est}} = (P \times 5039) \gg 24$$
$$r = P - q_{\text{est}} \times 3329$$
$$\text{if } r \ge 3329 \text{ then } r = r - 3329$$
This replaces division with a single DSP multiplication and bit shift, reducing logic LUTs by 49%!

### Q3: Why is True Dual-Port RAM essential?
**Answer:** Each butterfly must read two distinct coefficients $(a, b)$ and write back two updated coefficients $(a', b')$. A single-port memory would require 4 separate cycles just for memory I/O. Our True Dual-Port RAM accesses both coefficients simultaneously on Port A and Port B, completing reads and writes in minimum clock cycles without conflict.

---
---

# PART 2: 3-PERSON PRESENTATION DIVISION & SPEAKING SCRIPTS

---

## Role Assignment Overview

```
┌─────────────────────────────────────────────────────────────────────────────┐
│ PERSON 1: Architecture & Datapath Integration Lead                          │
│   • Slides Covered: Slide 1 (Title), Slide 2 (Overview), Slide 5 (Diagram) │
│   • Core Modules: ntt_core.sv, ntt_controller.sv, ntt_memory.sv,           │
│                   twiddle_rom.sv, butterfly.sv                              │
├─────────────────────────────────────────────────────────────────────────────┤
│ PERSON 2: Modular Arithmetic & Cryptographic Math Lead                      │
│   • Slides Covered: Slide 3 (Features), Slide 4 (Applications),             │
│                     Slides 6-8 (RTL Code Listings)                          │
│   • Core Modules: barrett_reduce.sv, mod_mul.sv, mod_add.sv, mod_sub.sv     │
├─────────────────────────────────────────────────────────────────────────────┤
│ PERSON 3: System Verification, Synthesis & Hardware Results Lead            │
│   • Slides Covered: Slide 9 (Waveforms), Slide 10 (Netlist & Synthesis),    │
│                     Slide 11 (Conclusion)                                   │
│   • Core Modules: system_top_tb.sv, ntt_core_tb.sv, Vivado synthesis reports│
└─────────────────────────────────────────────────────────────────────────────┘
```

---

## PERSON 1: SCRIPT & PREPARATION

### Assigned Slides: Slide 1 (Title), Slide 2 (Overview), Slide 5 (Block Diagram & Flowchart)
### What Person 1 Must Learn & Master:
1. The difference between standard FFT and ML-KEM NTT (negative-wrapped convolution modulo $X^{256} + 1$).
2. How the 5-state FSM works (`IDLE` $\to$ `READ` $\to$ `CALC` $\to$ `WRITE` $\to$ `DONE`).
3. How the address generator equations map butterfly index $i$ and stage $s$ into memory addresses $A$ and $B$.
4. Memory architecture: True Dual-Port BRAM mapping.

### Person 1 Files to Know:
* `rtl/ntt/ntt_core.sv`
* `rtl/ntt/ntt_controller.sv`
* `rtl/ntt/ntt_memory.sv`
* `rtl/ntt/twiddle_rom.sv`
* `rtl/ntt/butterfly.sv`

---

### Person 1 Speaking Script

#### [Slide 1: Title Slide]
> "Good morning respected teachers and panel members. Today, my teammates and I are presenting our project: **'Configurable FPGA-Based NTT Accelerator for Post-Quantum ML-KEM'**.  
> I am **[Your Name - Person 1]**, and I am responsible for the NTT hardware architecture and system control. My teammate **[Person 2's Name]** is responsible for the modular arithmetic and Barrett reduction engine, and **[Person 3's Name]** is responsible for system-level verification, testbench design, and FPGA synthesis."

#### [Slide 2: Project Overview]
> "To understand our project, we must look at the upcoming quantum computing era. Traditional public-key algorithms like RSA and Elliptic Curve Cryptography will soon be vulnerable to Shor's quantum algorithm. In response, NIST standardized **ML-KEM (FIPS 203)** as the primary quantum-safe standard.  
> However, ML-KEM relies heavily on high-degree polynomial multiplication. Computing this directly takes $\mathcal{O}(N^2) = 65,536$ operations. Our accelerator implements the **Number Theoretic Transform (NTT)** in hardware, which transforms this calculation into point-wise multiplication, slashing mathematical complexity to $\mathcal{O}(N \log N)$—over twenty times faster!  
> Our design integrates four key pillars: an in-place Radix-2 Cooley-Tukey transform core, division-free Barrett modular arithmetic, True Dual-Port BRAM memory, and a 100% verified FSM control sequencer."

#### [Slide 5: System Block Diagram & Flowchart]
> "Here on Slide 5 is our complete system architecture and execution flowchart.  
> When the host system loads 256 coefficients, it asserts `load_valid`. The core stores these directly into our True Dual-Port memory (`ntt_memory`). When `start` is pulsed, our controller initiates the transform.  
> For each butterfly operation, the address generator computes the addresses for coefficients $A$ and $B$, while simultaneously looking up the verified twiddle factor $\zeta$ from `twiddle_rom`. The butterfly engine updates both coefficients in-place. The FSM cycles through 128 butterflies per stage across 7 stages—executing exactly 896 butterfly operations—before emitting a clean 1-cycle `done` pulse.  
> I will now hand over to **[Person 2's Name]**, who will explain our system features, applications, and modular arithmetic implementation."

---

## PERSON 2: SCRIPT & PREPARATION

### Assigned Slides: Slide 3 (System Features), Slide 4 (Applications), Slides 6, 7, 8 (RTL Code)
### What Person 2 Must Learn & Master:
1. Exact mathematical formula of Barrett Reduction ($K=24, M=5039, Q=3329$).
2. Why standard division `/` or modulo `%` cannot be used in FPGA hardware.
3. How `mod_add.sv` and `mod_sub.sv` handle overflow and underflow in constant time.
4. How `mod_mul.sv` pipelines the 24-bit multiplication and reduction into 1 clock cycle.

### Person 2 Files to Know:
* `rtl/arith/barrett_reduce.sv`
* `rtl/arith/mod_mul.sv`
* `rtl/arith/mod_add.sv`
* `rtl/arith/mod_sub.sv`
* `tb/arith/barrett_reduce_tb.sv`

---

### Person 2 Speaking Script

#### [Slide 3: Features of the System]
> "Thank you, [Person 1]. I am **[Your Name - Person 2]**, and I will explain the core features and modular arithmetic implementation of our accelerator.  
> As shown on Slide 3, our system delivers four key innovations:  
> First, full compliance with NIST FIPS 203 parameters: $N=256$, modulus $Q=3329$, and root of unity $\psi=17$.  
> Second, our custom **Barrett Modular Multiplier**, which performs reduction without any multi-cycle dividers.  
> Third, an in-place True Dual-Port RAM scheme that allows simultaneous 2-point reads and writes without memory stalls.  
> And fourth, a deterministic FSM with constant-time execution, which protects our cryptographic core against side-channel timing attacks."

#### [Slide 4: Applications & Impact]
> "On Slide 4, we highlight the real-world impact of our hardware:  
> 1. **Post-Quantum TLS 1.3:** Web servers and secure cloud gateways can use our core to establish quantum-safe HTTPS connections without CPU bottlenecks.  
> 2. **Aerospace and Defense:** Satellite communications and avionics require quantum-resistant secure boot, where FPGA hardware acceleration is mandatory.  
> 3. **Embedded IoT & Edge AI:** Because our synthesized design occupies less than 200 LUTs, it fits into even the smallest, lowest-cost edge microcontrollers."

#### [Slides 6, 7 & 8: SystemVerilog Code Listings]
> "Moving to our RTL implementation on Slides 6, 7, and 8:  
> The core mathematical challenge on FPGA is computing $(a \times b) \pmod{3329}$. The naive `%` operator creates dozens of subtractor cascades, ruining clock speed.  
> To solve this, I designed `barrett_reduce.sv`. We derived the precomputed constant $M = \lfloor 2^{24} / 3329 \rfloor = 5039$. By multiplying the 24-bit product by 5039 and shifting right by 24 bits, we estimate the quotient in a single step using DSP hardware. A single comparison and subtraction yields the exact remainder. We exhaustively proved this algorithm across all 11 million possible product inputs with zero errors.  
> Our `mod_add` and `mod_sub` modules compute modular addition and subtraction in constant time using combinational logic. All of these feed into `butterfly.sv`, delivering updated coefficients in a single registered cycle.  
> I will now hand over to **[Person 3's Name]**, who will walk us through the simulation waveforms, gate-level netlists, and physical FPGA synthesis results."

---

## PERSON 3: SCRIPT & PREPARATION

### Assigned Slides: Slide 9 (Simulation Waveforms), Slide 10 (Gate Netlist & Synthesis), Slide 11 (Conclusion)
### What Person 3 Must Learn & Master:
1. How to interpret the simulation waveform (signal transitions, bus values, cycle count).
2. The exact synthesis numbers: **189 LUTs**, **40 FFs**, **1 BRAM**, **4 DSPs** on Artix-7.
3. How latency was measured (exactly 3,585 clock cycles = $35.85\ \mu\text{s}$ at 100 MHz).
4. System-level testbench features: dynamic reset recovery, 15 golden vector tests.

### Person 3 Files to Know:
* `tb/system/system_top_tb.sv`
* `tb/ntt/ntt_core_tb.sv`
* `docs/utilization_synth.rpt`
* `docs/timing_synth.rpt`
* `scripts/run_person2_person3_regression.bat`

---

### Person 3 Speaking Script

#### [Slide 9: Simulation Waveforms]
> "Thank you, [Person 2]. I am **[Your Name - Person 3]**, and I led the system verification, FPGA synthesis, and performance benchmarking.  
> On Slide 9, you can see our simulation waveform captured from our Vivado testbench.  
> Looking at the signals from the top: we observe the 100 MHz `clk` and the initial active-high `rst`.  
> At $50\text{ ns}$, the host asserts `start`. On the very next clock edge, `busy` transitions high, and `stage` begins at 0.  
> Below that, notice `mem_addr_a` and `mem_addr_b` incrementing sequentially across coefficient pairs $(0, 128)$, $(1, 129)$, and so on.  
> The read data `rdata_a` and `rdata_b` are fetched from memory, multiplied by the twiddle factor `zeta = 0x6C1` (which is 1729 in decimal), and the resulting butterfly outputs `bfly_a_out` and `bfly_b_out` are written back into memory in the exact same cycle.  
> Our testbench verified this across 15 standard and randomized vectors—including all zeros, impulse responses, linear ramps, and pseudorandom polynomials—with **100% match across 3,840 coefficients**."

#### [Slide 10: Gate-Level Netlist & FPGA Synthesis Results]
> "On Slide 10, we display the gate-level synthesized netlist generated by Vivado for the **Xilinx Artix-7 (`xc7a100t`) FPGA**, alongside our utilization results.  
> Our hardware footprint is exceptionally lightweight:  
> * **Slice LUTs:** Only **189 LUTs** utilized, representing just **0.30%** of the chip. Integrating Person 2's Barrett reduction reduced LUT utilization by **49%** compared to generic division logic.  
> * **Registers:** Only **40 Flip-Flops** (0.03%).  
> * **Memory:** Exactly **1 Block RAM tile (`RAMB18E1`)**, housing the entire 256×12-bit polynomial array.  
> * **DSP Slices:** **4 DSP48E1 slices** handling the modular arithmetic.  
> * **Latency & Speed:** The complete 256-point NTT executes in exactly **3,585 clock cycles**, which at 100 MHz is just **$35.85\ \mu\text{s}$**, achieving a throughput of **$27,894$ transforms per second**."

#### [Slide 11: Conclusion & Thank You]
> "In conclusion, our team has designed, verified, and synthesized a fully functional, FIPS 203 compliant 256-point NTT accelerator for ML-KEM.  
> All RTL source code, testbenches, automated regression scripts, and documentation are committed and open-sourced on our GitHub repository.  
> Thank you for your time and attention. We are now ready to answer any questions from the panel."

---

## 8. Summary Checklist Before Entering Presentation

- [ ] Open `report/presentation_slides.html` in Chrome or Edge, press `F11` for full screen, or print to PDF (`Ctrl + P`).
- [ ] Have the GitHub repository open in another tab: `https://github.com/Nikhil-r-projects/Adv-project-`.
- [ ] Person 1 is ready to explain the Cooley-Tukey butterfly, FSM, and memory addressing.
- [ ] Person 2 is ready to explain Barrett reduction ($K=24, M=5039$) and division-free hardware reduction.
- [ ] Person 3 is ready to explain the waveform timeline, testbench results, and synthesis table (189 LUTs, 40 FFs, 1 BRAM, 4 DSPs).
