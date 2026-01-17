#!/bin/bash
# Convenience installer for ysat

set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

"$SCRIPT_DIR/ysat" install
