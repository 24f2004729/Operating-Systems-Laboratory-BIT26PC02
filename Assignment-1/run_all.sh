#!/usr/bin/env bash
# ==============================================================================
# Assignment 1 - Automated Runner Script
# Executes all 4 scripts non-interactively with sample inputs and captures
# genuine execution logs into Assignment-1/output/.
# ==============================================================================

set -euo pipefail

ASSIGN_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SCRIPTS_DIR="${ASSIGN_DIR}/scripts"
OUT_DIR="${ASSIGN_DIR}/output"

mkdir -p "${OUT_DIR}"

chmod +x "${SCRIPTS_DIR}"/*.sh

echo "[1/4] Running 01_basic_commands.sh ..."
bash "${SCRIPTS_DIR}/01_basic_commands.sh" > "${OUT_DIR}/01_basic_commands.log" 2>&1

echo "[2/4] Running 02_loops_and_arithmetic.sh ..."
printf "Aarav\n25\n12\n84\n6\n4829\n" | \
    bash "${SCRIPTS_DIR}/02_loops_and_arithmetic.sh" > "${OUT_DIR}/02_loops_and_arithmetic.log" 2>&1

echo "[3/4] Running 03_text_processing.sh ..."
bash "${SCRIPTS_DIR}/03_text_processing.sh" > "${OUT_DIR}/03_text_processing.log" 2>&1

echo "[4/4] Running 04_student_records_manager.sh ..."
printf "1\n3\n111\nNeha Patil\nA\n84\n4\n|A|\n5\n110\n49\n6\n104\n2\n7\n8\n9\n" | \
    bash "${SCRIPTS_DIR}/04_student_records_manager.sh" > "${OUT_DIR}/04_student_records_manager.log" 2>&1

echo "All scripts executed successfully! Logs saved in: ${OUT_DIR}"
ls -lh "${OUT_DIR}"
