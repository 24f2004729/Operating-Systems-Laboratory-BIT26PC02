#!/usr/bin/env bash
# ==============================================================================
# Assignment 1 - Script 02: read, Arithmetic Comparisons, Loops & Conditionals
# Course : Operating Systems Laboratory (BIT26PC02)
# Covers : read, echo, test, arithmetic comparisons (-eq,-ne,-gt,-ge,-lt,-le),
#          if/elif/else, case, for, while, until, conditional loops (break/continue)
# ==============================================================================

set -euo pipefail

echo "============================================================"
echo "  SCRIPT 02: READ, ARITHMETIC, LOOPS & CONDITIONALS DEMO"
echo "============================================================"

# ------------------------------------------------------------------------------
# 1. read: reading user input (works both interactively and via piped stdin)
# ------------------------------------------------------------------------------
echo ""
echo "--- [1] read & Basic Arithmetic Comparison ---"
read -r -p "Enter student name: " student_name
if [[ -t 0 ]]; then :; else echo "Input student_name  : ${student_name}"; fi

read -r -p "Enter first integer (a): " num_a
read -r -p "Enter second integer (b): " num_b
if [[ -t 0 ]]; then :; else
    echo "Input num_a         : ${num_a}"
    echo "Input num_b         : ${num_b}"
fi

# Validate both inputs are integers using regex
if ! [[ "${num_a}" =~ ^-?[0-9]+$ && "${num_b}" =~ ^-?[0-9]+$ ]]; then
    echo "Error: Both inputs must be valid integers." >&2
    exit 1
fi

echo ""
echo "Arithmetic Operations:"
echo "  Sum        : ${num_a} + ${num_b} = $(( num_a + num_b ))"
echo "  Difference : ${num_a} - ${num_b} = $(( num_a - num_b ))"
echo "  Product    : ${num_a} * ${num_b} = $(( num_a * num_b ))"
if test "${num_b}" -ne 0; then
    echo "  Quotient   : ${num_a} / ${num_b} = $(( num_a / num_b ))"
    echo "  Remainder  : ${num_a} % ${num_b} = $(( num_a % num_b ))"
else
    echo "  Quotient   : undefined (division by zero prevented)"
fi

echo ""
echo "Arithmetic Comparisons using test / [ ]:"
if [ "${num_a}" -eq "${num_b}" ]; then
    echo "  [ -eq ] ${num_a} is equal to ${num_b}"
else
    echo "  [ -ne ] ${num_a} is not equal to ${num_b}"
fi

if [ "${num_a}" -gt "${num_b}" ]; then
    echo "  [ -gt ] ${num_a} is greater than ${num_b}"
elif [ "${num_a}" -lt "${num_b}" ]; then
    echo "  [ -lt ] ${num_a} is less than ${num_b}"
fi

if [ "${num_a}" -ge 10 ] && [ "${num_b}" -le 100 ]; then
    echo "  [ -ge / -le ] Range check passed: a >= 10 and b <= 100"
fi

# ------------------------------------------------------------------------------
# 2. if/elif/else & case: grade classification
# ------------------------------------------------------------------------------
echo ""
echo "--- [2] Conditional Branching (if/elif/else & case) ---"
read -r -p "Enter marks (0-100): " marks
if [[ -t 0 ]]; then :; else echo "Input marks         : ${marks}"; fi

if ! [[ "${marks}" =~ ^[0-9]+$ ]] || [ "${marks}" -lt 0 ] || [ "${marks}" -gt 100 ]; then
    echo "Error: Marks must be an integer between 0 and 100." >&2
    exit 1
fi

if [ "${marks}" -ge 90 ]; then
    grade="A+"
elif [ "${marks}" -ge 80 ]; then
    grade="A"
elif [ "${marks}" -ge 70 ]; then
    grade="B+"
elif [ "${marks}" -ge 60 ]; then
    grade="B"
elif [ "${marks}" -ge 50 ]; then
    grade="C"
elif [ "${marks}" -ge 40 ]; then
    grade="D"
else
    grade="F"
fi

case "${grade}" in
    A+|A) remark="Distinction" ;;
    B+|B) remark="First Class" ;;
    C)    remark="Second Class" ;;
    D)    remark="Pass Class" ;;
    F)    remark="Needs Improvement" ;;
esac

echo "Student : ${student_name} | Marks : ${marks} | Grade : ${grade} | Remark : ${remark}"

# ------------------------------------------------------------------------------
# 3. for loop: list iteration & C-style loop (factorial + prime check)
# ------------------------------------------------------------------------------
echo ""
echo "--- [3] for Loops ---"
echo "Even/Odd classification for 1..6:"
for i in {1..6}; do
    if (( i % 2 == 0 )); then
        echo "  ${i} -> even"
    else
        echo "  ${i} -> odd"
    fi
done

read -r -p "Enter n for factorial (0-15): " fact_n
if [[ -t 0 ]]; then :; else echo "Input fact_n        : ${fact_n}"; fi

if ! [[ "${fact_n}" =~ ^[0-9]+$ ]] || [ "${fact_n}" -gt 15 ]; then
    echo "Error: n must be an integer between 0 and 15." >&2
    exit 1
fi

factorial=1
for (( i = 1; i <= fact_n; i++ )); do
    factorial=$(( factorial * i ))
done
echo "C-style for loop factorial: ${fact_n}! = ${factorial}"

# ------------------------------------------------------------------------------
# 4. while loop: sum of digits & Fibonacci series
# ------------------------------------------------------------------------------
echo ""
echo "--- [4] while Loop ---"
read -r -p "Enter positive number for sum of digits: " digit_num
if [[ -t 0 ]]; then :; else echo "Input digit_num     : ${digit_num}"; fi

temp=${digit_num}
digit_sum=0
while [ "${temp}" -gt 0 ]; do
    rem=$(( temp % 10 ))
    digit_sum=$(( digit_sum + rem ))
    temp=$(( temp / 10 ))
done
echo "Sum of digits of ${digit_num} = ${digit_sum}"

echo -n "First 8 Fibonacci terms (while loop): "
fib_a=0
fib_b=1
count=1
while [ "${count}" -le 8 ]; do
    echo -n "${fib_a} "
    next=$(( fib_a + fib_b ))
    fib_a=${fib_b}
    fib_b=${next}
    count=$(( count + 1 ))
done
echo ""

# ------------------------------------------------------------------------------
# 5. until loop: runs until condition becomes true
# ------------------------------------------------------------------------------
echo ""
echo "--- [5] until Loop ---"
echo -n "Countdown using until loop: "
timer=5
until [ "${timer}" -eq 0 ]; do
    echo -n "${timer} "
    timer=$(( timer - 1 ))
done
echo "GO!"

# ------------------------------------------------------------------------------
# 6. Conditional loops: continue & break
# ------------------------------------------------------------------------------
echo ""
echo "--- [6] Conditional Loop Control (continue & break) ---"
echo "Scanning numbers 1..15 (skip multiples of 3 with continue, stop at 11 with break):"
for (( k = 1; k <= 15; k++ )); do
    if (( k % 3 == 0 )); then
        continue
    fi
    if [ "${k}" -eq 11 ]; then
        echo "  Reached sentinel ${k} -> break"
        break
    fi
    echo "  Processing: ${k}"
done

# ------------------------------------------------------------------------------
# 7. Nested loops: right-angled number triangle pattern
# ------------------------------------------------------------------------------
echo ""
echo "--- [7] Nested for Loops (Pattern) ---"
for (( row = 1; row <= 5; row++ )); do
    for (( col = 1; col <= row; col++ )); do
        echo -n "${col} "
    done
    echo ""
done

echo ""
echo "============================================================"
echo "  SCRIPT 02 COMPLETED SUCCESSFULLY"
echo "============================================================"
