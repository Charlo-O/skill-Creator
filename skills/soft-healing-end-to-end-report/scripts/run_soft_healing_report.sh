#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'EOF'
Usage:
  run_soft_healing_report.sh [options]

Options:
  --theme TEXT         Optional. Default: 柔和疗愈色系 (Soft Healing Palette)
  --time-window TEXT   Optional. Default: 当前季度 + 去年同期
  --region TEXT        Optional. Default: 中国
  --language TEXT      Optional. Default: 中文
  --output-dir PATH    Optional. Default: outputs/soft-healing-palette

Example:
  run_soft_healing_report.sh --time-window "截至2026-03" --region "中国" --output-dir outputs/soft-healing-palette
EOF
}

strip_wrapping_fence() {
  local file="$1"
  local tmp="${file}.tmp"
  sed '1{/^```[[:alnum:]_-]*$/d;}; ${/^```$/d;}' "$file" > "$tmp"
  mv "$tmp" "$file"
}

pretty_json_if_possible() {
  local file="$1"
  if command -v jq >/dev/null 2>&1; then
    local tmp="${file}.tmp"
    jq . "$file" > "$tmp"
    mv "$tmp" "$file"
  fi
}

theme="柔和疗愈色系 (Soft Healing Palette)"
time_window="当前季度 + 去年同期"
region="中国"
language="中文"
output_dir="outputs/soft-healing-palette"

while [[ $# -gt 0 ]]; do
  case "$1" in
    --theme)
      theme="${2:-}"
      shift 2
      ;;
    --time-window)
      time_window="${2:-}"
      shift 2
      ;;
    --region)
      region="${2:-}"
      shift 2
      ;;
    --language)
      language="${2:-}"
      shift 2
      ;;
    --output-dir)
      output_dir="${2:-}"
      shift 2
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Unknown argument: $1" >&2
      usage >&2
      exit 1
      ;;
  esac
done

if ! command -v kimi >/dev/null 2>&1; then
  echo "kimi command not found in PATH" >&2
  exit 1
fi

mkdir -p "$output_dir"

research_path="${output_dir}/research.jsonl"
raw_path="${output_dir}/soft-healing-palette.raw.json"
normalized_path="${output_dir}/soft-healing-palette.normalized.json"
markdown_path="${output_dir}/soft-healing-palette.md"
html_path="${output_dir}/soft-healing-palette.html"
svg_path="${output_dir}/soft-healing-palette-hero.svg"

research_prompt=$(cat <<EOF
请使用联网搜索，研究《${theme}》在 ${time_window}、${region} 市场内的趋势信号。

需要覆盖：
1. Pantone / WGSN / 趋势机构颜色线索
2. 社交平台关于奶油风、低饱和度家居、治愈感色盘的热度线索
3. 可用于市场判断的消费或商品线索
4. 明确区分事实、推断、待核验项

最终保留研究轨迹，不要压缩成一句话。
EOF
)

kimi --print --output-format stream-json -p "$research_prompt" > "$research_path"

raw_prompt=$(cat <<EOF
请使用联网搜索，围绕《${theme}》在 ${time_window}、${region} 市场输出严格 JSON。

要求：
1. 只输出 JSON，不要 Markdown 代码块
2. 字段必须覆盖：
   index_name, period, confidence, signals, palette, market_metrics, narrative, visual_spec, verify_needed
3. signals 里要区分 authority 和 social
4. 所有不确定项要标 low_confidence 或 verify_needed
5. 如果市场数据只能模拟，明确写 simulated: true
6. 输出语言使用 ${language}
EOF
)

kimi --print --final-message-only -p "$raw_prompt" > "$raw_path"
strip_wrapping_fence "$raw_path"
pretty_json_if_possible "$raw_path"

raw_json="$(cat "$raw_path")"
normalized_prompt=$(cat <<EOF
请把下面这份 raw JSON 规范化为稳定 schema，只输出 JSON，不要解释，不要 Markdown 代码块：

${raw_json}
EOF
)

kimi --print --final-message-only -p "$normalized_prompt" > "$normalized_path"
strip_wrapping_fence "$normalized_path"
pretty_json_if_possible "$normalized_path"

normalized_json="$(cat "$normalized_path")"
markdown_prompt=$(cat <<EOF
请基于下面这份 normalized JSON 输出一份 ${language} Markdown 报告，只输出 Markdown 正文：

${normalized_json}
EOF
)

kimi --print --final-message-only -p "$markdown_prompt" > "$markdown_path"

html_prompt=$(cat <<EOF
请基于下面这份 normalized JSON 输出一个完整、可直接保存的 HTML 文档。

要求：
1. 只输出 HTML，不要 Markdown 代码块
2. 内联 CSS
3. 页面包含 Hero、palette cards、signals、market metrics、bedroom/living room plans、actionable tips
4. 风格要柔和、编辑化、适合截图
5. 输出语言使用 ${language}

JSON:
${normalized_json}
EOF
)

kimi --print --final-message-only -p "$html_prompt" > "$html_path"
strip_wrapping_fence "$html_path"

svg_prompt=$(cat <<EOF
请基于下面这份 normalized JSON 输出一个独立 SVG 文件内容。

要求：
1. 只输出 SVG，不要 Markdown 代码块
2. 画布尺寸 1600x900
3. 包含标题、四个主辅色块、3条关键趋势结论、柔和背景
4. 风格要简洁、杂志化、适合直接交付
5. 输出语言使用 ${language}

JSON:
${normalized_json}
EOF
)

kimi --print --final-message-only -p "$svg_prompt" > "$svg_path"
strip_wrapping_fence "$svg_path"

printf 'Saved artifacts:\n'
printf '%s\n' "$research_path" "$raw_path" "$normalized_path" "$markdown_path" "$html_path" "$svg_path"
