#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."

venv="$HOME/.venvs/prompting-llm-reasoning-planning"
uv venv --python 3.11 --seed --allow-existing "$venv"
uv pip install --python "$venv/bin/python" notebook==7.6.5 ipykernel -r requirements.txt
"$venv/bin/python" -m pip check
"$venv/bin/python" -m ipykernel install --user --name udacity-prompting-llm-reasoning-planning --display-name "Prompting for Effective LLM Reasoning and Planning (Python 3.11)"
