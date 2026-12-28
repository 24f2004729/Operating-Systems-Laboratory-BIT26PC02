#!/bin/bash
# Assignment 1 - Basic Linux Commands

# Create a temporary folder for practice
mkdir -p demo

# 1. echo
echo "=== 1. echo ==="
echo "Hello, Operating Systems Lab!"
name="Linux"
echo "Learning $name commands."

# 2. touch
echo ""
echo "=== 2. touch ==="
touch demo/file1.txt demo/file2.txt demo/empty.txt
echo "Created file1.txt, file2.txt, and empty.txt"

# 3. cat
echo ""
echo "=== 3. cat ==="
cat << EOF > demo/file1.txt
Process Management
CPU Scheduling
Memory Management
Deadlock Handling
EOF
echo "Contents of file1.txt:"
cat demo/file1.txt
echo "With line numbers (cat -n):"
cat -n demo/file1.txt

# 4. tac (reverse lines)
echo ""
echo "=== 4. tac ==="
tac demo/file1.txt

# 5. ls
echo ""
echo "=== 5. ls ==="
ls -l demo

# 6. test
echo ""
echo "=== 6. test ==="
if test -d demo; then
    echo "demo directory exists"
fi
if test -f demo/file1.txt; then
    echo "demo/file1.txt is a file"
fi
if test ! -s demo/empty.txt; then
    echo "demo/empty.txt is empty"
fi

# 7. grep
echo ""
echo "=== 7. grep ==="
echo "Lines containing 'Management':"
grep -in "Management" demo/file1.txt
echo "Count of lines with 'Management':"
grep -c "Management" demo/file1.txt
echo "Lines NOT containing 'Management':"
grep -v "Management" demo/file1.txt

# 8. sed
echo ""
echo "=== 8. sed ==="
echo "Replace 'Management' with 'Control':"
sed 's/Management/Control/g' demo/file1.txt
echo "Print lines 2 to 3:"
sed -n '2,3p' demo/file1.txt
echo "Delete line containing 'Deadlock':"
sed '/Deadlock/d' demo/file1.txt

# 9. find
echo ""
echo "=== 9. find ==="
echo "All .txt files inside demo:"
find demo -name "*.txt" | sort
echo "Empty files inside demo:"
find demo -type f -empty | sort

# 10. diff
echo ""
echo "=== 10. diff ==="
echo "Comparing sample1.txt and sample2.txt:"
diff -u sample1.txt sample2.txt

# Clean up temporary folder
rm -rf demo
