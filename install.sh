#!/bin/bash
set -e

python -m venv .venv
source .venv/bin/activate
pip install -r django_app/requirements.txt
pre-commit install
