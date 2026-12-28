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

## Basic Linux Commands Reference (36 Commands)

| # | Command | Syntax | Use | Example |
| --- | --- | --- | --- | --- |
| 1 | `echo` | `echo [options] [text]` | Print text or variable values on the screen | `echo "Hello, Linux!"` |
| 2 | `pwd` | `pwd` | Print the current working directory path | `pwd` |
| 3 | `ls` | `ls [options] [path]` | List files and folders in a directory | `ls -l` |
| 4 | `cd` | `cd [directory]` | Change the current directory | `cd Assignment-1` |
| 5 | `mkdir` | `mkdir [options] <dir_name>` | Create a new directory | `mkdir demo` |
| 6 | `rmdir` | `rmdir <dir_name>` | Delete an empty directory | `rmdir demo` |
| 7 | `touch` | `touch <file_name>` | Create an empty file or update its timestamp | `touch notes.txt` |
| 8 | `cp` | `cp [options] <source> <dest>` | Copy files or directories | `cp sample1.txt copy.txt` |
| 9 | `mv` | `mv <source> <dest>` | Move or rename a file or directory | `mv copy.txt backup.txt` |
| 10 | `rm` | `rm [options] <file_name>` | Delete files or directories | `rm backup.txt` |
| 11 | `cat` | `cat [options] <file_name>` | Display, create, or combine file contents | `cat -n sample1.txt` |
| 12 | `tac` | `tac <file_name>` | Display a file's lines in reverse order | `tac sample1.txt` |
| 13 | `head` | `head -n <N> <file_name>` | Show the first `N` lines of a file | `head -n 3 sample1.txt` |
| 14 | `tail` | `tail -n <N> <file_name>` | Show the last `N` lines of a file | `tail -n 3 sample1.txt` |
| 15 | `wc` | `wc [options] <file_name>` | Count lines, words, and characters in a file | `wc -l sample1.txt` |
| 16 | `sort` | `sort [options] <file_name>` | Sort lines of a file alphabetically or numerically | `sort sample1.txt` |
| 17 | `uniq` | `uniq [options] <file_name>` | Remove adjacent duplicate lines from input | `sort file.txt \| uniq` |
| 18 | `cut` | `cut -d <delim> -f <field> <file>` | Extract specific columns or characters from each line | `cut -c 1-3 sample1.txt` |
| 19 | `grep` | `grep [options] <pattern> <file>` | Search for lines matching a word or pattern | `grep -in "apple" sample1.txt` |
| 20 | `sed` | `sed '<command>' <file>` | Replace, print, or delete text in a stream/file | `sed 's/Apple/Pear/' sample1.txt` |
| 21 | `find` | `find <path> [options]` | Locate files and folders by name, type, or size | `find . -name "*.txt"` |
| 22 | `diff` | `diff [options] <file1> <file2>` | Compare two files line by line | `diff -u sample1.txt sample2.txt` |
| 23 | `cmp` | `cmp <file1> <file2>` | Compare two files byte by byte | `cmp sample1.txt sample2.txt` |
| 24 | `test` | `test <condition>` (or `[ <condition> ]`) | Check file, string, or numeric conditions | `test -f sample1.txt` |
| 25 | `read` | `read [-p "prompt"] <var>` | Take input from the user into a variable | `read -p "Name: " name` |
| 26 | `chmod` | `chmod <mode> <file_name>` | Change file or script permissions | `chmod +x basic_commands.sh` |
| 27 | `whoami` | `whoami` | Show the current logged-in username | `whoami` |
| 28 | `uname` | `uname [options]` | Display OS and kernel details | `uname -a` |
| 29 | `date` | `date` | Display the current system date and time | `date` |
| 30 | `df` | `df [options]` | Show available and used disk space | `df -h` |
| 31 | `du` | `du [options] [path]` | Show disk space used by files or folders | `du -sh .` |
| 32 | `free` | `free [options]` | Show total, used, and free RAM | `free -h` |
| 33 | `ps` | `ps [options]` | List currently running processes | `ps aux` |
| 34 | `which` | `which <command>` | Show the full path of a command | `which grep` |
| 35 | `man` | `man <command>` | Open the manual (help) page of a command | `man ls` |
| 36 | `clear` | `clear` | Clear the terminal screen | `clear` |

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
