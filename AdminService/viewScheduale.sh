#!/bin/bash
[ -e  ./UsersInfo/doctors.txt ] || exit 1
[ -f ./UsersInfo/doctors.txt ] || exit 2
[ -e  ./UsersInfo/patients.txt ] || exit 3
[ -f ./UsersInfo/patients.txt ] || exit 4
[ -e  ./UsersInfo/appointments.txt ] || exit 5
[ -f ./UsersInfo/appointments.txt ] || exit 6

# Printing Doctors info...
echo "Doctors: "
i=1
ID=
until [ $i -gt `wc -l ./UsersInfo/doctors.txt | cut -d' ' -f1` ] ; do
	echo -n "$i: " 
	echo `cut -d'|' -f2- ./UsersInfo/doctors.txt | sed -n "${i}p"`
	i=$((i+1))
done
echo
# Reading the ID from the user and checking for its validity...
while true ; do
	echo -n "Enter the doctor ID: "
	read ID
	if ! echo "$ID" | grep '^[0-9][0-9]*$' > /dev/null ; then
		echo "not a valid ID..."
		continue
	fi
	if [ $ID -lt $i -a $ID -gt 0 ] ; then
		break
	else
		echo "There's no such ID..."
	fi
done

[ -e  ./UsersInfo/patients.txt ] || exit 3
[ -f ./UsersInfo/patients.txt ] || exit 4
[ -e  ./UsersInfo/appointments.txt ] || exit 5
[ -f ./UsersInfo/appointments.txt ] || exit 6

# taking the appointments for that doctors into a temporarily text file... 
grep "|D$ID|" ./UsersInfo/appointments.txt > /tmp/doctorscheduale.txt
echo "" > /tmp/appointmentsSorted.txt
j=1
# formatting the file... 
until [ $j -gt `wc -l /tmp/doctorscheduale.txt | cut -d' ' -f1` ] ; do
	# taking the jth patient id...
	p_id=`cut -d'|' -f2 /tmp/doctorscheduale.txt | sed -n "${j}p"`
	# taking the jth name...
	p_name=`grep "^$p_id" ./UsersInfo/patients.txt | cut -d'|' -f2`
	# putting the date at first, removing the doctor ID (useless), adding the jth patient name, append it to the "file to be sorted"...
	sed -n "${j}p" /tmp/doctorscheduale.txt | sed "s/^\(.*|.*|\)D.*|\([0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]|\)/\2\1${p_name}|/g" >> /tmp/appointmentsSorted.txt
	j=$((j+1))
done
echo
echo "Doctor's schedule:"
# checking if the file isn't empty (if it contains a | then it's not empty), and sort it...
grep '|' /tmp/appointmentsSorted.txt || echo "There is no booked appointments." | sort
