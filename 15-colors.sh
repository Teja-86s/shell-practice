#!/bin/bash

USERID=$(id -u)

R="\e[31m"
G="\e[32m"
Y="\e[33m"
N="\e[0m"

if [ $USERID -ne 0 ]; then
    echo "ERROR:: Please run this script with root privelege"
    exit 1 # FAILURE is other than 0
fi

VALIDATE () {  # functions receive inputs through args just like shell script args and we need to call the functions individually then only it will execute
    if [ $1 -ne 0 ]; then
        echo -e "Installing $2 ... $R FAILURE $N"
        exit 1
    else
        echo -e "Installing $2 ...$G SUCCESS $N"
    fi
}

dnf list installed mysql
# install MYSQL if it not found (error present)
if [ $? -ne 0 ]; then
    dnf install mysql -y
    VALIDATE $? "MYSQL"
else #Already installed then skip
    echo -e "MYSQL already exist ... $Y SKIPPING $N"
fi


dnf list installed nginx

if [ $? -ne 0 ]; then
    dnf install nginx -y
    VALIDATE $? "NGINX"
else
    echo -e "nginx already exist ... $Y SKIPPING $N"
fi


dnf list installed python3

if [ $? -ne 0 ]; then
    dnf install python3 -y
    VALIDATE $? "python3"
else
    echo -e "python3 already exist ... $Y SKIPPING $N"
fi