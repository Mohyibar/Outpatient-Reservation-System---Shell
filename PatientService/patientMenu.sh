#!/bin/bash
choice=

echo "....Welcome to Patients Service...."
while true ; do
	echo "1) Add a new Patient."
	echo "2) Book Appointment."
	echo "3) View My Appointments."
	echo "4) Cancel Appointment."
	echo "5) Exit."
	echo -n "select your choice: "
	read choice
	echo
	echo
	case $choice in
		1) 
			if ! [ -e ./PatientService/newPatient.sh ] ; then
				echo "Files err: newPatient.sh doesn't exist."
				echo
				echo
				continue
			elif ! [ -f ./PatientService/newPatient.sh ] ; then
				echo "Files err: newPatient.sh is not an ordinary file."
				echo
				echo
				continue
			fi
			./PatientService/newPatient.sh;;
		2)
			if ! [ -e ./PatientService/bookAppointment.sh ] ; then
				echo "Files err: bookAppointment.sh doesn't exist."
				echo
				echo
				continue
			elif ! [ -f ./PatientService/bookAppointment.sh ] ; then
				echo "Files err: bookAppointment.sh is not an ordinary file."
				echo
				echo
				continue
			fi
			./PatientService/bookAppointment.sh;;
		3)
			if ! [ -e ./PatientService/viewAppointment.sh ] ; then
				echo "Files err: viewAppointment.sh doesn't exist."
				echo
				echo
				continue
			elif ! [ -f ./PatientService/viewAppointment.sh ] ; then
				echo "Files err: viewAppointment.sh is not an ordinary file."
				echo
				echo
				continue
			fi
			./PatientService/viewAppointment.sh;;
		4)
			if ! [ -e ./PatientService/cancelAppointment.sh ] ; then
				echo "Files err: cancelAppointment.sh doesn't exist."
				echo
				echo
				continue
			elif ! [ -f ./PatientService/cancelAppointment.sh ] ; then
				echo "Files err: cancelAppointment.sh is not an ordinary file."
				echo
				echo
				continue
			fi
			./PatientService/cancelAppointment.sh;;
		5) exit 0;;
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
