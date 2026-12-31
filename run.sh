#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

if ! command -v uv >/dev/null 2>&1; then
    echo "uv is required but was not found in PATH." >&2
    exit 1
fi

if [ ! -f .venv/bin/python ]; then
    uv venv .venv
fi

uv pip install --python .venv/bin/python -r requirements.txt

echo "Start: http://127.0.0.1:8188"
uv run --python .venv/bin/python python main.py \
    --lowvram \
    --fp8_e4m3fn-unet \
    --fp8_e4m3fn-text-enc \
    --force-fp16

----

# hf download Comfy-Org/z_image_turbo split_files/vae/ae.safetensors split_files/text_encoders/qwen_3_4b.safetensors split_files/diffusion_models/z_image_turbo_bf16.safetensors --dry-run
# hf download Comfy-Org/z_image_turbo split_files/vae/ae.safetensors split_files/text_encoders/qwen_3_4b.safetensors split_files/diffusion_models/z_image_turbo_bf16.safetensors --local-dir models

# source .venv/bin/activate
# echo "Start: http://127.0.0.1:8188"

# python main.py --lowvram --force-fp16
# python main.py --lowvram --fp8_e4m3fn-unet --fp8_e4m3fn-text-enc --force-fp16
