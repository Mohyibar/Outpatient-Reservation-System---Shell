#!/bin/bash
choice=

echo "......Welcome to our Outpatient Reservation System......"
while true ; do
	echo "1) Patients Service."
	echo "2) Admins Service."
	echo "3) Exit."
	echo -n "select your choice: "
	read choice
	echo
	echo
	case $choice in
		1) 
			if ! [ -e ./PatientService/patientMenu.sh ] ; then
				echo "Files err: patientMenu.sh doesn't exist."
				echo
				echo
				continue
			elif ! [ -f ./PatientService/patientMenu.sh ] ; then
				echo "Files err: patientMenu.sh is not an ordinary file."
				echo
				echo
				continue
			fi
			./PatientService/patientMenu.sh;;
		2)
			if ! [ -e ./AdminService/adminMenu.sh ] ; then
				echo "Files err: adminMenu.sh doesn't exist."
				echo
				echo
				continue
			elif ! [ -f ./AdminService/adminMenu.sh ] ; then
				echo "Files err: adminMenu.sh is not an ordinary file."
				echo
				echo
				continue
			fi
			./AdminService/adminMenu.sh;;
		3) exit 0;;
	esac
	echo
	echo
done
