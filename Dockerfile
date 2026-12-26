# Mivo decision model: llama.cpp server on CPU, for a Koyeb Web Service.
# Set LLAMA_API_KEY as a secret in Koyeb. Do not write it in this file.
FROM ghcr.io/ggml-org/llama.cpp:server

ENV HOME=/tmp

# The model is stored in the image, so it is not downloaded at each start.
ADD --chmod=644 https://huggingface.co/sreenathsree1578/mivo-decision-model/resolve/main/mivo-big-import-Q4_0.gguf /models/mivo.gguf

EXPOSE 8080

# Stops at once if the key is missing, so the API is never left open.
ENTRYPOINT ["/bin/sh", "-c", "if [ -z \"$LLAMA_API_KEY\" ]; then echo 'LLAMA_API_KEY is not set' >&2; exit 1; fi; exec /app/llama-server \"$@\"", "mivo"]

CMD ["-m", "/models/mivo.gguf", "--host", "0.0.0.0", "--port", "8080", "--ctx-size", "2048", "--parallel", "1", "--threads", "4", "--reasoning", "off", "--no-ui"]
