#!/bin/bash

USERID=$(id -u)
R="\e[31m"
G="\e[32m"
Y="\e[33m"
N="\e[0m"

LOGS_FOLDER="/var/log/shell-script"
SCRIPT_NAME=$( echo $0 | cut -d "." -f1 )
LOG_FILE="$LOGS_FOLDER/$SCRIPT_NAME.log" # /var/log/shell-script/16-logs.log

mkdir -p $LOGS_FOLDER
echo "Script started executed at: $(date)" | tee -a $LOG_FILE

if [ $USERID -ne 0 ]; then
    echo "ERROR:: Please run this script with root privelege"
    exit 1 # FAILURE is other than 0
fi

VALIDATE () {  # functions receive inputs through args just like shell script args and we need to call the functions individually then only it will execute
    if [ $1 -ne 0 ]; then
        echo -e "Installing $2 ... $R FAILURE $N" | tee -a $LOG_FILE
        exit 1
    else
        echo -e "Installing $2 ...$G SUCCESS $N" | tee -a $LOG_FILE
    fi
}

dnf list installed mysql &>>$LOG_FILE
# install MYSQL if it not found (error present)
if [ $? -ne 0 ]; then
    dnf install mysql -y &>>$LOG_FILE
    VALIDATE $? "MYSQL"
else #Already installed then skip
    echo -e "MYSQL already exist ... $Y SKIPPING $N" | tee -a $LOG_FILE
fi


dnf list installed nginx &>>$LOG_FILE

if [ $? -ne 0 ]; then
    dnf install nginx -y &>>$LOG_FILE
    VALIDATE $? "NGINX"
else
    echo -e "nginx already exist ... $Y SKIPPING $N" | tee -a $LOG_FILE
fi


dnf list installed python3 &>>$LOG_FILE

if [ $? -ne 0 ]; then
    dnf install python3 -y &>>$LOG_FILE
    VALIDATE $? "python3"
else
    echo -e "python3 already exist ... $Y SKIPPING $N" | tee -a $LOG_FILE
fi


# less /var/log/shell-script/16-logs.log ->here we are able to see the entire logs data for the script and also logs couldn't consider the colors internally.