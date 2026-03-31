#! /bin/bash

print_menu() {
    clear;
    echo "SELECT AN OPTION";
    echo "1. List Users"
    echo "2. Add User to Web Group"
    echo "3. Backup Intranet Directory"
    echo "4. Backup Live Directory"
    echo "5. Transfer Updates to Website"
    echo "6. Audit Reports"
    echo "7. System Health Reports"
    echo -n "Enter your menu choice [1-7]: "
}

while :
do

print_menu

read choice

case $choice in

    1) echo "*** Option 1"
       echo "Backup - Create a zip"
       zip -r backups/backup.zip website;;
    
    2) echo "*** Option 2"
       echo "Transfer files - one dir to another"
       cp -r website/* Live;;

    3) echo "*** Option 3"
       echo "View Auditd logs";;

    4) echo "Quitting ..."
       exit;;
    
    *) echo "invalid option";;

esac

echo "Any key to continue...."
read temp

done