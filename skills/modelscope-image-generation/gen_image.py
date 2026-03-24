#!/usr/bin/env python3
import argparse
import json
import os
import sys
import time

import requests


def parse_loras(raw: str):
    if not raw:
        return None
    raw = raw.strip()
    if raw.startswith("{"):
        return json.loads(raw)
    return raw


def main():
    parser = argparse.ArgumentParser(description="Generate image via ModelScope OpenAI-compatible async API")
    parser.add_argument("--prompt", required=True, help="Image prompt")
    parser.add_argument("--output", default="result_image.jpg", help="Output image path")
    parser.add_argument("--model", default="Tongyi-MAI/Z-Image", help="ModelScope model id")
    parser.add_argument("--base-url", default="https://api-inference.modelscope.cn/", help="Base API URL")
    parser.add_argument("--interval", type=float, default=5.0, help="Poll interval seconds")
    parser.add_argument("--timeout", type=float, default=300.0, help="Max wait seconds")
    parser.add_argument("--loras", default="", help="Single lora repo id or JSON map string")
    args = parser.parse_args()

    api_key = os.getenv("MODELSCOPE_API_KEY")
    if not api_key:
        print("ERROR: MODELSCOPE_API_KEY is not set", file=sys.stderr)
        return 2

    base_url = args.base_url.rstrip("/") + "/"

    headers = {
        "Authorization": f"Bearer {api_key}",
        "Content-Type": "application/json",
    }

    payload = {
        "model": args.model,
        "prompt": args.prompt,
    }
    loras = parse_loras(args.loras)
    if loras:
        payload["loras"] = loras

    create_resp = requests.post(
        f"{base_url}v1/images/generations",
        headers={**headers, "X-ModelScope-Async-Mode": "true"},
        data=json.dumps(payload, ensure_ascii=False).encode("utf-8"),
        timeout=60,
    )
    create_resp.raise_for_status()

    task_id = create_resp.json().get("task_id")
    if not task_id:
        print(f"ERROR: task_id missing in response: {create_resp.text}", file=sys.stderr)
        return 3

    started = time.time()
    while True:
        if time.time() - started > args.timeout:
            print("ERROR: image generation timed out", file=sys.stderr)
            return 4

        result = requests.get(
            f"{base_url}v1/tasks/{task_id}",
            headers={**headers, "X-ModelScope-Task-Type": "image_generation"},
            timeout=60,
        )
        result.raise_for_status()
        data = result.json()

        status = data.get("task_status")
        if status == "SUCCEED":
            images = data.get("output_images") or []
            if not images:
                print(f"ERROR: SUCCEED but output_images empty: {data}", file=sys.stderr)
                return 5
            image_url = images[0]
            img_resp = requests.get(image_url, timeout=120)
            img_resp.raise_for_status()
            with open(args.output, "wb") as f:
                f.write(img_resp.content)
            print(args.output)
            return 0

        if status == "FAILED":
            print(f"ERROR: image generation failed: {json.dumps(data, ensure_ascii=False)}", file=sys.stderr)
            return 6

        time.sleep(args.interval)


if __name__ == "__main__":
    try:
        raise SystemExit(main())
    except requests.HTTPError as e:
        body = ""
        try:
            body = e.response.text
        except Exception:
            pass
        print(f"HTTP ERROR: {e} {body}", file=sys.stderr)
        raise
