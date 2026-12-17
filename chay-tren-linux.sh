#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"
chmod +x ./g7-server 2>/dev/null || true
echo "G7 Manager dang khoi dong... (Ctrl+C de tat)"
exec ./g7-server "$@"
