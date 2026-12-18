#!/bin/bash

# number<10
# given number is less than 10
# else
# given number is greater than or equal to 10

NUMBER=$1 #HERE PASSING argument as 1
if [ $NUMBER -lt 10 ]; then
    echo "Given Number $NUMBER is less than 10"
elif
    echo "Given Number $NUMBER is equal to 10"
else
    echo "Given Number $NUMBER is greater than to 10"