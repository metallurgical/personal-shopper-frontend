#!/usr/bin/env python3
"""Convert project-scope.md to a Google Docs-compatible .docx file."""

import re
from docx import Document
from docx.shared import Pt, RGBColor, Inches
from docx.enum.text import WD_ALIGN_PARAGRAPH
from docx.oxml.ns import qn
from docx.oxml import OxmlElement

def set_heading_style(paragraph, level):
    """Apply heading style with custom colours."""
    colors = {
        1: RGBColor(0x1A, 0x56, 0xDB),   # deep blue
        2: RGBColor(0x10, 0x72, 0xEB),   # medium blue
        3: RGBColor(0x37, 0x87, 0xEB),   # lighter blue
    }
    for run in paragraph.runs:
        run.font.color.rgb = colors.get(level, RGBColor(0, 0, 0))
        run.font.bold = True
        run.font.size = Pt({1: 22, 2: 17, 3: 14}.get(level, 12))


def add_table_from_rows(doc, rows):
    """Build a .docx table from a list of row-strings parsed from markdown."""
    # Strip outer pipes and split cells
    data = []
    for row in rows:
        cells = [c.strip() for c in row.strip().strip('|').split('|')]
        data.append(cells)

    if not data:
        return

    # Remove separator row (row of dashes)
    data = [r for r in data if not all(re.match(r'^[-:]+$', c) for c in r)]

    if not data:
        return

    col_count = max(len(r) for r in data)
    table = doc.add_table(rows=len(data), cols=col_count)
    table.style = 'Table Grid'

    for r_idx, row in enumerate(data):
        tr = table.rows[r_idx]
        for c_idx, cell_text in enumerate(row):
            if c_idx >= col_count:
                break
            cell = tr.cells[c_idx]
            # Parse inline bold/italic in cell text
            p = cell.paragraphs[0]
            p.clear()
            add_inline_text(p, cell_text)
            if r_idx == 0:
                for run in p.runs:
                    run.font.bold = True
                    run.font.color.rgb = RGBColor(0xFF, 0xFF, 0xFF)
                # Blue header background
                tc = cell._tc
                tcPr = tc.get_or_add_tcPr()
                shd = OxmlElement('w:shd')
                shd.set(qn('w:val'), 'clear')
                shd.set(qn('w:color'), 'auto')
                shd.set(qn('w:fill'), '1A56DB')
                tcPr.append(shd)


def add_inline_text(paragraph, text):
    """Add a paragraph run, parsing **bold** and *italic* inline markdown."""
    pattern = re.compile(r'(\*\*(.+?)\*\*|\*(.+?)\*|`(.+?)`)')
    last = 0
    for m in pattern.finditer(text):
        # Plain text before match
        if m.start() > last:
            paragraph.add_run(text[last:m.start()])
        if m.group(2):  # **bold**
            run = paragraph.add_run(m.group(2))
            run.bold = True
        elif m.group(3):  # *italic*
            run = paragraph.add_run(m.group(3))
            run.italic = True
        elif m.group(4):  # `code`
            run = paragraph.add_run(m.group(4))
            run.font.name = 'Courier New'
            run.font.size = Pt(10)
        last = m.end()
    if last < len(text):
        paragraph.add_run(text[last:])


def convert(md_path, docx_path):
    with open(md_path, 'r', encoding='utf-8') as f:
        lines = f.readlines()

    doc = Document()

    # Document margins
    for section in doc.sections:
        section.left_margin = Inches(1.0)
        section.right_margin = Inches(1.0)
        section.top_margin = Inches(1.0)
        section.bottom_margin = Inches(1.0)

    i = 0
    table_buffer = []
    in_code_block = False
    code_lines = []

    while i < len(lines):
        line = lines[i].rstrip('\n')

        # ── Code block ────────────────────────────────────────────
        if line.startswith('```'):
            if not in_code_block:
                in_code_block = True
                code_lines = []
                i += 1
                continue
            else:
                in_code_block = False
                p = doc.add_paragraph()
                for cl in code_lines:
                    run = p.add_run(cl + '\n')
                    run.font.name = 'Courier New'
                    run.font.size = Pt(8)
                    run.font.color.rgb = RGBColor(0x1F, 0x2D, 0x3D)
                p.paragraph_format.left_indent = Inches(0.3)
                # Light grey background shading for code block paragraph
                pPr = p._p.get_or_add_pPr()
                shd = OxmlElement('w:shd')
                shd.set(qn('w:val'), 'clear')
                shd.set(qn('w:color'), 'auto')
                shd.set(qn('w:fill'), 'F3F4F6')
                pPr.append(shd)
                i += 1
                continue

        if in_code_block:
            code_lines.append(line)
            i += 1
            continue

        # ── Table rows ────────────────────────────────────────────
        if line.strip().startswith('|'):
            table_buffer.append(line)
            i += 1
            continue
        else:
            if table_buffer:
                add_table_from_rows(doc, table_buffer)
                doc.add_paragraph()  # spacing after table
                table_buffer = []

        # ── Horizontal rule ───────────────────────────────────────
        if re.match(r'^---+\s*$', line.strip()):
            p = doc.add_paragraph()
            pPr = p._p.get_or_add_pPr()
            pBdr = OxmlElement('w:pBdr')
            bottom = OxmlElement('w:bottom')
            bottom.set(qn('w:val'), 'single')
            bottom.set(qn('w:sz'), '6')
            bottom.set(qn('w:space'), '1')
            bottom.set(qn('w:color'), 'BFDBFE')
            pBdr.append(bottom)
            pPr.append(pBdr)
            i += 1
            continue

        # ── Headings ──────────────────────────────────────────────
        m = re.match(r'^(#{1,6})\s+(.*)', line)
        if m:
            level = len(m.group(1))
            text = m.group(2)
            style_name = f'Heading {min(level, 3)}'
            p = doc.add_paragraph(style=style_name)
            add_inline_text(p, text)
            set_heading_style(p, min(level, 3))
            i += 1
            continue

        # ── Bullet / list items ───────────────────────────────────
        m = re.match(r'^(\s*)[-*]\s+(.*)', line)
        if m:
            indent = len(m.group(1)) // 2
            text = m.group(2)
            style = 'List Bullet' if indent == 0 else 'List Bullet 2'
            p = doc.add_paragraph(style=style)
            add_inline_text(p, text)
            i += 1
            continue

        # ── Numbered list ─────────────────────────────────────────
        m = re.match(r'^(\s*)\d+\.\s+(.*)', line)
        if m:
            text = m.group(2)
            p = doc.add_paragraph(style='List Number')
            add_inline_text(p, text)
            i += 1
            continue

        # ── Blank line ────────────────────────────────────────────
        if line.strip() == '':
            i += 1
            continue

        # ── Normal paragraph ──────────────────────────────────────
        p = doc.add_paragraph()
        add_inline_text(p, line)
        i += 1

    # Flush any trailing table
    if table_buffer:
        add_table_from_rows(doc, table_buffer)

    doc.save(docx_path)
    print(f"✅  Saved: {docx_path}")


if __name__ == '__main__':
    convert(
        '/Users/metallurgical/projects/personal-shopper-frontend/project-scope.md',
        '/Users/metallurgical/projects/personal-shopper-frontend/Personal-Grocery-Shopper-Platform-Scope.docx',
    )
