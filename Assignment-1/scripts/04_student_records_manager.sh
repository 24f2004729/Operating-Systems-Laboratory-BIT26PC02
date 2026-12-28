#!/usr/bin/env bash
# ==============================================================================
# Assignment 1 - Script 04: Student Records Manager (Integrated Mini-App)
# Course : Operating Systems Laboratory (BIT26PC02)
# Covers : echo, ls, read, cat, touch, test, loops, arithmetic comparisons,
#          conditional loops, grep, sed, find, diff, tac, functions, trap
# Note   : Operates on a temporary copy of sample_data/students.txt by default
#          so sample_data/ stays clean. Pass a custom DB file path as $1 if desired.
# ==============================================================================

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SAMPLE_DB="$(cd "${SCRIPT_DIR}/../sample_data" && pwd)/students.txt"

if [ $# -ge 1 ]; then
    DB_DIR="$(dirname "$1")"
    DB_FILE="$1"
    CLEANUP_MODE=0
else
    DB_DIR="/tmp/os_lab_assign1_mgr"
    DB_FILE="${DB_DIR}/students.txt"
    CLEANUP_MODE=1
fi

BACKUP_FILE="${DB_DIR}/students_backup.txt"

cleanup() {
    if [ "${CLEANUP_MODE}" -eq 1 ]; then
        rm -rf "${DB_DIR}"
    fi
}
trap cleanup EXIT

compute_grade() {
    local m="$1"
    if [ "${m}" -ge 90 ]; then echo "A+"
    elif [ "${m}" -ge 80 ]; then echo "A"
    elif [ "${m}" -ge 70 ]; then echo "B+"
    elif [ "${m}" -ge 60 ]; then echo "B"
    elif [ "${m}" -ge 50 ]; then echo "C"
    elif [ "${m}" -ge 40 ]; then echo "D"
    else echo "F"
    fi
}

init_db() {
    mkdir -p "${DB_DIR}"
    if ! test -f "${DB_FILE}"; then
        touch "${DB_FILE}"
        if test -f "${SAMPLE_DB}"; then
            cp "${SAMPLE_DB}" "${DB_FILE}"
        else
            echo "RollNo|Name|Division|Marks|Grade" > "${DB_FILE}"
        fi
    fi
    cp "${DB_FILE}" "${BACKUP_FILE}"
}

list_records() {
    echo ""
    echo "[cat -n] Current Student Records:"
    cat -n "${DB_FILE}"
}

list_reversed() {
    echo ""
    echo "[tac] Records in Reverse Order (excluding header):"
    tail -n +2 "${DB_FILE}" | tac
}

add_record() {
    local roll name div marks grade
    read -r -p "Enter Roll No (digits): " roll
    read -r -p "Enter Name            : " name
    read -r -p "Enter Division (A/B/C): " div
    read -r -p "Enter Marks (0-100)   : " marks

    if ! [[ "${roll}" =~ ^[0-9]+$ ]]; then
        echo "Error: Roll No must be numeric."
        return
    fi
    if grep -q "^${roll}|" "${DB_FILE}"; then
        echo "Error: Roll No ${roll} already exists."
        return
    fi
    if ! [[ "${marks}" =~ ^[0-9]+$ ]] || [ "${marks}" -lt 0 ] || [ "${marks}" -gt 100 ]; then
        echo "Error: Marks must be an integer between 0 and 100."
        return
    fi

    grade="$(compute_grade "${marks}")"
    echo "${roll}|${name}|${div}|${marks}|${grade}" >> "${DB_FILE}"
    echo "Added record: ${roll}|${name}|${div}|${marks}|${grade}"
}

search_record() {
    local query
    read -r -p "Enter search keyword (name/roll/division/grade): " query
    echo ""
    echo "[grep -in '${query}'] Matching records:"
    if ! grep -in "${query}" "${DB_FILE}"; then
        echo "No matching records found."
    fi
}

update_marks() {
    local roll new_marks new_grade old_line new_line
    read -r -p "Enter Roll No to update : " roll
    read -r -p "Enter new Marks (0-100) : " new_marks

    if ! grep -q "^${roll}|" "${DB_FILE}"; then
        echo "Error: Roll No ${roll} not found."
        return
    fi
    if ! [[ "${new_marks}" =~ ^[0-9]+$ ]] || [ "${new_marks}" -lt 0 ] || [ "${new_marks}" -gt 100 ]; then
        echo "Error: Marks must be between 0 and 100."
        return
    fi

    old_line="$(grep "^${roll}|" "${DB_FILE}")"
    IFS='|' read -r r_id r_name r_div _r_marks _r_grade <<< "${old_line}"
    new_grade="$(compute_grade "${new_marks}")"
    new_line="${r_id}|${r_name}|${r_div}|${new_marks}|${new_grade}"

    # Use '#' as sed delimiter because records are pipe-delimited ('|')
    sed -i "s#^${roll}|.*#${new_line}#" "${DB_FILE}"
    echo "Updated via sed: ${old_line}  -->  ${new_line}"
}

delete_record() {
    local roll
    read -r -p "Enter Roll No to delete: " roll
    if ! grep -q "^${roll}|" "${DB_FILE}"; then
        echo "Error: Roll No ${roll} not found."
        return
    fi
    sed -i "/^${roll}|/d" "${DB_FILE}"
    echo "Deleted Roll No ${roll} via sed."
}

show_diff() {
    echo ""
    echo "[diff -u] Changes since session start:"
    set +e
    diff -u \
        --label "initial_snapshot.txt" \
        --label "current_records.txt" \
        "${BACKUP_FILE}" "${DB_FILE}"
    local rc=$?
    set -e
    if [ "${rc}" -eq 0 ]; then
        echo "No changes made yet (files are identical)."
    fi
}

inspect_files() {
    echo ""
    echo "[ls -la] Workspace directory listing:"
    ls -la "${DB_DIR}"
    echo ""
    echo "[find -type f] Files discovered in workspace:"
    find "${DB_DIR}" -type f | sort
}

print_menu() {
    echo ""
    echo "------------------------------------------------------------"
    echo "  Student Records Manager Menu"
    echo "------------------------------------------------------------"
    echo "  1. View all records (cat -n)"
    echo "  2. View records in reverse order (tac)"
    echo "  3. Add a student record (read + arithmetic grade)"
    echo "  4. Search records (grep)"
    echo "  5. Update student marks (sed)"
    echo "  6. Delete a student record (sed)"
    echo "  7. Show changes vs initial backup (diff -u)"
    echo "  8. Inspect workspace files (ls -la & find)"
    echo "  9. Exit"
    echo "------------------------------------------------------------"
}

main() {
    if [ "${CLEANUP_MODE}" -eq 1 ]; then
        rm -rf "${DB_DIR}"
    fi
    init_db

    echo "============================================================"
    echo "  SCRIPT 04: STUDENT RECORDS MANAGER (BIT26PC02)"
    echo "============================================================"
    echo "Database file: ${DB_FILE}"

    while true; do
        print_menu
        if ! read -r -p "Select an option [1-9]: " choice; then
            echo ""
            echo "EOF received. Exiting."
            break
        fi
        if [[ ! -t 0 ]]; then
            echo "Selected option: ${choice}"
        fi

        case "${choice}" in
            1) list_records ;;
            2) list_reversed ;;
            3) add_record ;;
            4) search_record ;;
            5) update_marks ;;
            6) delete_record ;;
            7) show_diff ;;
            8) inspect_files ;;
            9)
                echo "Exiting Student Records Manager."
                break
                ;;
            *)
                echo "Invalid option '${choice}'. Please enter a number from 1 to 9."
                ;;
        esac
    done

    echo "============================================================"
    echo "  SCRIPT 04 COMPLETED SUCCESSFULLY"
    echo "============================================================"
}

main
