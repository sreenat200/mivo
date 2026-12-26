# Mivo decision model (LFM2.5-1.2B): llama.cpp server on CPU, for Railway.
# Set LLAMA_API_KEY in Railway's Variables. Do not write it in this file.
FROM ghcr.io/ggml-org/llama.cpp:server

ENV HOME=/tmp

# The model is stored in the image, so it is not downloaded at each start.
ADD --chmod=644 https://huggingface.co/sreenathsree1578/mivo-decision-model-lfm/resolve/main/mivo-lfm-hard-Q4_0.gguf /models/mivo.gguf

EXPOSE 8080

# Stops at once if the key is missing, so the API is never left open.
ENTRYPOINT ["/bin/sh", "-c", "if [ -z \"$LLAMA_API_KEY\" ]; then echo 'LLAMA_API_KEY is not set' >&2; exit 1; fi; exec /app/llama-server \"$@\"", "mivo"]

CMD ["-m", "/models/mivo.gguf", "--host", "0.0.0.0", "--port", "8080", "--ctx-size", "4096", "--parallel", "1", "--threads", "4", "--reasoning", "off", "--no-ui"]
