#!/bin/bash
# Author: Aashi Jain (Roll No: 2601420011)
# Description: Simple calculator demonstrating arithmetic and case statements.

a=20
b=10
choice=1

echo "================================"
echo "        SIMPLE CALCULATOR"
echo "================================"
echo "First number: $a"
echo "Second number: $b"
echo "Selected operation: Addition"

case $choice in
    1) echo "Result: $((a + b))" ;;
    2) echo "Result: $((a - b))" ;;
    3) echo "Result: $((a * b))" ;;
    4) if [ "$b" -ne 0 ]; then
           echo "Result: $((a / b))"
       else
           echo "Division by zero is not allowed."
       fi ;;
    *) echo "Invalid choice." ;;
esac

echo "Calculator Completed!"
