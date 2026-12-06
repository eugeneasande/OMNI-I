#!/usr/bin/env bash
export OLLAMA_FLASH_ATTENTION=1
export OLLAMA_KEEP_ALIVE=1h
export OLLAMA_NUM_PARALLEL=1
export OLLAMA_MAX_LOADED_MODELS=1
(sleep 4; curl -s http://127.0.0.1:11434/api/generate -d '{"model":"asax-omni-i","prompt":"hi","stream":false,"keep_alive":"1h","options":{"num_predict":1}}' >/dev/null 2>&1) &
exec ollama serve
