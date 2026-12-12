#!/bin/bash

#everthing in the shell is considered as string, here taking 0 for name (string) and adding both numbers

NUMBER1=100
NUMBER2=200
NAME=Teja

SUM=$(($NUMBER1+$NUMBER2+$NAME))

echo "SUM is: ${SUM}"

LEADERS=("Modi","Rahul""."Trump","Putin")

echo "All LEADERS is: ${LEADERS[@]}"