#!/bin/bash

#everthing in the shell is considered as string, here taking 0 for name (string) and adding both numbers

NUMBER1=100
NUMBER2=200

SUM=$(($NUMBER1+$NUMBER2))

echo "SUM is: ${SUM}"