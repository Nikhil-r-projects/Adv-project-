# Technical Design Report — source

`report/NTT_Accelerator_Technical_Design_Report.pdf` is built from the files in this folder.

| File | Purpose |
| :--- | :--- |
| `report.html` | Report content and print stylesheet (A4) |
| `build_report.py` | Regenerates figures, fills the twiddle table from `rtl/ntt/twiddle_rom.sv`, renders the PDF |
| `diag.py` | Block diagram and controller state diagram |
| `figs.py`, `vcdparse.py` | Waveform figures from the `ntt_core_tb` VCD dump |
| `figures/` | Generated figures used by the report |

## Rebuild

```bash
pip install playwright matplotlib && python3 -m playwright install chromium   # once
make report      # runs ntt_core_tb to produce ntt_core.vcd, then builds the PDF
```

The build needs the Inter font (or edit the `font-family` in `report.html`) and `pdftotext`
(poppler-utils), which is used to fill in the page numbers on the contents page.
