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
if [ -z "$appointments" ]
then
    echo "You don't have any appointments."
    exit 0
fi
echo -e "Your Appointments:"
grep "|P${p_id}|" ./UsersInfo/appointments.txt
cancel_id=

while true
do
   echo "Enter the Appointment ID you want to cancel (e.g. 3):"
   read cancel_id
    if grep -q "^A$cancel_id|P$p_id|" ./UsersInfo/appointments.txt
    then
        break 
    else
        echo "This appointment is not yours or does not exist. Please try again."
    fi
done
sed -i "s/^A$cancel_id|P$p_id|.*|Confirmed\$/A$cancel_id|P$p_id|$(grep "^A$cancel_id|P$p_id|" ./UsersInfo/appointments.txt | cut -d'|' -f3-5)|Cancelled/" ./UsersInfo/appointments.txt
echo "Appointment $cancel_id has been cancelled."

