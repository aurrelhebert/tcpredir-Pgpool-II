#!/usr/bin/env bash

set -e

python3 -m http.server -d false 8080 &

socat TCP-LISTEN:${REDIR_TCP_PORT},fork TCP:127.0.0.1:5432
