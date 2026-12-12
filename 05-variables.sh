#!/bin/bash

# setting pin number to the variable, which is visible and not visible by using READ command
# -s useful to hide the entered PIN number

echo "Please enter your PIN number"
read -s PIN_NUMBER # here PIN_NUMBER is a variable

echo "PIN entered is: $PIN_NUMBER"

