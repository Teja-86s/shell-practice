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

#$@-All variables passed to the script

for package in $@
do 
    #check package is already installed or not # if exit status is 0, already installed. -ne 0 need to install it 
    dnf list install $package &>>$LOG_FILE
 
    # if exit status is 0, already installed. -ne 0 need to install it
    if [ $? -ne 0 ]; then
        dnf install $package -y &>>$LOG_FILE
        VALIDATE $? "$package"
    else # already installed then skip
        echo -e "$package already installed ... $Y SKIPPING $N" | tee -a $LOG_FILE
    fi
done   

# check below syntax to get to know the package came to loop or not
# for package in $@
# do
# echopackage is: $package
#done