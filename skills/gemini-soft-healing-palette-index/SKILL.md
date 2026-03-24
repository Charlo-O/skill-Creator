---
name: gemini-soft-healing-palette-index
description: Use when building a color-trend index entry that needs Gemini-backed research, signal validation, and auto-generated narrative plus visualization specs for the Soft Healing Palette case.
---

# Gemini 搜索生成指数：案例二「柔和疗愈色系」

## Overview
这是一个用于产出「色彩趋势指数条目」的流程型技能：先用 Gemini 做外部趋势检索，再做量化验证，最后输出可直接落地到页面的文案与图表规格。

## When to Use
- 需要做「趋势信号 + 电商数据 + 设计解读」的一体化指数条目
- 主题是柔和低饱和色盘（粉/蓝/米/绿/薰衣草）
- 要求最终结果可直接交给前端渲染（色卡、图表、文案）

不适用：
- 只做灵感文案、不需要数据验证
- 只做单一平台舆情监测

## Required Inputs
- 时间范围：本季度 + 去年同期
- 平台范围：Pantone、WGSN、小红书、生意参谋
- 主题词：疗愈蓝、宁静粉、数字薰衣草、奶油风、低饱和度家居、温柔
- 输出语言：中文

## Core Workflow

### 阶段一：趋势信号捕捉（Gemini 检索）
让 Gemini 分两路检索：
1) 权威源：Pantone 季度流行色、WGSN 年度关键色
2) 社交源：小红书「奶油风装修」「低饱和度家居」热度与图像色调聚类

**Gemini 提示词模板：**
```text
你是趋势研究员。请检索并汇总「柔和疗愈色系」相关信息：
1) Pantone 最近季度流行色里是否包含 Healing Blue、Quiet Pink（或近义命名）
2) WGSN 是否将 Digital Lavender 作为年度关键色（给出时间和原文要点）
3) 小红书上“奶油风装修”“低饱和度家居”话题的热度变化线索
要求：
- 给出来源标题、发布时间、URL
- 区分“事实”与“推断”
- 不确定的信息标注低置信度
```

### 阶段二：数据验证与量化
#### A. 色盘定义
定义主题色盘：
- 主色：数字薰衣草（Digital Lavender）
- 辅色：疗愈蓝（Healing Blue）、宁静粉（Quiet Pink）、燕麦米（Oat Beige）

并补全以下字段：
- color_name_zh
- color_name_en
- pantone
- cmyk
- rgb
- hex
- role（primary/accent/support）

#### B. 市场表现量化
在生意参谋筛选：
- 属性标签含：紫色系/蓝色系/粉色系
- 标题关键词含：奶油风/温柔

计算：
- 销售额占比（本期）
- 同比增长率（对比去年同期）

公式：
- 销售额占比 = 目标商品销售额 / 同类目总销售额
- 同比增长率 = (本期销售额 - 去年同期销售额) / 去年同期销售额

### 阶段三：AI 内容生成（Gemini 文案）
**Gemini 角色提示：**
```text
你是一位色彩心理学家和家居设计师。
请基于“柔和疗愈色系”（数字薰衣草、疗愈蓝、宁静粉、燕麦米），
结合后疫情时代用户对内心平静与数字慰藉的心理需求：
1) 解读该色盘的情感表达与消费心理动因
2) 提供卧室配色方案（墙面/床品/窗帘/灯光/点缀）
3) 提供客厅配色方案（墙面/沙发/地毯/装饰画/点缀）
要求：
- 专业但可读
- 每个空间给出“主色占比 + 辅色占比”
- 最后给出3条可执行落地建议
```

### 阶段四：自动化视觉呈现（结构化输出）
输出必须同时包含：
1) 主题色卡（1 主色 + 3-4 辅色，附 PANTONE/CMYK/RGB）
2) 图表规格（玫瑰图或多色条形图）
3) 趋势解读文案块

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
      {"source": "", "title": "", "date": "", "url": "", "summary": ""}
    ],
    "social": [
      {"platform": "xiaohongshu", "topic": "", "evidence": "", "url": ""}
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
  }
}
```

## Quick QA Checklist
- 是否至少有 3 条权威/社交可追溯来源（带 URL）
- 色盘是否完整含 PANTONE/CMYK/RGB/HEX
- 是否明确标注销售额占比与同比口径
- 文案是否同时覆盖“情绪价值 + 空间搭配 + 可执行建议”
- 输出是否可直接被前端消费（JSON 字段齐全）

## Common Mistakes
- 把社交平台观点当成权威结论（需分层标注置信度）
- 只给颜色名，不给标准色值（无法渲染）
- 同比基线不一致（时间窗口必须对齐）
- 只有文案没有可视化字段（不能形成完整条目）
