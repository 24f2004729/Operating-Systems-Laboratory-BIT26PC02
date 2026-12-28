#!/bin/bash
# Assignment 1 - read, Arithmetic Comparisons, Conditionals and Loops

# 1. read and arithmetic operations
echo "=== 1. read & Arithmetic ==="
read -p "Enter your name: " name
read -p "Enter first number (a): " a
read -p "Enter second number (b): " b

echo "Hello, $name!"
echo "Sum: $((a + b))"
echo "Difference: $((a - b))"
echo "Product: $((a * b))"
if [ "$b" -ne 0 ]; then
    echo "Quotient: $((a / b))"
fi

# 2. Arithmetic comparison
echo ""
echo "=== 2. Arithmetic Comparison ==="
if [ "$a" -eq "$b" ]; then
    echo "$a is equal to $b"
elif [ "$a" -gt "$b" ]; then
    echo "$a is greater than $b"
else
    echo "$a is less than $b"
fi

if [ "$a" -ge 10 ] && [ "$b" -le 50 ]; then
    echo "a >= 10 and b <= 50"
fi

# 3. for loop (even/odd)
echo ""
echo "=== 3. for Loop (Even / Odd) ==="
for i in 1 2 3 4 5; do
    if [ $((i % 2)) -eq 0 ]; then
        echo "$i is even"
    else
        echo "$i is odd"
    fi
done

# 4. while loop (sum of 1 to n)
echo ""
echo "=== 4. while Loop (Sum 1 to 5) ==="
i=1
sum=0
while [ "$i" -le 5 ]; do
    sum=$((sum + i))
    i=$((i + 1))
done
echo "Sum of 1 to 5 = $sum"

# 5. until loop (countdown)
echo ""
echo "=== 5. until Loop (Countdown) ==="
count=5
until [ "$count" -eq 0 ]; do
    echo -n "$count "
    count=$((count - 1))
done
echo "Done!"

# 6. Conditional loop (continue and break)
echo ""
echo "=== 6. Conditional Loop (continue & break) ==="
for ((n=1; n<=10; n++)); do
    if [ "$n" -eq 3 ]; then
        continue
    fi
    if [ "$n" -eq 7 ]; then
        break
    fi
    echo "Number: $n"
done
