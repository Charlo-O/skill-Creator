---
name: modelscope-image-generation
description: Use when generating images via ModelScope OpenAI-compatible async API endpoint /v1/images/generations, especially when an OpenClaw agent needs a direct CLI command workflow.
---

# ModelScope Image Generation (OpenAI-Compatible)

## Overview
Use a small Python command to call ModelScope's async image endpoint, poll task status, then save the first returned image locally.

## When to Use
- Need fast image generation from terminal/script
- Need to integrate with agent command workflows
- Need `Tongyi-MAI/Z-Image` with prompt-based generation

## Prerequisites
- Python 3
- `requests` installed (`pip install requests`)
- Env var set:
  - `MODELSCOPE_API_KEY=...`

## Command
```bash
python3 skills/modelscope-image-generation/gen_image.py \
  --prompt "A golden cat" \
  --output result_image.jpg
```

Optional flags:
- `--model` (default: `Tongyi-MAI/Z-Image`)
- `--base-url` (default: `https://api-inference.modelscope.cn/`)
- `--interval` poll interval seconds (default: 5)
- `--timeout` max wait seconds (default: 300)
- `--loras` single LoRA id or JSON map string

## Notes
- This endpoint is async. The script first gets `task_id`, then polls `/v1/tasks/{task_id}`.
- If `task_status` is `FAILED`, script exits non-zero.
- If timed out, script exits non-zero.
