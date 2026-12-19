#!/bin/bash

NUMBER=$1 #HERE PASSING argument as 1

if [ $NUMBER -lt 20 ]; then
    echo "Given number $NUMBER is less than 20"
elif [ $NUMBER -eq 20 ]; then
    echo " Given number $NUMBER is equal to 20"
else
    echo "Given number $NUMBER is greater than 20"
fi

# -lt = less than
# -gt = greater than
# -eq = equal to
# -ne = not equal to

# number<10
# given number is less than 10
# else
# given number is greater than or equal to 10