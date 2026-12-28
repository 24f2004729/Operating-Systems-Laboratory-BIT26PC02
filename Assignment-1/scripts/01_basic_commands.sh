#!/usr/bin/env bash
# ==============================================================================
# Assignment 1 - Script 01: Basic Linux Commands Demonstration
# Course : Operating Systems Laboratory (BIT26PC02)
# Covers : echo, ls, touch, cat, tac, test, grep, sed, find, diff
# ==============================================================================

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DATA_DIR="$(cd "${SCRIPT_DIR}/../sample_data" && pwd)"
WORK_DIR="/tmp/os_lab_assign1_basic"

cleanup() {
    rm -rf "${WORK_DIR}"
}
trap cleanup EXIT

rm -rf "${WORK_DIR}"
mkdir -p "${WORK_DIR}/notes" "${WORK_DIR}/archive"

echo "============================================================"
echo "  SCRIPT 01: BASIC LINUX COMMANDS DEMO"
echo "============================================================"

# ------------------------------------------------------------------------------
# 1. echo: printing text, escape sequences, quoting, command substitution
# ------------------------------------------------------------------------------
echo ""
echo "--- [1] echo ---"
course="Operating Systems Lab"
code="BIT26PC02"
echo "Course Name  : ${course} (${code})"
echo 'Literal Text : ${course} (${code})  [single quotes disable expansion]'
echo -n "Inline Print : "
echo "continues on the same line"
echo -e "Formatted    :\tLine 1\n\t\tLine 2\n\t\tLine 3"
echo "Shell        : Bash ${BASH_VERSION} | Today: $(date +%Y-%m-%d)"

# ------------------------------------------------------------------------------
# 2. touch: creating empty files and updating timestamps
# ------------------------------------------------------------------------------
echo ""
echo "--- [2] touch ---"
touch "${WORK_DIR}/empty.txt"
touch "${WORK_DIR}/notes/os_unit1.txt" "${WORK_DIR}/notes/os_unit2.txt"
touch "${WORK_DIR}/archive/old_log.log"
touch "${WORK_DIR}/.hidden_config"
touch -d "2026-01-15 10:30:00" "${WORK_DIR}/archive/old_log.log"
echo "Created empty files, nested notes, a hidden file, and set timestamp on old_log.log."

# ------------------------------------------------------------------------------
# 3. cat: creating files with heredoc, displaying, numbering, concatenating
# ------------------------------------------------------------------------------
echo ""
echo "--- [3] cat ---"
cat << 'EOF' > "${WORK_DIR}/notes/os_unit1.txt"
Process Management
CPU Scheduling
Threads and Concurrency
Synchronization with Semaphores
EOF

cat << 'EOF' > "${WORK_DIR}/notes/os_unit2.txt"
Deadlock Avoidance
Memory Management
Page Replacement Algorithms
Disk Scheduling
EOF

echo "[cat -n] os_unit1.txt with line numbers:"
cat -n "${WORK_DIR}/notes/os_unit1.txt"

echo ""
echo "[cat] Concatenating unit1 and unit2 into syllabus_summary.txt:"
cat "${WORK_DIR}/notes/os_unit1.txt" "${WORK_DIR}/notes/os_unit2.txt" > "${WORK_DIR}/syllabus_summary.txt"
cat -n "${WORK_DIR}/syllabus_summary.txt"

# ------------------------------------------------------------------------------
# 4. tac: displaying files in reverse line orde
# ------------------------------------------------------------------------------
echo ""
echo "--- [4] tac ---"
echo "[tac] os_unit1.txt reversed:"
tac "${WORK_DIR}/notes/os_unit1.txt"

echo ""
echo "[cat -n | tac] Numbered lines printed in reverse order:"
cat -n "${WORK_DIR}/notes/os_unit2.txt" | tac

# ------------------------------------------------------------------------------
# 5. ls: listing directory contents with common options
# ------------------------------------------------------------------------------
echo ""
echo "--- [5] ls ---"
echo "[ls] Default listing of ${WORK_DIR}:"
ls "${WORK_DIR}"

echo ""
echo "[ls -la] All files including hidden files with permissions & sizes:"
ls -la "${WORK_DIR}"

echo ""
echo "[ls -lhR] Recursive human-readable listing:"
ls -lhR "${WORK_DIR}"

# ------------------------------------------------------------------------------
# 6. test: file, string, and numeric checks
# ------------------------------------------------------------------------------
echo ""
echo "--- [6] test ---"
if test -d "${WORK_DIR}/notes"; then
    echo "test -d notes          : PASS (directory exists)"
fi

if test -f "${WORK_DIR}/syllabus_summary.txt" && test -s "${WORK_DIR}/syllabus_summary.txt"; then
    echo "test -f && -s summary  : PASS (regular non-empty file)"
fi

if test ! -s "${WORK_DIR}/empty.txt"; then
    echo "test ! -s empty.txt    : PASS (file is empty, 0 bytes)"
fi

if test -r "${WORK_DIR}/empty.txt" && test -w "${WORK_DIR}/empty.txt"; then
    echo "test -r && -w empty    : PASS (readable and writable)"
fi

label="BIT26PC02"
if test -n "${label}" && test "${label}" = "BIT26PC02"; then
    echo "test string equality   : PASS (label == BIT26PC02)"
fi

line_count=$(wc -l < "${WORK_DIR}/syllabus_summary.txt" | tr -d ' ')
if test "${line_count}" -eq 8; then
    echo "test -eq line count    : PASS (syllabus_summary.txt has ${line_count} lines)"
fi

# ------------------------------------------------------------------------------
# 7. grep: searching patterns inside files
# ------------------------------------------------------------------------------
echo ""
echo "--- [7] grep ---"
echo "[grep -in 'scheduling'] Case-insensitive match with line numbers:"
grep -in "scheduling" "${WORK_DIR}/syllabus_summary.txt"

echo ""
echo "[grep -c 'Management'] Count matching lines:"
grep -c "Management" "${WORK_DIR}/syllabus_summary.txt"

echo ""
echo "[grep -v 'Management'] Invert match (lines without 'Management'):"
grep -v "Management" "${WORK_DIR}/syllabus_summary.txt"

# ------------------------------------------------------------------------------
# 8. sed: stream editing (substitute, print range, delete)
# ------------------------------------------------------------------------------
echo ""
echo "--- [8] sed ---"
echo "[sed 's/Management/Control/g'] Replace text on stdout (original untouched):"
sed 's/Management/Control/g' "${WORK_DIR}/syllabus_summary.txt"

echo ""
echo "[sed -n '2,4p'] Print only lines 2 to 4:"
sed -n '2,4p' "${WORK_DIR}/syllabus_summary.txt"

echo ""
echo "[sed '/Deadlock/d'] Delete lines containing 'Deadlock':"
sed '/Deadlock/d' "${WORK_DIR}/notes/os_unit2.txt"

# ------------------------------------------------------------------------------
# 9. find: locating files and directories by criteria
# ------------------------------------------------------------------------------
echo ""
echo "--- [9] find ---"
echo "[find -type f | sort] All regular files:"
find "${WORK_DIR}" -type f | sort

echo ""
echo "[find -name '*.txt' | sort] All .txt files:"
find "${WORK_DIR}" -name "*.txt" | sort

echo ""
echo "[find -type f -empty | sort] All empty (0-byte) files:"
find "${WORK_DIR}" -type f -empty | sort

echo ""
echo "[find -type d | sort] All directories:"
find "${WORK_DIR}" -type d | sort

# ------------------------------------------------------------------------------
# 10. diff: comparing two files and inspecting exit status
# ------------------------------------------------------------------------------
echo ""
echo "--- [10] diff ---"
cp "${DATA_DIR}/students.txt" "${WORK_DIR}/students_copy.txt"

set +e
diff -q "${DATA_DIR}/students.txt" "${WORK_DIR}/students_copy.txt"
same_status=$?
set -e
echo "[diff -q] students.txt vs identical copy -> exit code: ${same_status} (0 = identical)"

echo ""
echo "[diff -u] Unified diff between students.txt and students_updated.txt:"
set +e
diff -u \
    --label "students.txt" \
    --label "students_updated.txt" \
    "${DATA_DIR}/students.txt" "${DATA_DIR}/students_updated.txt"
diff_status=$?
set -e
echo "[diff exit code] ${diff_status} (1 = differences found)"

echo ""
echo "============================================================"
echo "  SCRIPT 01 COMPLETED SUCCESSFULLY (temp workspace cleaned)"
echo "============================================================"
