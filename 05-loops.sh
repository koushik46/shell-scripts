#!/bin/bash


#Assigned variables
SCRIPT_NAME=$0
DATE=$(date +"%d-%m-%Y_%H:%M:%S")
LOGS_DIR=/home/kou/scripts/logs
LOGFILE=$LOGS_DIR/${SCRIPT_NAME}_${DATE}.log


#Colors implementation to highlight failure and success
R="\e[31m"
G="\e[32m"
N="\e[0m"
Y="\e[33m"


#Function for validation of package installation
VALIDATE(){
	if [ $1 -ne 0 ]
	then
		echo -e "Installation of $2 is $R Failed...$N"
		exit 1
	else
		echo -e "Installation of $2 is $G Success...$N"
	fi
}


#check whether the script is being run by the super user or SUDO acceess..

USERID=$(id -u)

if [ $USERID -ne 0 ]
then
	echo "Script should be run with SUDO access or super user.."
	exit 1
fi


#for loop to install the packages that are provided by the user from the command line
for i in $@
do
	dnf list --installed $i
	if [ $? -ne 0 ]
	then
		echo "The package is not installed let's install it..."
		dnf install $i -y &>>$LOGFILE
		VALIDATE $? "$i"
	else
		echo -e "$Y $i is already installed $N"
	fi
			
done
