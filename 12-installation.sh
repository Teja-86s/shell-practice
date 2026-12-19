#!/bin/bash

USERID=$(id -u)

#here user id having the sudo access or not
if [ $USERID -ne 0 ]; then
    echo "ERROR:: Please run this script with root privelege"
    exit 1 # FAILURE is other than 0
fi

dnf install mysql -y

#here checking previous command exit status (sudo acces) , if it is ne to 0 (no sudo access) then installing mysql is failure and through error after mentioning exit status 1

if [ $? -ne 0 ]; then
    echo "ERROR:: Installing MYSQL is FAILURE"
    exit 1
else
    echo "Installing MYSQL is SUCCESS" #here in next we will give exit 0 otherwise it will take 0 defaultly because it is success
fi

# exit codes
# echo $? -> checks previous command exit status 
# 0-> SUCCESS
# 1-127 -> other than 0 is FAILURE