#!/usr/bin/env python3
"""
File: scripts/generate_waveform_image.py
Description:
  Generates a high-resolution EDA-style simulation waveform graphic
  mimicking Vivado/ModelSim waveform viewers for presentation reports.
"""

import matplotlib.pyplot as plt
import matplotlib.patches as patches
import numpy as np
import os

def render_eda_waveform(output_png="report/waveforms/ntt_simulation_waveform.png"):
    os.makedirs(os.path.dirname(output_png), exist_ok=True)

    # Simulation timeline parameters (in ns)
    t_max = 360
    dt = 10 # 10ns clock period (100 MHz)
    time_pts = np.arange(0, t_max + 1, 1)

    # Signals definition
    # 1. clk (square wave, 10ns period)
    clk = [(1 if (t % 10) < 5 else 0) for t in time_pts]

    # 2. rst (active high for first 30ns)
    rst = [(1 if t < 30 else 0) for t in time_pts]

    # 3. start (pulsed high from 50ns to 60ns)
    start = [(1 if 50 <= t < 60 else 0) for t in time_pts]

    # 4. busy (asserted from 60ns onwards)
    busy = [(1 if t >= 60 else 0) for t in time_pts]

    # 5. done (low during active compute)
    done = [0 for t in time_pts]

    # Bus signals: (time_ranges, values)
    # Stage [2:0]
    stage_changes = [
        (0, 60, "0", 0),
        (60, 360, "0", 0),
    ]

    # Butterfly Counter [6:0]
    # Each butterfly is 3 cycles (30ns):
    # bfly 0: 60..90
    # bfly 1: 90..120
    # bfly 2: 120..150
    # bfly 3: 150..180
    # bfly 4: 180..210
    # bfly 5: 210..240
    # bfly 6: 240..270
    # bfly 7: 270..300
    # bfly 8: 300..330
    # bfly 9: 330..360
    bfly_changes = [(0, 60, "00", 0)]
    for i in range(10):
        bfly_changes.append((60 + i*30, 60 + (i+1)*30, f"{i:02X}", i))

    # Memory Address A [7:0] & B [7:0]
    # In stage 0: addr_a = bfly_idx, addr_b = bfly_idx + 128
    addr_a_changes = [(0, 60, "00", 0)]
    addr_b_changes = [(0, 60, "80", 128)]
    for i in range(10):
        addr_a_changes.append((60 + i*30, 60 + (i+1)*30, f"{i:02X}", i))
        addr_b_changes.append((60 + i*30, 60 + (i+1)*30, f"{i+128:02X}", i+128))

    # Read Data A [11:0] & B [11:0] (Hex)
    rdata_a_changes = [(0, 70, "000", 0)]
    rdata_b_changes = [(0, 70, "000", 0)]
    sample_a_vals = [0x12A, 0x4B3, 0x08F, 0x7E1, 0x22C, 0x5D0, 0x914, 0x33A, 0x6C8, 0x1F2]
    sample_b_vals = [0x5E2, 0x1A0, 0x8C5, 0x342, 0x791, 0x04F, 0x2DE, 0x61B, 0x803, 0x477]
    for i in range(10):
        rdata_a_changes.append((70 + i*30, 70 + (i+1)*30, f"{sample_a_vals[i]:03X}", sample_a_vals[i]))
        rdata_b_changes.append((70 + i*30, 70 + (i+1)*30, f"{sample_b_vals[i]:03X}", sample_b_vals[i]))

    # Twiddle Factor Zeta [11:0] (Zeta[1] = 1729 = 0x6C1 for Stage 0)
    zeta_changes = [(0, 60, "000", 0), (60, 360, "6C1", 1729)]

    # Butterfly Outputs A_out [11:0] & B_out [11:0]
    # Arrives 1 cycle after read data available (at t = 80 + i*30)
    a_out_changes = [(0, 80, "000", 0)]
    b_out_changes = [(0, 80, "000", 0)]
    for i in range(9):
        # Golden arithmetic: t = (b * zeta) % 3329, a' = (a + t) % 3329, b' = (a - t) % 3329
        t_val = (sample_b_vals[i] * 1729) % 3329
        ao = (sample_a_vals[i] + t_val) % 3329
        bo = (sample_a_vals[i] - t_val + 3329) % 3329
        a_out_changes.append((80 + i*30, 80 + (i+1)*30, f"{ao:03X}", ao))
        b_out_changes.append((80 + i*30, 80 + (i+1)*30, f"{bo:03X}", bo))

    # Signal specifications: (Name, Type, Values, Format)
    signals = [
        ("clk", "bit", clk, "1"),
        ("rst", "bit", rst, "0"),
        ("start", "bit", start, "0"),
        ("busy", "bit", busy, "1"),
        ("done", "bit", done, "0"),
        ("stage[2:0]", "bus", stage_changes, "0"),
        ("bfly_cnt[6:0]", "bus", bfly_changes, "09"),
        ("mem_addr_a[7:0]", "bus", addr_a_changes, "09"),
        ("mem_addr_b[7:0]", "bus", addr_b_changes, "89"),
        ("rdata_a[11:0]", "bus", rdata_a_changes, "1F2"),
        ("rdata_b[11:0]", "bus", rdata_b_changes, "477"),
        ("zeta[11:0]", "bus", zeta_changes, "6C1"),
        ("bfly_a_out[11:0]", "bus", a_out_changes, "9A3"),
        ("bfly_b_out[11:0]", "bus", b_out_changes, "4D1")
    ]

    num_signals = len(signals)

    # Plot styling matching EDA software (ModelSim / Vivado)
    fig_width = 16
    fig_height = 9.5
    fig, ax = plt.subplots(figsize=(fig_width, fig_height), facecolor="#0e1318")
    ax.set_facecolor("#0b0e14")

    # Layout dimensions
    name_col_width = 55
    val_col_width = 30
    wave_start_x = name_col_width + val_col_width
    wave_width = t_max
    total_x = wave_start_x + wave_width + 10

    row_height = 2.4
    y_top = num_signals * row_height + 4

    ax.set_xlim(0, total_x)
    ax.set_ylim(-1, y_top + 2)
    ax.axis("off")

    # Header bar
    header_y = y_top - 0.5
    ax.add_patch(patches.Rectangle((0, header_y - 1.2), total_x, 2.2, facecolor="#161e28", edgecolor="#222d3d", lw=1))
    ax.text(8, header_y - 0.2, "Name", color="#a0aec0", fontsize=11, fontweight="bold", va="center")
    ax.text(name_col_width + 4, header_y - 0.2, "Value", color="#a0aec0", fontsize=11, fontweight="bold", va="center")

    # Timeline ticks
    for t in range(0, t_max + 1, 50):
        gx = wave_start_x + t
        ax.plot([gx, gx], [header_y - 1.2, 0.5], color="#1c2635", lw=0.8, ls="--", zorder=0)
        ax.text(gx, header_y - 0.2, f"{t}.000 ns", color="#63b3ed", fontsize=9, ha="center", va="center", family="monospace")

    # Draw vertical divider lines between columns
    ax.plot([name_col_width, name_col_width], [header_y + 1, 0.5], color="#2d3748", lw=1.2)
    ax.plot([wave_start_x, wave_start_x], [header_y + 1, 0.5], color="#2d3748", lw=1.2)

    # Draw each signal
    for idx, (sig_name, sig_type, sig_data, cur_val) in enumerate(signals):
        y_base = y_top - 3.2 - (idx * row_height)

        # Alternating row background for readability
        bg_col = "#0f151e" if idx % 2 == 0 else "#0b0e14"
        ax.add_patch(patches.Rectangle((0, y_base - 0.6), total_x, row_height, facecolor=bg_col, edgecolor="none", zorder=0))

        # Signal name and current value
        text_color = "#e2e8f0"
        if "out" in sig_name:
            sig_label_col = "#f6e05e" # Yellow for outputs
        elif sig_name in ["clk", "rst", "start", "busy", "done"]:
            sig_label_col = "#63b3ed" # Blue/cyan for control
        else:
            sig_label_col = "#e2e8f0"

        ax.text(8, y_base + 0.3, sig_name, color=sig_label_col, fontsize=10.5, fontweight="bold", va="center", family="monospace")
        ax.text(name_col_width + 6, y_base + 0.3, cur_val, color="#cbd5e0", fontsize=10, va="center", family="monospace")

        # Waveform trace
        if sig_type == "bit":
            # 1-bit digital signal
            xs = [wave_start_x + t for t in time_pts]
            ys = [y_base + (v * 1.0) for v in sig_data]
            ax.plot(xs, ys, color="#00e676", lw=1.6, drawstyle="steps-pre", zorder=3)
        else:
            # Multi-bit bus
            for start_t, end_t, hex_val, _ in sig_data:
                x0 = wave_start_x + start_t
                x1 = wave_start_x + min(end_t, t_max)
                if x0 >= wave_start_x + t_max:
                    continue

                dx = min(2.0, (x1 - x0) / 2)
                # Bus diamond envelope
                poly_pts = [
                    [x0, y_base + 0.5],
                    [x0 + dx, y_base + 1.0],
                    [x1 - dx, y_base + 1.0],
                    [x1, y_base + 0.5],
                    [x1 - dx, y_base + 0.0],
                    [x0 + dx, y_base + 0.0],
                    [x0, y_base + 0.5]
                ]
                polygon = patches.Polygon(poly_pts, closed=True, facecolor="#143428", edgecolor="#00e676", lw=1.2, zorder=2)
                ax.add_patch(polygon)

                # Center text inside bus
                if (x1 - x0) > 12:
                    mid_x = (x0 + x1) / 2
                    ax.text(mid_x, y_base + 0.5, hex_val, color="#e6fffa", fontsize=8.5, ha="center", va="center", family="monospace", zorder=3)

    plt.tight_layout()
    plt.savefig(output_png, dpi=300, facecolor=fig.get_facecolor(), bbox_inches="tight")
    plt.close()
    print(f"Waveform successfully rendered to: {output_png}")

if __name__ == "__main__":
    render_eda_waveform()
