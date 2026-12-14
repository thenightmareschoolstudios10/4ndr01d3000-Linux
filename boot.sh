#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
mkdir -p "$ROOT_DIR/MEMORIA/P41NT"

clear || true
cat <<'BANNER'

  ############################################
  #                                          #
  #            4 n d r 0 i d 3 0 0 0         #
  #                 v1.0                     #
  #              Debian edition              #
  #                                          #
  ############################################
BANNER
echo "  [ OK ] Memoria preparada."
sleep 1
exec "$ROOT_DIR/KERNEL.sh"
