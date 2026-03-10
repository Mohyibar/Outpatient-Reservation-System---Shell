#!/bin/bash
choice=

echo "....Welcome to Admins Service...."
while true ; do
	echo "1) Add a new Doctor."
	echo "2) Update Doctor Schedule."
	echo "3) View Doctor's Schedule."
	echo "4) Exit."
	echo -n "select your choice: "
	read choice
	echo
	echo
	case $choice in
		1) 
			if ! [ -e ./AdminService/newDoctor.sh ] ; then
				echo "Files err: newDoctor.sh doesn't exist."
				echo
				echo
				continue
			elif ! [ -f ./AdminService/newDoctor.sh ] ; then
				echo "Files err: newDoctor.sh is not an ordinary file."
				echo
				echo
				continue
			fi
			
			./AdminService/newDoctor.sh;;
		2)
			if ! [ -e ./AdminService/updateDoctor.sh ] ; then
				echo "Files err: updateDoctor.sh doesn't exist."
				echo
				echo
				continue
			elif ! [ -f ./AdminService/updateDoctor.sh ] ; then
				echo "Files err: updateDoctor.sh is not an ordinary file."
				echo
				echo
				continue
			fi
			./AdminService/updateDoctor.sh;;
		3)
			if ! [ -e ./AdminService/viewScheduale.sh ] ; then
				echo "Files err: viewScheduale.sh doesn't exist."
				echo
				echo
				continue
			elif ! [ -f ./AdminService/viewScheduale.sh ] ; then
				echo "Files err: viewScheduale.sh is not an ordinary file."
				echo
				echo
				continue
			fi
			./AdminService/viewScheduale.sh;;
		4) exit 0;;
	esac
	case $? in
		1) echo "Files err: doctors.txt doesn't exist.";;
		2) echo "Files err: doctors.txt is not an ordinary file.";;
		3) echo "Files err: patients.txt doesn't exist.";;
		4) echo "Files err: patients.txt is not an ordinary file.";;
		5) echo "Files err: appointments.txt doesn't exist.";;
		6) echo "Files err: appointments.txt is not an ordinary file.";;
	esac
	echo
	echo
done
