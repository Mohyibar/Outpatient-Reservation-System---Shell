#!/bin/bash
[ -e  ./UsersInfo/doctors.txt ] || exit 1
[ -f ./UsersInfo/doctors.txt ] || exit 2

echo "Doctors: "
i=1
ID=
until [ $i -gt `wc -l ./UsersInfo/doctors.txt | cut -d' ' -f1` ] ; do
	echo -n "$i: " 
	echo `cut -d'|' -f2- ./UsersInfo/doctors.txt | sed -n "${i}p"`
	i=$((i+1))
done
echo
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

[ -e  ./UsersInfo/doctors.txt ] || exit 1
[ -f ./UsersInfo/doctors.txt ] || exit 2

modSpec=`cut -d'|' -f3 ./UsersInfo/doctors.txt | sed -n "${ID}p"`
modDays=`cut -d'|' -f4 ./UsersInfo/doctors.txt | sed -n "${ID}p"`
modStart=`cut -d'|' -f5 ./UsersInfo/doctors.txt | sed -n "${ID}p"`
modEnd=`cut -d'|' -f6 ./UsersInfo/doctors.txt | sed -n "${ID}p"`
op=
flag1=0
flag2=0
flag3=0

echo "What do you want to modify, working days: 1, working hours: 2, or specialties: 3"
echo -n "(you can enter multiple options, e.g. 1 3 2): "
read op
	
for i in $op ; do
	case $i in
	1)
	if [ $flag1 -eq 0 ] ; then
		echo -n "Enter the new Working days (e.g. Sun,Mon,Wen): "
		read modDays
		flag1=1
	fi;;
	2)
	if [ $flag2 -eq 0 ] ; then
		echo -n "Enter the new Start Time (07:10): "
		read modStart	
		echo -n "Enter the new End Time (19:45): "
		read modEnd
		flag2=1
	fi;;
	3)
	if [ $flag3 -eq 0 ] ; then
		echo -n "Enter the new Specialty: "
		read modSpec
		flag3=1;
	fi;;
	esac	
done
[ -e  ./UsersInfo/doctors.txt ] || exit 1
[ -f ./UsersInfo/doctors.txt ] || exit 2
sed "${ID}s/^\(.*\)|\(.*\)|.*|.*|.*|.*$/\1|\2|$modSpec|$modDays|$modStart|$modEnd/g" ./UsersInfo/doctors.txt > /tmp/modifiedDoc.txt
cat /tmp/modifiedDoc.txt > ./UsersInfo/doctors.txt
echo
echo "Updating doctors is done"
