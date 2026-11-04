#!/usr/bin/env python3
"""
File: scripts/generate_schematic_image.py
Description:
  Generates publication-quality schematic diagrams for the project:
  1. Gate-level netlist schematic (matching Slide 10 of friend's report)
  2. Architecture block diagram & FSM flowchart (matching Slide 5 of friend's report)
"""

import matplotlib.pyplot as plt
import matplotlib.patches as patches
import os

def render_gate_level_netlist(output_png="report/schematics/gate_level_netlist.png"):
    os.makedirs(os.path.dirname(output_png), exist_ok=True)
    fig, ax = plt.subplots(figsize=(16, 9), facecolor="#ffffff")
    ax.set_facecolor("#ffffff")
    ax.set_xlim(0, 100)
    ax.set_ylim(0, 100)
    ax.axis("off")

    # Outer border (matching Slide 10 border box)
    ax.add_patch(patches.Rectangle((2, 2), 96, 96, fill=False, edgecolor="#000000", lw=2))

    # Color palette
    box_fill = "#f8fafc"
    box_edge = "#22c55e" # Emerald green matching Vivado schematic
    net_col  = "#16a34a" # Green netlist routing
    pin_col  = "#475569"
    text_col = "#0f172a"

    # Function to draw a synthesized cell box
    def draw_cell(x, y, w, h, label, sublabel=""):
        ax.add_patch(patches.Rectangle((x, y), w, h, facecolor=box_fill, edgecolor=box_edge, lw=1.5, zorder=2))
        ax.text(x + w/2, y + h/2 + (1.0 if sublabel else 0), label, color=text_col, fontsize=9.5, fontweight="bold", ha="center", va="center", zorder=3)
        if sublabel:
            ax.text(x + w/2, y + h/2 - 1.8, sublabel, color="#64748b", fontsize=7.5, ha="center", va="center", zorder=3)
        # Pins
        ax.plot([x, x - 1.2], [y + h*0.3, y + h*0.3], color=pin_col, lw=1.2)
        ax.plot([x, x - 1.2], [y + h*0.7, y + h*0.7], color=pin_col, lw=1.2)
        ax.plot([x + w, x + w + 1.2], [y + h*0.5, y + h*0.5], color=pin_col, lw=1.2)

    # 1. Inputs on left side
    inputs = ["clk", "rst", "start", "load_valid", "load_addr[7:0]", "load_data[11:0]", "read_addr[7:0]"]
    for i, inp in enumerate(inputs):
        iy = 82 - i * 11
        ax.plot([4, 12], [iy, iy], color=net_col, lw=1.5)
        ax.text(3.5, iy, inp, color=text_col, fontsize=9, fontweight="bold", ha="right", va="center", family="monospace")

    # 2. Submodule Macro Blocks
    # ntt_controller
    ax.add_patch(patches.Rectangle((15, 52), 22, 38, facecolor="#f0fdf4", edgecolor=box_edge, lw=2, zorder=2))
    ax.text(26, 86, "ntt_controller", color="#166534", fontsize=11, fontweight="bold", ha="center")
    # Controller internal logic cells
    draw_cell(18, 73, 7, 6, "FSM_FFs", "3x FDRE")
    draw_cell(18, 63, 7, 6, "STAGE_CNT", "3-bit Reg")
    draw_cell(18, 54, 7, 6, "BFLY_CNT", "7-bit Reg")
    draw_cell(28, 68, 7, 7, "ADDR_GEN", "LUT Logic")

    # ntt_memory (Block RAM)
    ax.add_patch(patches.Rectangle((44, 52), 22, 38, facecolor="#eff6ff", edgecolor="#3b82f6", lw=2, zorder=2))
    ax.text(55, 86, "ntt_memory", color="#1e40af", fontsize=11, fontweight="bold", ha="center")
    draw_cell(48, 63, 14, 16, "RAMB18E1", "256 x 12-bit TDP")

    # twiddle_rom
    ax.add_patch(patches.Rectangle((15, 8), 22, 36, facecolor="#fefce8", edgecolor="#eab308", lw=2, zorder=2))
    ax.text(26, 40, "twiddle_rom", color="#854d0e", fontsize=11, fontweight="bold", ha="center")
    draw_cell(18, 22, 16, 12, "ZETA_TABLE", "128 x 12-bit ROM")

    # butterfly datapath (Contains mod_mul, barrett_reduce, mod_add, mod_sub)
    ax.add_patch(patches.Rectangle((44, 8), 44, 38, facecolor="#fdf4ff", edgecolor="#a855f7", lw=2, zorder=2))
    ax.text(66, 42, "butterfly datapath", color="#6b21a8", fontsize=11, fontweight="bold", ha="center")
    
    # Inside butterfly:
    # mod_mul & barrett
    draw_cell(48, 26, 16, 11, "mod_mul", "12x12 DSP48E1")
    draw_cell(48, 12, 16, 10, "barrett_reduce", "3x DSP + Shift")
    draw_cell(70, 26, 14, 10, "mod_add", "LUT Adder")
    draw_cell(70, 12, 14, 10, "mod_sub", "LUT Subtractor")

    # 3. Interconnect Wiring (Green circuit tracks with 90-degree bends)
    # Controller to Memory
    ax.plot([37, 41, 41, 44], [75, 75, 75, 75], color=net_col, lw=1.5) # addr_a
    ax.plot([37, 42, 42, 44], [68, 68, 68, 68], color=net_col, lw=1.5) # addr_b
    ax.plot([37, 43, 43, 44], [60, 60, 60, 60], color=net_col, lw=1.5) # mem_we

    # Controller to Twiddle ROM
    ax.plot([26, 26], [52, 44], color=net_col, lw=1.5) # twiddle_addr

    # Memory to Butterfly
    ax.plot([66, 68, 68, 70], [75, 75, 31, 31], color=net_col, lw=1.5) # rdata_a -> a_in
    ax.plot([66, 46, 46, 48], [68, 68, 31, 31], color=net_col, lw=1.5) # rdata_b -> b_in

    # Twiddle ROM to Butterfly (mod_mul)
    ax.plot([37, 42, 42, 48], [28, 28, 28, 28], color=net_col, lw=1.5) # zeta -> b

    # mod_mul to barrett to add/sub
    ax.plot([56, 56], [26, 22], color=net_col, lw=1.5) # prod
    ax.plot([64, 67, 67, 70], [17, 17, 28, 28], color=net_col, lw=1.5) # t -> add
    ax.plot([64, 67, 67, 70], [17, 17, 16, 16], color=net_col, lw=1.5) # t -> sub

    # Butterfly write back to memory
    ax.plot([84, 91, 91, 66], [31, 31, 80, 80], color=net_col, lw=1.5) # a_out -> wdata_a
    ax.plot([84, 93, 93, 66], [17, 17, 72, 72], color=net_col, lw=1.5) # b_out -> wdata_b

    # 4. Outputs on right side
    outputs = [("busy", 85), ("done", 75), ("load_ready", 65), ("read_data[11:0]", 55)]
    for out_name, oy in outputs:
        ax.plot([91, 96], [oy, oy], color=net_col, lw=1.5)
        ax.text(96.5, oy, out_name, color=text_col, fontsize=9.5, fontweight="bold", ha="left", va="center", family="monospace")

    plt.tight_layout()
    plt.savefig(output_png, dpi=300, facecolor=fig.get_facecolor(), bbox_inches="tight")
    plt.close()
    print(f"Gate level netlist schematic rendered to: {output_png}")

def render_block_diagram(output_png="report/diagrams/system_flowchart_block_diagram.png"):
    os.makedirs(os.path.dirname(output_png), exist_ok=True)
    fig, ax = plt.subplots(figsize=(16, 9), facecolor="#f8fafc")
    ax.set_facecolor("#f8fafc")
    ax.set_xlim(0, 100)
    ax.set_ylim(0, 100)
    ax.axis("off")

    # Title Banner
    ax.text(50, 95, "ML-KEM NTT Accelerator — Functional Architecture & FSM Flowchart",
            color="#0f172a", fontsize=15, fontweight="bold", ha="center")

    def draw_node(x, y, w, h, text, shape="rect", color="#22c55e", text_color="#ffffff", subtext=""):
        if shape == "round":
            box = patches.FancyBboxPatch((x-w/2, y-h/2), w, h, boxstyle="round,pad=0.3,rounding_size=1.5",
                                         facecolor=color, edgecolor="none", zorder=2)
            ax.add_patch(box)
        elif shape == "diamond":
            pts = [[x, y + h/2], [x + w/2, y], [x, y - h/2], [x - w/2, y]]
            poly = patches.Polygon(pts, closed=True, facecolor=color, edgecolor="none", zorder=2)
            ax.add_patch(poly)
        else: # rect
            box = patches.Rectangle((x-w/2, y-h/2), w, h, facecolor=color, edgecolor="none", zorder=2)
            ax.add_patch(box)

        ax.text(x, y + (0.8 if subtext else 0), text, color=text_color, fontsize=9.5, fontweight="bold", ha="center", va="center", zorder=3)
        if subtext:
            ax.text(x, y - 1.2, subtext, color=text_color, fontsize=7.5, ha="center", va="center", zorder=3)

    # Flowchart Blocks (matching Slide 5 structure)
    # Start
    draw_node(50, 88, 18, 6, "Start (clk, rst)", shape="round", color="#059669")

    # Reset condition
    draw_node(50, 77, 16, 7, "rst == 1?", shape="diamond", color="#f43f5e")
    ax.annotate("", xy=(50, 80.5), xytext=(50, 85), arrowprops=dict(arrowstyle="->", lw=1.5, color="#334155"))

    # Reset Action
    draw_node(80, 77, 20, 6, "Initialize FSM to IDLE\nClear registers", shape="round", color="#0d9488")
    ax.annotate("Yes", xy=(70, 77), xytext=(58, 77), arrowprops=dict(arrowstyle="->", lw=1.5, color="#334155"),
                ha="center", va="bottom", fontsize=8.5, fontweight="bold")

    # Sample Host Inputs
    draw_node(50, 66, 22, 6, "Load Coefficients\n(load_valid == 1)", shape="round", color="#0284c7")
    ax.annotate("No", xy=(50, 69), xytext=(50, 73.5), arrowprops=dict(arrowstyle="->", lw=1.5, color="#334155"),
                ha="right", va="center", fontsize=8.5, fontweight="bold")

    # Start trigger
    draw_node(50, 56, 16, 7, "start == 1?", shape="diamond", color="#e11d48")
    ax.annotate("", xy=(50, 59.5), xytext=(50, 63), arrowprops=dict(arrowstyle="->", lw=1.5, color="#334155"))

    # 4 Parallel/Sequential Architectural Phases
    # Phase 1: Controller Address Generation
    draw_node(18, 41, 22, 12, "Address Sequencer", shape="round", color="#3b82f6",
              subtext="len = 128 >> stage\naddr_a = start | offset\naddr_b = addr_a + len\nzeta_idx = (1<<s) | block")

    # Phase 2: Memory Read / Write
    draw_node(40, 41, 18, 12, "ntt_memory", shape="round", color="#6366f1",
              subtext="True Dual-Port BRAM\nSimultaneous 2-pt read\nSimultaneous 2-pt write\n1-cycle read latency")

    # Phase 3: Twiddle Factor ROM
    draw_node(62, 41, 18, 12, "twiddle_rom", shape="round", color="#d97706",
              subtext="FIPS 203 Table 2\nzeta = 17^BitRev_7(k)\n0-cycle lookup\n128 Constants")

    # Phase 4: Cooley-Tukey Butterfly
    draw_node(84, 41, 20, 12, "Butterfly Datapath", shape="round", color="#8b5cf6",
              subtext="t = (b * zeta) mod Q\n(Barrett Reduction)\na' = (a + t) mod Q\nb' = (a - t) mod Q")

    # Branch lines from Start to 4 phases
    ax.plot([50, 18, 18], [52.5, 52.5, 47], color="#334155", lw=1.5)
    ax.plot([50, 40, 40], [52.5, 52.5, 47], color="#334155", lw=1.5)
    ax.plot([50, 62, 62], [52.5, 52.5, 47], color="#334155", lw=1.5)
    ax.plot([50, 84, 84], [52.5, 52.5, 47], color="#334155", lw=1.5)

    # Next Butterfly / Stage Decision
    draw_node(50, 23, 22, 8, "bfly == 127 &&\nstage == 6?", shape="diamond", color="#ea580c")
    ax.annotate("", xy=(50, 27), xytext=(50, 35), arrowprops=dict(arrowstyle="->", lw=1.5, color="#334155"))

    # Loop back (No)
    ax.annotate("No: Next Bfly / Stage", xy=(18, 35), xytext=(39, 23),
                arrowprops=dict(arrowstyle="->", lw=1.5, color="#ea580c", connectionstyle="arc3,rad=-0.2"),
                fontsize=8.5, fontweight="bold", color="#ea580c")

    # Completion / Done (Yes)
    draw_node(50, 9, 24, 7, "Emit 1-Cycle DONE Pulse\nbusy = 0; Ready to Read", shape="round", color="#15803d")
    ax.annotate("Yes (896 bflies complete)", xy=(50, 12.5), xytext=(50, 19),
                arrowprops=dict(arrowstyle="->", lw=1.5, color="#15803d"),
                ha="center", va="center", fontsize=8.5, fontweight="bold", color="#15803d")

    plt.tight_layout()
    plt.savefig(output_png, dpi=300, facecolor=fig.get_facecolor(), bbox_inches="tight")
    plt.close()
    print(f"System block diagram and flowchart rendered to: {output_png}")

if __name__ == "__main__":
    render_gate_level_netlist()
    render_block_diagram()
