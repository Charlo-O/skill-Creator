---
name: soft-healing-end-to-end-report
description: Use when a user needs a complete Soft Healing Palette workflow driven by Kimi Code: web research, signal validation, saved JSON artifacts, editorial HTML, and at least one saved image output.
---

# Soft Healing Palette End-to-End Report (Kimi Code)

## Overview
这个 skill 合并了原来的「趋势指数条目」和「端到端交付」两条流程，统一成一份 Kimi Code 驱动的交付链：

- Kimi Code 联网搜索
- 趋势信号与色盘定义
- 原始 JSON 与标准 JSON 落盘
- Markdown 正文与 HTML 页面落盘
- 至少保存 1 份图片产物

默认输出目录建议：
- `outputs/soft-healing-palette/`

默认保存的产物：
1. `research.jsonl`
2. `soft-healing-palette.raw.json`
3. `soft-healing-palette.normalized.json`
4. `soft-healing-palette.md`
5. `soft-healing-palette.html`
6. `soft-healing-palette-hero.svg`
7. `soft-healing-palette.jpg` 或 `soft-healing-palette.png`（有截图条件时优先补）

若需要稳定重复执行，优先使用：
- `scripts/run_soft_healing_report.sh`

## When to Use
- 用户要做「柔和疗愈色系 / Soft Healing Palette」的完整趋势报告
- 需要从搜集 → 结构化输出 → 可视化 → 图片交付的完整链路
- 需要把所有中间产物都保存下来，便于复核或二次加工

不适用：
- 只要一段文字摘要
- 不需要 JSON / HTML / 图片等交付件

## Required Inputs
- Theme：`柔和疗愈色系 (Soft Healing Palette)`
- 时间范围：本季度 + 去年同期，或用户指定窗口
- 区域：默认中国，可改为全球/指定市场
- 输出语言：默认中文
- 固定色盘优先项：
  - Digital Lavender
  - Healing Blue
  - Quiet Pink
  - Oat Beige

## Hard Constraints
- 检索、趋势判断、文案生成一律优先使用 Kimi Code，不混用 Gemini CLI、Codex web search 或其他搜索器，除非用户明确要求
- 所有关键产物必须保存到磁盘，不只回聊天消息
- `raw.json` 和 `normalized.json` 都要保留，不能只留美化后的版本
- 至少保存 1 个图片产物；默认 `hero.svg` 必做，若环境允许再补 JPG/PNG 截图
- 所有结论必须区分 `fact` 和 `inference`
- 不确定项必须带 `low_confidence` 或 `verify_needed`
- 如果市场数据只能模拟，必须显式写 `simulated: true`

## Fast Path

```bash
skills/soft-healing-end-to-end-report/scripts/run_soft_healing_report.sh \
  --time-window "截至2026-03" \
  --region "中国" \
  --output-dir outputs/soft-healing-palette
```

## Workflow

### 1) Research Track
先让 Kimi Code 联网搜索，保留完整研究轨迹：

```bash
kimi --print --output-format stream-json -p "请使用联网搜索，研究柔和疗愈色系在<时间窗>、<区域>内的趋势信号、社交热度、色盘定义和市场线索。输出必须包含事实、推断、来源和待核验项。"
> outputs/soft-healing-palette/research.jsonl
```

### 2) Raw JSON
让 Kimi Code 输出严格的原始 JSON，直接保存：

```bash
kimi --print --final-message-only -p "请基于联网搜索结果输出严格 JSON，不要使用 Markdown 代码块。字段需覆盖 index_name / period / confidence / signals / palette / market_metrics / narrative / visual_spec / verify_needed。"
> outputs/soft-healing-palette/soft-healing-palette.raw.json
```

### 3) Normalized JSON
把原始 JSON 修整成稳定 schema：

```bash
kimi --print --final-message-only -p "请把以下 raw JSON 规范化为稳定 schema，只输出 JSON，不要解释。"
> outputs/soft-healing-palette/soft-healing-palette.normalized.json
```

### 4) Markdown Report
基于 normalized JSON 输出可读的正文：

```bash
kimi --print --final-message-only -p "请基于以下 normalized JSON 输出一份中文 Markdown 报告，只输出正文。"
> outputs/soft-healing-palette/soft-healing-palette.md
```

### 5) HTML Page
生成一个可截图的长页，至少包含：
- Hero
- Palette cards
- Signals / confidence block
- 市场表现
- Bedroom / Living room 配色建议
- Actionable tips

保存为：
- `outputs/soft-healing-palette/soft-healing-palette.html`

### 6) Image Assets
至少保存一份图片产物：

1. 默认：让 Kimi Code 输出一个独立 `hero.svg`
2. 优先：如果可用浏览器工具，再把 HTML 渲染为 `jpg/png`

浏览器截图推荐流程：

```bash
python3 -m http.server 8765
# 打开 http://127.0.0.1:8765/outputs/soft-healing-palette/soft-healing-palette.html
# 再截图保存为 outputs/soft-healing-palette/soft-healing-palette.jpg
```

## Output JSON Schema
```json
{
  "index_name": "柔和疗愈色系 (Soft Healing Palette)",
  "period": "2026Q1",
  "confidence": {
    "authority_signal": 0.0,
    "social_signal": 0.0,
    "market_signal": 0.0
  },
  "signals": {
    "authority": [
      {
        "source": "",
        "title": "",
        "date": "",
        "url": "",
        "summary": "",
        "fact": true,
        "low_confidence": false
      }
    ],
    "social": [
      {
        "platform": "xiaohongshu",
        "topic": "",
        "evidence": "",
        "url": "",
        "inference": "",
        "low_confidence": false
      }
    ]
  },
  "palette": [
    {
      "role": "primary",
      "color_name_zh": "数字薰衣草",
      "color_name_en": "Digital Lavender",
      "pantone": "",
      "cmyk": "",
      "rgb": "",
      "hex": ""
    }
  ],
  "market_metrics": {
    "sales_share": 0.0,
    "yoy_growth": 0.0,
    "sample_size": 0,
    "simulated": false,
    "filters": ["紫色系", "蓝色系", "粉色系", "奶油风", "温柔"]
  },
  "narrative": {
    "psychology": "",
    "bedroom_plan": "",
    "living_room_plan": "",
    "actionable_tips": ["", "", ""]
  },
  "visual_spec": {
    "color_card": true,
    "chart_type": "rose|multi_bar",
    "chart_fields": ["sales_share", "yoy_growth"]
  },
  "verify_needed": []
}
```

## Output Contract
交付时至少要有这些文件：
- `research.jsonl`
- `soft-healing-palette.raw.json`
- `soft-healing-palette.normalized.json`
- `soft-healing-palette.md`
- `soft-healing-palette.html`
- `soft-healing-palette-hero.svg`

若截图条件可用，再补：
- `soft-healing-palette.jpg` 或 `soft-healing-palette.png`

## Quick Checklist
- Kimi Code 已真正执行联网搜索
- 所有产物都保存到了输出目录
- raw / normalized JSON 都存在且结构可读
- HTML 页面可正常打开
- 至少有一份图片产物
- 最终回复时同时给出文件路径和简短结论

## Common Mistakes
- 只保留最终文案，不保留研究轨迹和 JSON
- 让 Kimi 输出 JSON 时包上 Markdown 代码块，导致文件不可直接消费
- 只有 HTML 没有图片
- 只有图片没有 JSON
- 把社交平台观点当成权威结论，不标低置信度
