#!/bin/bash

USERID=$(id -u)

if [ $USERID -ne 0 ]; then
    echo "ERROR:: Please run this script with root privelege"
    exit 1 # FAILURE is other than 0
fi

VALIDATE () {  # functions receive inputs through args just like shell script args and we need to call the functions individually then only it will execute
    if [ $1 -ne 0 ]; then
        echo "ERROR:: Installing $2 is FAILURE"
        exit 1
    else
        echo "Installing $2 is SUCCESS"
    fi
}

dnf install mysql -y
VALIDATE $? "MYSQL"

# if [ $? -ne 0 ]; then
#     echo "ERROR:: Installing MYSQL is FAILURE"
#     exit 1
# else
#     echo "Installing MYSQL is SUCCESS"
# fi

dnf install nginx -y
VALIDATE $? "NGINX"

# if [ $? -ne 0 ]; then
#     echo "ERROR:: Installing NGINX is FAILURE"
#     exit 1
# else
#     echo "Installing NGINX is SUCCESS"
# fi

dnf install python3 -y
VALIDATE $? "python3"
# if [ $? -ne 0 ]; then
#     echo "ERROR:: Installing MYSQL is FAILURE"
#     exit 1
# else
#     echo "Installing MYSQL is SUCCESS"
# fi


# functions
# ====================
# takes some inputs and gives some output

# 1. call it
# 2. provide inputs if required as arguments
#syntax is below
# func_name(){

# }

# func_name