# MiniMax H3 Image Universal (text to picture) — RunPod Serverless ComfyUI worker
# Build on RunPod from your own PRIVATE copy of this repo (Dockerfile path = Dockerfile, build context = .).
# The build steps are downloaded from the original repo, so you never need to edit anything but these two lines (and the optional LORAS line).

# >>> Put your Civitai API token here (civitai.com → Account settings → Security & Apps → API Keys → Add API key → Read Only). Keep your repo PRIVATE. <<<
ARG CIVITAI_TOKEN=PASTE_YOUR_CIVITAI_TOKEN_HERE
# >>> Put the model's Civitai page link here (or just its version number, e.g. 3463368). <<<
ARG CIVITAI_MODEL=PASTE_THE_MODEL_LINK_HERE

# >>> Optional — LoRAs built into the worker (each picture picks which to use): Civitai or Hugging Face links, each followed by
#     its strength (1 when left out), separated by spaces. Leave it empty for none. Example:
#     ARG LORAS="https://civitai.com/models/12345 0.8 https://huggingface.co/user/some-lora 0.6"   <<<
ARG LORAS=""

FROM runpod/worker-comfyui:5.10.0-base
ARG LORAS
ARG CIVITAI_TOKEN
ARG CIVITAI_MODEL
COPY . /setup/
ADD https://github.com/cobaltpear/civitai-minimax-h3-image/releases/latest/download/build.sh /build.sh
RUN CIVITAI_TOKEN="$CIVITAI_TOKEN" CIVITAI_MODEL="$CIVITAI_MODEL" sh /build.sh && rm -rf /setup
ADD https://github.com/cobaltpear/civitai-minimax-h3-image/releases/latest/download/handler.py /handler.py
RUN python /handler.py --bake-loras
