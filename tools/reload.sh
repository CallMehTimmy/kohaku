#!/bin/sh
cd "$(dirname "$0")/.." && python tools/bundle.py >/dev/null && python tools/harness.py "$1" >/dev/null && echo rebuilt
