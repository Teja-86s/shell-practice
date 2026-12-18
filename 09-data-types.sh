#!/bin/bash

#everything in the shell is considered as string, here taking 0 for name (string) and adding both numbers

NUMBER1=100
NUMBER2=200
NAME=Teja

SUM=$(($NUMBER1+$NUMBER2+$NAME))

echo "SUM is: ${SUM}"

# Size = 4(total string size), Max index = 3 (starts from 0,1,2,3..)
LEADERS=("Modi" "Rahul" "Trump" "Putin")

echo "All LEADERS: ${LEADERS[@]}"