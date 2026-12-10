#!/bin/bash
set -euo pipefail
PRODUCT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "${PRODUCT_DIR}/../scripts/vivado_env.sh"

vivado -mode batch -source "${PRODUCT_DIR}/scripts/vivado/export_u200_artifacts.tcl" \
    -tclargs "${PRODUCT_DIR}/vivado/project/antsdr_u200/antsdr_u200.xpr" \
    "${PRODUCT_DIR}/artifacts"
