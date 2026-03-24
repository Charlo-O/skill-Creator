---
name: soft-healing-end-to-end-report
description: Use when a user needs a complete Soft Healing Palette workflow from Gemini research and raw JSON output to HTML rendering and JPG delivery in chat.
---

# Soft Healing Palette End-to-End Report

## Overview
This skill standardizes the full delivery chain: gather signals, generate raw JSON, render editorial webpage, export JPG, and send both JSON + image to user.

## When to Use
- User asks for full pipeline from 搜集 → 结构化输出 → 可视化 → 发图
- Topic is color trend index / Soft Healing Palette
- User explicitly needs both **raw JSON** and **webpage image**

Do not use when:
- Only text summary is needed
- No image/webpage output required

## Inputs
- Theme: 柔和疗愈色系 (Soft Healing Palette)
- Fixed palette: Digital Lavender, Healing Blue, Quiet Pink, Oat Beige
- Required sections: signals / palette / market_metrics / narrative / visual_spec

## Workflow

### 1) Research and raw JSON generation
Use Gemini CLI in non-interactive mode (`-p`) and force JSON output.

Example:
```bash
gemini --output-format json -p "...严格JSON schema要求..."
```

Rules:
- Distinguish `fact` vs `inference`
- For uncertain items set `low_confidence: true` and `verify_needed: true`
- If market data is mocked set `simulated: true`

Save as:
- `outputs/soft-healing-palette.raw.json`

### 2) Normalize data for frontend
Transform Gemini output into stable schema:
- `index_name`, `period`, `confidence`
- `signals.authority[]`, `signals.social[]`
- `palette[]`
- `market_metrics`
- `narrative`
- `visual_spec`

Save as:
- `outputs/soft-healing-palette.normalized.json`

### 3) Build webpage
Create long-form editorial page:
- Hero
- Palette cards
- Psychology narrative
- Bedroom/Living plans
- Actionable tips
- Light evidence block

Source file:
- `soft-healing-palette.html`

### 4) Render JPG
Serve locally, open in browser tool, capture jpeg.

Example:
```bash
python3 -m http.server 8765
# browser open http://127.0.0.1:8765/soft-healing-palette.html
# browser screenshot type=jpeg fullPage=true
```

### 5) Deliver to user
In one reply cycle provide:
1. Raw JSON (verbatim or file-linked content)
2. Rendered webpage JPG

## Quick Checklist
- Gemini called with `-p` (headless)
- Raw JSON saved to file
- HTML renders without broken layout
- JPG captured successfully
- User receives both JSON and image

## Common Mistakes
- Running Gemini without `-p` causing interactive abort
- Returning only beautified JSON, not raw source JSON
- Sending image without JSON (or vice versa)
- Forgetting to stop local http server after screenshot
