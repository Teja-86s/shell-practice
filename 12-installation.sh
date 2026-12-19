#!/bin/bash

USERID=$(id -u)

if [ $USERID -ne 0 ]; then
    echo "ERROR:: Please run this script with root privelege"
    exit 1 # FAILURE is other than 0
fi

dnf install mysql -y

if [ $? -ne 0 ]; then
    echo "ERROR:: Installing MYSQL is FAILURE"
    exit 1
else
    echo "Installing MYSQL is SUCCESS" #here in next we will give exit 0 otherwise it will take 0 defaultly because it is success
fi