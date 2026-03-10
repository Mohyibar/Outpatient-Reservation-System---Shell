#!/bin/bash
[ -e ./UsersInfo/doctors.txt ] || exit 1
[ -f ./UsersInfo/doctors.txt ] || exit 2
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
specialty=
echo "Write the specialty of the doctor you want:"
read specialty

grep "$specialty" ./UsersInfo/doctors.txt > /tmp/d.txt
if [ $? -ne 0 ] ; then
	echo "There is no doctor has the specialty $specialty."
	exit 7
fi
cat /tmp/d.txt
doctor_id=
 day=
 hour=
 
echo -n "choose a doctor ID (e.g. 2): "
while true
do
 read doctor_id
 chosen_doctor=$(grep "^D$doctor_id|" /tmp/d.txt)
 if [ -z "$chosen_doctor" ]
 then
    echo -n "Doctor ID not found. Please enter the information again: "
    continue  
 fi
 break
done
daysOfDoctor=$(echo "$chosen_doctor" | cut -d'|' -f4)   
start_time=$(echo "$chosen_doctor" | cut -d'|' -f5)    
end_time=$(echo "$chosen_doctor" | cut -d'|' -f6)

echo -n "choose a day (e.g. Mon): "
while true
do
 read day 
 if ! echo "$daysOfDoctor" | grep -q "$day"; then
    echo "Doctor does not work on $day. Available days: $daysOfDoctor"
    echo -n "Enter days again: "
    continue
 fi
 break
done
 
 #day (e.g. Mon) and an hour (e.g. 01:00) for the appointment , please
 echo -n "choose an hour (e.g. 01:00): "
while true
do
 read hour
     if [[ "$hour" < "$start_time" || "$hour" > "$end_time" ]]
     then
        echo "Doctor does not work at $hour. Available time: $start_time to $end_time"
        echo -n "Enter the hour again: "
        continue
    fi
    break
done
 
      

date=
case "$day" in
    "Sat") date="2025-09-14" ;;
    "Sun") date="2025-09-15" ;;
    "Mon") date="2025-09-16" ;;
    "Tue") date="2025-09-17" ;;
    "Wed") date="2025-09-18" ;;
    "Thu") date="2025-09-19" ;;
    "Fri") date="2025-09-20" ;;
esac
app_id=$((`wc -l ./UsersInfo/appointments.txt | cut -d' ' -f1` + 1))
echo "A${app_id}|P${p_id}|D${doctor_id}|${date}|${hour}|Confirmed" >> ./UsersInfo/appointments.txt
  
