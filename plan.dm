# Architecture Plan: gemini_helpers Package

## Overview
A standalone, reusable Python library designed to dynamically query the Gemini API and return the latest stable model strings. This package uses the modern `pyproject.toml` standard and a `src/` directory layout.

## Tech Stack & Dependencies
- Language: Python 3.10+
- Build System: `setuptools` via `pyproject.toml`
- Core Dependencies: `google-genai`

## Directory Structure
gemini_helpers/             <-- The root folder of your GitHub repository
│
├── .gitignore                  <-- Lives at the root
├── pyproject.toml              <-- Lives at the root
│
└── src/                        <-- "src" folder lives at the root
    └── gemini_helpers/         <-- Your package folder lives INSIDE "src"
        ├── __init__.py         <-- Inside gemini_helpers
        └── models.py           <-- Inside gemini_helpers

## File Requirements

1. `pyproject.toml`: Must define the build system as `setuptools.build_meta`, declare the project name as `gemini_helpers`, version as `0.1.0`, and list `google-genai` in the dependencies.
2. `.gitignore`: Standard Python ignores (`__pycache__`, `.venv`, `*.egg-info/`).
3. `models.py`: Must contain a `get_latest_stable_models(client)` function that:
   - Fetches all active models via `client.models.list()`.
   - Ignores experimental, preview, and fine-tuned (`-001`) models.
   - Categorizes and sorts stable versions of standard `flash` and `flash-lite`.
   - Returns a dictionary: `{"latest_flash": "...", "latest_flash_lite": "..."}`.
4. `__init__.py`: Must explicitly expose the `get_latest_stable_models` function to the package root.