#!/bin/bash

NUMBER=$1 #HERE PASSING argument as 1

if [ $NUMBER -lt 10 ]; then
    echo "Given number $NUMBER is less than 10"
elif
    echo "Given number $NUMBER is equal to 10"
else
    echo "Given number $NUMBER is greater than to 10"
fi

# -lt = less than
# -gt = greater than
# -eq = equal to
# -ne = not equal to

# number<10
# given number is less than 10
# else
# given number is greater than or equal to 10