#!/bin/bash



DATE=$(date +F-%H-%M-%S)
SCRIPT_NAME=$0
LOGFILE=/tmp/$SCRIPT_NAME_$DATE.log 



#This function is for validating the installation status...

VALIDATE(){
	if [ $1 -ne 0 ]
	then
		echo "$2 ... Failure"
		exit 1
	else
		echo "$2 ... Success"
	fi
}

USERID=$(id -u)

if [ $USERID -ne 0 ]
then
	echo "Please run the script with root user access or sudo.."
	exit 1
fi

dnf install mysql -y &>>$LOGFILE

VALIDATE $? "Installing MySQL"

dnf install postfix -y &>>$LOGFILE

VALIDATE $? "Installing PostFIX"

