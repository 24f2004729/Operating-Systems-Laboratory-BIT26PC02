#!/usr/bin/env bash
# ==============================================================================
# Assignment 1 - Script 03: Text Processing & File Discovery
# Course : Operating Systems Laboratory (BIT26PC02)
# Covers : grep, sed, find, diff, tac, cat, ls, touch, test, while read loop
# ==============================================================================

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DATA_DIR="$(cd "${SCRIPT_DIR}/../sample_data" && pwd)"
STUDENTS_ORIG="${DATA_DIR}/students.txt"
STUDENTS_UPD="${DATA_DIR}/students_updated.txt"
WORK_DIR="/tmp/os_lab_assign1_textproc"

cleanup() {
    rm -rf "${WORK_DIR}"
}
trap cleanup EXIT

rm -rf "${WORK_DIR}"
mkdir -p "${WORK_DIR}/reports" "${WORK_DIR}/backups"
cp "${STUDENTS_ORIG}" "${WORK_DIR}/students_work.txt"
cp "${STUDENTS_UPD}" "${WORK_DIR}/backups/students_updated.txt"
touch "${WORK_DIR}/reports/empty_audit.log"

echo "============================================================"
echo "  SCRIPT 03: TEXT PROCESSING & FILE DISCOVERY DEMO"
echo "============================================================"

# ------------------------------------------------------------------------------
# 1. grep: basic, case-insensitive, invert, count, word-boundary, extended regex
# ------------------------------------------------------------------------------
echo ""
echo "--- [1] grep ---"
echo "[grep '|A|'] Students in Division A:"
grep "|A|" "${STUDENTS_ORIG}"

echo ""
echo "[grep -in 'pat'] Case-insensitive partial name search with line numbers:"
grep -in "pat" "${STUDENTS_ORIG}"

echo ""
echo "[grep -c '|A+$'] Count of A+ grade students:"
grep -c "|A+$" "${STUDENTS_ORIG}"

echo ""
echo "[grep -E '\|(9[0-9]|100)\|'] Extended regex (Marks 90-100):"
grep -E '\|(9[0-9]|100)\|' "${STUDENTS_ORIG}"

echo ""
echo "[grep -v '^RollNo' | grep -v '|F$'] Exclude header and failing student:"
grep -v "^RollNo" "${STUDENTS_ORIG}" | grep -v "|F$"

# ------------------------------------------------------------------------------
# 2. sed: non-destructive transform, range print, delete, in-place edit on copy
# ------------------------------------------------------------------------------
echo ""
echo "--- [2] sed ---"
echo "[sed 's/|/ | /g'] Format pipe-delimited table into spaced columns:"
sed 's/|/ | /g' "${STUDENTS_ORIG}"

echo ""
echo "[sed -n '1p;2,4p'] Print header (line 1) and records 2 to 4:"
sed -n '1p;2,4p' "${STUDENTS_ORIG}"

echo ""
echo "[sed -i] In-place edit on temp copy (promote Priya Mehta 38|F -> 49|D):"
sed -i 's/110|Priya Mehta|C|38|F/110|Priya Mehta|C|49|D/' "${WORK_DIR}/students_work.txt"
grep "Priya Mehta" "${WORK_DIR}/students_work.txt"

echo ""
echo "[sed -e '/^RollNo/d' -e 's/|/,/g'] Convert records (without header) to CSV:"
sed -e '/^RollNo/d' -e 's/|/,/g' "${WORK_DIR}/students_work.txt" | head -n 5

# ------------------------------------------------------------------------------
# 3. tac: reversing line orde
# ------------------------------------------------------------------------------
echo ""
echo "--- [3] tac ---"
echo "[tail -n +2 | tac] Last 5 students displayed in reverse order:"
tail -n +2 "${STUDENTS_ORIG}" | tac | head -n 5

echo ""
echo "[grep '|B|' | tac] Division B students reversed:"
grep "|B|" "${STUDENTS_ORIG}" | tac

# ------------------------------------------------------------------------------
# 4. diff: comparing original vs updated dataset
# ------------------------------------------------------------------------------
echo ""
echo "--- [4] diff ---"
echo "[diff -u] Unified comparison (students.txt -> students_updated.txt):"
set +e
diff -u \
    --label "students.txt" \
    --label "students_updated.txt" \
    "${STUDENTS_ORIG}" "${STUDENTS_UPD}"
echo "Exit status: $? (0=same, 1=different, 2=error)"

echo ""
echo "[diff -u] Comparison after in-place sed edit on temp copy:"
diff -u \
    --label "students_work.txt (after sed)" \
    --label "students_updated.txt" \
    "${WORK_DIR}/students_work.txt" "${STUDENTS_UPD}"
echo "Exit status: $?"
set -e

# ------------------------------------------------------------------------------
# 5. find: locating files by name, type, depth, size, and -exec
# ------------------------------------------------------------------------------
echo ""
echo "--- [5] find ---"
echo "[find -maxdepth 2 -type f | sort] Files up to depth 2:"
find "${WORK_DIR}" -maxdepth 2 -type f | sort

echo ""
echo "[find -type f -size +0c | while read] Non-empty files with line count:"
find "${WORK_DIR}" -type f -size +0c | sort | while IFS= read -r filepath; do
    lines=$(wc -l < "${filepath}" | tr -d ' ')
    echo "  ${filepath} -> ${lines} lines"
done

echo ""
echo "[find -name '*.log' -empty] Empty log files:"
find "${WORK_DIR}" -name "*.log" -empty

# ------------------------------------------------------------------------------
# 6. while IFS= read -r loop: aggregate statistics from students.txt
# ------------------------------------------------------------------------------
echo ""
echo "--- [6] File Parsing with while read + Arithmetic Comparison ---"
total_students=0
passed=0
failed=0
top_marks=-1
top_student=""
sum_marks=0

while IFS='|' read -r roll name div marks grade; do
    if [ "${roll}" = "RollNo" ]; then
        continue
    fi
    total_students=$(( total_students + 1 ))
    sum_marks=$(( sum_marks + marks ))
    if [ "${marks}" -ge 40 ]; then
        passed=$(( passed + 1 ))
    else
        failed=$(( failed + 1 ))
    fi
    if [ "${marks}" -gt "${top_marks}" ]; then
        top_marks=${marks}
        top_student="${name} (Roll ${roll}, Div ${div})"
    fi
done < "${STUDENTS_ORIG}"

avg_marks=$(( sum_marks / total_students ))
echo "Total Students : ${total_students}"
echo "Passed (>= 40) : ${passed}"
echo "Failed (<  40) : ${failed}"
echo "Average Marks  : ${avg_marks}"
echo "Top Scorer     : ${top_student} with ${top_marks} marks"

echo ""
echo "============================================================"
echo "  SCRIPT 03 COMPLETED SUCCESSFULLY (temp workspace cleaned)"
echo "============================================================"
