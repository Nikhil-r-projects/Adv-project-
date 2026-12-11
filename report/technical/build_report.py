#!/usr/bin/env python3
"""Build the technical design report (PDF) from report.html.

Usage:
    python3 report/technical/build_report.py [path/to/ntt_core.vcd]

Steps:
  1. Regenerate the block/FSM diagrams (diag.py).
  2. Regenerate the waveform figures from the ntt_core_tb VCD dump (figs.py),
     if the dump exists (run `make test T=ntt_core_tb` first).
  3. Fill the twiddle table from rtl/ntt/twiddle_rom.sv and check it against
     17^BitRev7(k) mod 3329.
  4. Render report.html to NTT_Accelerator_Technical_Design_Report.pdf with
     headless Chromium (Playwright).
"""
import os, re, subprocess, sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, '..', '..'))
OUT_PDF = os.path.join(ROOT, 'report', 'NTT_Accelerator_Technical_Design_Report.pdf')


def run(*args):
    subprocess.run([sys.executable, *args], check=True, cwd=HERE)


def zeta_table():
    src = open(os.path.join(ROOT, 'rtl', 'ntt', 'twiddle_rom.sv')).read()
    rom = {int(a): int(b) for a, b in re.findall(r"7'd(\d+):\s*zeta\s*=\s*12'd(\d+)", src)}
    bitrev7 = lambda n: int(f'{n:07b}'[::-1], 2)
    ref = [pow(17, bitrev7(k), 3329) for k in range(128)]
    got = [rom.get(k) for k in range(128)]
    if got != ref:
        sys.exit('twiddle_rom.sv does not match 17^BitRev7(k) mod 3329')
    rows = ['<table class="z"><tr><th>k</th>' + ''.join(f'<th>+{c}</th>' for c in range(8)) + '</tr>']
    for r in range(0, 128, 8):
        rows.append(f'<tr><td>{r}</td>' + ''.join(f'<td>{ref[r + c]}</td>' for c in range(8)) + '</tr>')
    return ''.join(rows) + '</table>'


def main():
    vcd = os.path.abspath(sys.argv[1]) if len(sys.argv) > 1 else os.path.join(ROOT, 'ntt_core.vcd')
    run('diag.py')
    if os.path.exists(vcd):
        run('figs.py', vcd)
    else:
        print(f'note: {vcd} not found; keeping existing waveform figures')
    html = open(os.path.join(HERE, 'report.html'), encoding='utf-8').read()
    html = html.replace('{{ZETA_TABLE}}', zeta_table())
    keys = re.findall(r'\{\{P_(s\w)\}\}', html)
    # Pass 1: render with blank page numbers, find where each section starts.
    render(re.sub(r'\{\{P_s\w\}\}', '00', html))
    pages = section_pages(html, keys)
    # Pass 2: render with the contents page numbers filled in.
    for k in keys:
        html = html.replace('{{P_%s}}' % k, str(pages.get(k, '')))
    render(html)
    print('wrote', os.path.relpath(OUT_PDF, ROOT))


def render(html):
    tmp = os.path.join(HERE, '.report_rendered.html')
    open(tmp, 'w', encoding='utf-8').write(html)
    from playwright.sync_api import sync_playwright
    with sync_playwright() as p:
        try:
            browser = p.chromium.launch()
        except Exception:
            browser = p.chromium.launch(channel='chrome')
        page = browser.new_page()
        page.goto('file://' + tmp)
        page.wait_for_load_state('networkidle')
        page.pdf(path=OUT_PDF, prefer_css_page_size=True, print_background=True)
        browser.close()
    os.remove(tmp)


def section_pages(html, keys):
    """Return {section id: page number} by locating each h2 title in the PDF text (needs pdftotext)."""
    titles = {}
    for k in keys:
        m = re.search(r'id="%s">\s*<h2><span class="n">(\w+)</span>([^<]+)</h2>' % k, html)
        titles[k] = (m.group(1) + ' ' + m.group(2)).strip()
    text = subprocess.run(['pdftotext', '-layout', OUT_PDF, '-'], capture_output=True, text=True, check=True).stdout
    found = {}
    for n, page_text in enumerate(text.split('\f')[2:], start=3):
        for k, t in titles.items():
            if k not in found and re.search(r'^\s*' + re.escape(t), page_text, re.M):
                found[k] = n
    # Executive summary shares page numbering; search from page 2 too
    for n, page_text in enumerate(text.split('\f')[1:], start=2):
        for k, t in titles.items():
            if k not in found and re.search(r'^\s*' + re.escape(t), page_text, re.M):
                found[k] = n
    return found


if __name__ == '__main__':
    main()
