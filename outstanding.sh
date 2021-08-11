#!/bin/sh

SCRIPT_DIR=$(dirname $(readlink -f "$0"))
cd "$SCRIPT_DIR"

grep -rn Quotation --exclude="*.sh" --exclude-dir=".git" -l
