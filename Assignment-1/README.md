# Assignment 1: Basic Linux Commands and Bash Scripting

**Course:** Operating Systems Laboratory (`BIT26PC02`)

## Aim
To practice basic Linux commands (`echo`, `ls`, `read`, `cat`, `touch`, `test`, `grep`, `sed`, `find`, `diff`, `tac`) and simple Bash scripting (loops, arithmetic comparisons, and conditionals).

## Files
```text
Assignment-1/
├── README.md
├── basic_commands.sh
├── loops_and_arithmetic.sh
├── sample1.txt
├── sample2.txt
└── output.txt
```

- [`basic_commands.sh`](./basic_commands.sh) — demonstrates `echo`, `touch`, `cat`, `tac`, `ls`, `test`, `grep`, `sed`, `find`, and `diff` using a temporary `demo/` folder (deleted at the end).
- [`loops_and_arithmetic.sh`](./loops_and_arithmetic.sh) — demonstrates `read`, arithmetic operations, arithmetic comparisons (`-eq`, `-ne`, `-gt`, `-ge`, `-le`), `if/elif/else`, `for`, `while`, `until`, `continue`, and `break`.
- [`sample1.txt`](./sample1.txt) & [`sample2.txt`](./sample2.txt) — small text files used with `diff`.
- [`output.txt`](./output.txt) — actual output captured on Ubuntu 26.04 LTS (WSL2, Bash 5.3.9).

## Commands Used

| Command | Use |
| --- | --- |
| `echo` | Print text and variables |
| `ls` | List files (`-l` for details) |
| `read` | Take input from the user |
| `cat` | Create and display file contents (`-n` for line numbers) |
| `touch` | Create empty files |
| `test` / `[ ]` | Check files, strings, and numbers |
| `grep` | Search for text (`-i` ignore case, `-n` line no., `-c` count, `-v` invert) |
| `sed` | Replace, print, or delete lines in text |
| `find` | Search files by name, type, or empty status |
| `diff` | Compare two files (`-u` unified format) |
| `tac` | Print lines of a file in reverse order |

## How to Run

```bash
cd Assignment-1
chmod +x basic_commands.sh loops_and_arithmetic.sh

./basic_commands.sh
./loops_and_arithmetic.sh
```

## Sample Output

Full output is saved in [`output.txt`](./output.txt).

### `basic_commands.sh` (excerpt)
```text
=== 7. grep ===
Lines containing 'Management':
1:Process Management
3:Memory Management
Count of lines with 'Management':
2

=== 8. sed ===
Replace 'Management' with 'Control':
Process Control
CPU Scheduling
Memory Control
Deadlock Handling

=== 10. diff ===
--- sample1.txt
+++ sample2.txt
@@ -1,5 +1,5 @@
 Apple
-Banana
+Blueberry
 Cherry
 Mango
-Orange
+Papaya
```

### `loops_and_arithmetic.sh` (inputs: `Ojas`, `20`, `10`)
```text
Hello, Ojas!
Sum: 30
Difference: 10
Product: 200
Quotient: 2

20 is greater than 10
a >= 10 and b <= 50

Sum of 1 to 5 = 15
5 4 3 2 1 Done!
```

## Conclusion
Basic Linux commands and Bash scripting concepts including `read`, arithmetic comparisons, conditionals, and loops were implemented and tested successfully on Ubuntu 26.04 LTS (WSL2).
