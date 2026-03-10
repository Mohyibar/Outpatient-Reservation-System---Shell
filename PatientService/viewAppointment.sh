#!/bin/bash
[ -e ./UsersInfo/patients.txt ] || exit 3
[ -f ./UsersInfo/patients.txt ] || exit 4
[ -e ./UsersInfo/appointments.txt ] || exit 5
[ -f ./UsersInfo/appointments.txt ] || exit 6
p_id=
echo "pleas Enter your Id:"
read p_id
while ! grep "^P${p_id}|.*" ./UsersInfo/patients.txt > /dev/null
do
echo "The patient id not exist, please enter it again:"
read p_id
done 
appointments=$(grep "|P$p_id|" ./UsersInfo/appointments.txt)
if [ -z "$appointments" ]; then
    echo "You don't have any appointments."
    exit 0
fi
echo -e "Your Appointments:"
echo "$appointments"
