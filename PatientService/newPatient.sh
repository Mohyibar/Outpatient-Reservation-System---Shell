#!/bin/bash
[ -e ./UsersInfo/patients.txt ] || exit 3
[ -f ./UsersInfo/patients.txt ] || exit 4
id=$((`wc -l ./UsersInfo/patients.txt | cut -d' ' -f1` + 1))
name=
number=
x=0
echo -n "Enter patient name: "
read name
echo -n "Enter patient phone number: "
read number
while [ $x -eq 0 ]
do
if ! echo "$number" | grep '^[0-9][0-9]*$' > /dev/null
then 
	echo "not a positive number..."
	echo -n "Enter patient phone number: "
	read number
else 
	x=1
break
fi
done
echo "P${id}|${name}|${number}" >> ./UsersInfo/patients.txt

