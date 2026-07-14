#!/bin/bash
# Start the LiteLLM gateway. Loads .env, serves on :4000.
set -euo pipefail
cd "$(dirname "$0")"
if [ -f .env ]; then set -a; source .env; set +a; fi
exec .venv/bin/litellm --config config.yaml --port 4000 --host 127.0.0.1
