#!/bin/bash
[ -e  ./UsersInfo/doctors.txt ] || exit 1
[ -f ./UsersInfo/doctors.txt ] || exit 2

newID=$((`wc -l ./UsersInfo/doctors.txt | cut -d' ' -f1` + 1))
#echo $newID
newName=
specialty=
workingDays=
startTime=
endTime=

echo "Enter the doctor Information: "
echo -n "- Name: "
read newName
echo -n "- Specialty: "
read specialty
echo -n "- Working Days (e.g. Sun,Mon,Wed): "
read workingDays
echo -n "- Start Time (07:10): "
read startTime
echo -n "- End Time (19:45): "
read endTime

[ -e  ./UsersInfo/doctors.txt ] || exit 1
[ -f ./UsersInfo/doctors.txt ] || exit 2
printf "D%d|%s|%s|%s|%s|%s\n" $newID "$newName" "$specialty" "$workingDays" "$startTime" "$endTime" >> ./UsersInfo/doctors.txt
echo
echo "The doctor added successfully..."
