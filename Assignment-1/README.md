# Assignment 1: Application of Basic Linux Commands and Bash Scripting

**Course:** Operating Systems Laboratory (`BIT26PC02`)  
**Program:** T.Y. B.Tech Information Technology, PCCoE Pune (Batch 2024–28)

---

## Aim

To study, apply, and verify basic Linux commands (`echo`, `ls`, `read`, `cat`, `touch`, `test`, `grep`, `sed`, `find`, `diff`, `tac`) along with Bash scripting constructs (variables, arithmetic comparisons, conditionals, `for`/`while`/`until` loops, conditional loop control, functions, and input validation).

---

## Objectives

1. Use essential Linux file, directory, and display commands (`echo`, `ls`, `touch`, `cat`, `tac`).
2. Read and validate user input using `read` and evaluate file, string, and numeric conditions using `test` / `[ ]`.
3. Implement arithmetic operations, arithmetic comparisons, branching (`if`/`elif`/`else`, `case`), and loops (`for`, `while`, `until`, `break`, `continue`).
4. Search, filter, transform, locate, and compare files using `grep`, `sed`, `find`, and `diff`.
5. Combine all commands into a modular, menu-driven Bash application with safe temporary workspace handling.

---

## Environment Used for Execution

| Component | Version / Details |
| --- | --- |
| Operating System | Ubuntu 26.04 LTS (Resolute Raccoon) on WSL2 |
| Kernel | `6.6.114.1-microsoft-standard-WSL2` (`x86_64`) |
| Shell | GNU Bash `5.3.9(1)-release` |
| `grep` | GNU grep `3.12` |
| `sed` | GNU sed `4.9` |
| `find` | GNU findutils `4.10.0` |
| `diff` | GNU diffutils `3.12` |
| `tac` | uutils coreutils `0.8.0` |

---

## Directory Structure

```text
Assignment-1/
├── README.md
├── run_all.sh
├── sample_data/
│   ├── students.txt
│   └── students_updated.txt
├── scripts/
│   ├── 01_basic_commands.sh
│   ├── 02_loops_and_arithmetic.sh
│   ├── 03_text_processing.sh
│   └── 04_student_records_manager.sh
└── output/
    ├── 01_basic_commands.log
    ├── 02_loops_and_arithmetic.log
    ├── 03_text_processing.log
    └── 04_student_records_manager.log
```

---

## Command & Construct Reference

| Topic | Purpose | Key Options / Syntax Demonstrated |
| --- | --- | --- |
| `echo` | Print text, variables, and escape sequences | `-n` (no newline), `-e` (escapes `\t`, `\n`), single vs double quotes, `$(...)` |
| `ls` | List directory contents | Default, `-la` (all incl. hidden, long format), `-lhR` (human-readable recursive) |
| `read` | Read user input from stdin or file | `read -r -p "Prompt: " var`, `while IFS='\|' read -r ...` |
| `cat` | Create, view, number, and concatenate files | Heredoc `cat << 'EOF' > file`, `-n` (line numbers), concatenation |
| `touch` | Create empty files and set/update timestamps | Multiple files, hidden files, `-d "2026-01-15 10:30:00"` |
| `test` / `[ ]` | Evaluate file, string, and numeric conditions | `-d`, `-f`, `-s`, `-r`, `-w`, `-n`, `=`, `-eq`, `-ne`, `-gt`, `-ge`, `-lt`, `-le` |
| **Loops** | Repeat execution over ranges, lists, or conditions | `for i in {1..6}`, C-style `for ((i=1; i<=n; i++))`, nested `for`, `while`, `until` |
| **Arithmetic Comparison** | Perform integer math and comparisons | `$(( a + b ))`, `(( i % 2 == 0 ))`, `-eq`, `-ne`, `-gt`, `-lt`, `-ge`, `-le` |
| **Conditional Loops** | Control flow inside loops | `if`/`elif`/`else`, `case`, `continue` (skip iteration), `break` (exit loop) |
| `grep` | Search text lines matching patterns | Basic match, `-i` (ignore case), `-n` (line number), `-c` (count), `-v` (invert), `-E` (regex) |
| `sed` | Stream-edit text without or with in-place changes | `s/old/new/g`, `-n '1p;2,4p'`, `/pattern/d`, `-e` multiple commands, `-i` (on temp copy) |
| `find` | Search files and directories by attributes | `-type f`, `-type d`, `-name '*.txt'`, `-empty`, `-maxdepth 2`, `-size +0c` |
| `diff` | Compare files line by line and check exit code | `-q` (quiet), `-u` (unified diff), exit codes `0` (identical) / `1` (differs) |
| `tac` | Print lines of a file in reverse order | `tac file`, `cat -n file \| tac`, `tail -n +2 file \| tac` |
| **Bash Scripting** | Build robust, maintainable scripts | `#!/usr/bin/env bash`, `set -euo pipefail`, functions, `local`, `trap cleanup EXIT`, input validation |

---

## Script Descriptions

### 1. [`scripts/01_basic_commands.sh`](./scripts/01_basic_commands.sh)
Creates an isolated temporary workspace under `/tmp/os_lab_assign1_basic` (automatically deleted on exit via `trap`) and demonstrates `echo`, `touch`, `cat`, `tac`, `ls`, `test`, `grep`, `sed`, `find`, and `diff`.

### 2. [`scripts/02_loops_and_arithmetic.sh`](./scripts/02_loops_and_arithmetic.sh)
Demonstrates `read` (interactive or piped stdin), integer validation, arithmetic operations (`+`, `-`, `*`, `/`, `%` with divide-by-zero protection), all six arithmetic comparisons (`-eq`, `-ne`, `-gt`, `-ge`, `-lt`, `-le`), `if`/`elif`/`else` + `case` grade classification, list and C-style `for` loops (factorial), `while` loop (sum of digits and Fibonacci series), `until` loop (countdown), `continue`/`break` conditional loop control, and nested loops (number triangle pattern).

### 3. [`scripts/03_text_processing.sh`](./scripts/03_text_processing.sh)
Uses [`sample_data/students.txt`](./sample_data/students.txt) and [`sample_data/students_updated.txt`](./sample_data/students_updated.txt) to demonstrate `grep` (including extended regex), `sed` (formatting, range printing, CSV conversion, and in-place editing on a temporary copy), `tac`, `diff -u`, `find`, and record aggregation with `while IFS='|' read -r` (total students, pass/fail counts, integer average, and top scorer).

### 4. [`scripts/04_student_records_manager.sh`](./scripts/04_student_records_manager.sh)
An integrated, menu-driven CLI mini-application combining every syllabus command:
1. View all records (`cat -n`)
2. View records in reverse order (`tac`)
3. Add a record with duplicate/range validation (`read` + arithmetic grading)
4. Search records (`grep -in`)
5. Update student marks in place (`sed -i` using `#` as delimiter to safely handle `|`-delimited rows)
6. Delete a record (`sed -i`)
7. Compare current data against the initial session snapshot (`diff -u`)
8. Inspect workspace files (`ls -la` & `find`)
9. Exit cleanly

By default it operates on a temporary copy under `/tmp/os_lab_assign1_mgr` so `sample_data/students.txt` remains untouched. You can pass a custom database path as the first argument (`./scripts/04_student_records_manager.sh /path/to/students.txt`) to persist changes.

---

## How to Run

### Run All Scripts Automatically (Non-Interactive)

```bash
cd Assignment-1
chmod +x run_all.sh scripts/*.sh
./run_all.sh
```

This runs all four scripts with sample inputs and writes the captured logs into [`output/`](./output/).

### Run Individual Scripts Interactively

```bash
./scripts/01_basic_commands.sh
./scripts/02_loops_and_arithmetic.sh
./scripts/03_text_processing.sh
./scripts/04_student_records_manager.sh
```

### Syntax Check Only

```bash
for f in run_all.sh scripts/*.sh; do bash -n "$f"; done
```

---

## Verified Execution Outputs

All outputs below were captured directly from Ubuntu 26.04 LTS (WSL2, GNU Bash 5.3.9) by executing `./run_all.sh`. Full raw logs are linked for each script.

### Full Output Logs
- [`output/01_basic_commands.log`](./output/01_basic_commands.log)
- [`output/02_loops_and_arithmetic.log`](./output/02_loops_and_arithmetic.log)
- [`output/03_text_processing.log`](./output/03_text_processing.log)
- [`output/04_student_records_manager.log`](./output/04_student_records_manager.log)

### Sample Highlights

**`01_basic_commands.sh` (`test` & `diff -u`):**
```text
test -d notes          : PASS (directory exists)
test -f && -s summary  : PASS (regular non-empty file)
test ! -s empty.txt    : PASS (file is empty, 0 bytes)
test -r && -w empty    : PASS (readable and writable)
test string equality   : PASS (label == BIT26PC02)
test -eq line count    : PASS (syllabus_summary.txt has 8 lines)

[diff -q] students.txt vs identical copy -> exit code: 0 (0 = identical)
[diff exit code] 1 (1 = differences found)
```

**`02_loops_and_arithmetic.sh` (piped input: `Aarav`, `25`, `12`, `84`, `6`, `4829`):**
```text
  Sum        : 25 + 12 = 37
  Difference : 25 - 12 = 13
  Product    : 25 * 12 = 300
  Quotient   : 25 / 12 = 2
  Remainder  : 25 % 12 = 1
Student : Aarav | Marks : 84 | Grade : A | Remark : Distinction
C-style for loop factorial: 6! = 720
Sum of digits of 4829 = 23
First 8 Fibonacci terms (while loop): 0 1 1 2 3 5 8 13
Countdown using until loop: 5 4 3 2 1 GO!
```

**`03_text_processing.sh` (aggregation over `sample_data/students.txt`):**
```text
Total Students : 10
Passed (>= 40) : 9
Failed (<  40) : 1
Average Marks  : 69
Top Scorer     : Kabir Verma (Roll 107, Div C) with 95 marks
```

**`04_student_records_manager.sh` (add `111`, update `110`, delete `104`, `diff -u`):**
```diff
--- initial_snapshot.txt
+++ current_records.txt
@@ -2,10 +2,10 @@
 101|Aarav Sharma|A|88|A
 102|Diya Patel|B|74|B
 103|Rohan Deshmukh|A|92|A+
-104|Sneha Kulkarni|C|61|C
 105|Vikram Joshi|B|45|D
 106|Meera Nair|A|79|B+
 107|Kabir Verma|C|95|A+
 108|Ananya Iyer|B|53|C
 109|Siddharth Rao|A|68|B
-110|Priya Mehta|C|38|F
+110|Priya Mehta|C|49|D
+111|Neha Patil|A|84|A
```

---

## Syllabus Coverage Verification

| Syllabus Item | Status | Covered In |
| --- | --- | --- |
| `echo` | Verified | `01_basic_commands.sh`, `02`, `03`, `04` |
| `ls` | Verified | `01_basic_commands.sh`, `04_student_records_manager.sh` |
| `read` | Verified | `02_loops_and_arithmetic.sh`, `03`, `04` |
| `cat` | Verified | `01_basic_commands.sh`, `04_student_records_manager.sh` |
| `touch` | Verified | `01_basic_commands.sh`, `03`, `04` |
| `test` | Verified | `01_basic_commands.sh`, `02`, `04` |
| Loops (`for`, `while`, `until`, nested) | Verified | `02_loops_and_arithmetic.sh`, `03`, `04` |
| Arithmetic comparison (`-eq`, `-ne`, `-gt`, `-ge`, `-lt`, `-le`) | Verified | `02_loops_and_arithmetic.sh`, `03`, `04` |
| Conditional loops (`if`/`elif`/`else`, `case`, `break`, `continue`) | Verified | `02_loops_and_arithmetic.sh`, `03`, `04` |
| `grep` | Verified | `01_basic_commands.sh`, `03`, `04` |
| `sed` | Verified | `01_basic_commands.sh`, `03`, `04` |
| `find` | Verified | `01_basic_commands.sh`, `03`, `04` |
| `diff` | Verified | `01_basic_commands.sh`, `03`, `04` |
| `tac` | Verified | `01_basic_commands.sh`, `03`, `04` |
| Bash scripting (functions, validation, `trap`, `set -euo pipefail`) | Verified | All scripts |

---

## Key Viva Questions

1. **What is the difference between single quotes (`'...'`) and double quotes (`"..."`) in Bash?**  
   Single quotes preserve every character literally, whereas double quotes allow variable expansion (`$var`), command substitution (`$(...)`), and certain backslash escapes.
2. **Why is `read -r` recommended?**  
   `-r` prevents `read` from treating backslashes (`\`) as escape characters, ensuring raw input is preserved accurately.
3. **What do `diff` exit codes `0`, `1`, and `2` mean?**  
   `0` means files are identical, `1` means differences were found, and `2` indicates an error (such as a missing file).
4. **How does `tac` differ from `cat`?**  
   `cat` prints lines top-to-bottom (first line to last line), while `tac` prints lines bottom-to-top (last line to first line).
5. **What is the difference between `while` and `until` loops?**  
   `while` executes as long as its condition evaluates to true (exit status `0`); `until` executes as long as its condition evaluates to false (non-zero exit status) and stops once it becomes true.
6. **Why does `04_student_records_manager.sh` use `#` as the `sed` delimiter?**  
   Because the records themselves use `|` as the field separator; using `|` as the `sed` delimiter would conflict with the data and cause a syntax error.

---

## Conclusion

All required basic Linux commands and Bash scripting constructs for Assignment 1 were implemented, tested on Ubuntu 26.04 LTS (WSL2, GNU Bash 5.3.9), and verified through real execution logs and an integrated Student Records Manager CLI tool.
