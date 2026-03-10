### Outpatient Reservation System
this project is a lightweight **terminal-based** application developed using shell
scripting. This system allows patients to _book_, _view_, and _cancel_ their appointments. Moreover, it has an **Admins service**, it allows the admin to add a new doctor, to update doctor's info., and to see doctor's schedule.  

### System Features:
When executing the system, you have to choose your role:  
- **Patient**, that can
  - add new Patients.
  - book an appointment.
  - view his schedule.
  - cancel his appointment.
- **Admin**, that can
  - Add New Doctor
  - Update Doctor Schedule 
  - View Doctor's Schedule  
### File structure:   
  - **Format:**  
    - doctors.txt:  
      DoctorID|Name|Specialty|AvailableDates|StartTime|EndTime  
    - patients.txt:  
      PatientID|Name|Phone  
    - appointments.txt:  
      AppointmentID|PatientID|DoctorID|Date|Time|Status  
  - **Structure:**  
    System/  
    │  
    ├── AdminService/      
    │   ├── newDoctor.sh  
    │   ├── updateDoctor.sh  
    │   ├── viewScheduale.sh  
    │   └── adminMenu.sh       
    ├── PatientService/       
    │   ├── newPatient.sh  
    │   ├── bookAppointment.sh  
    │   ├── cancelAppointment.sh  
    │   ├── viewAppointment.sh  
    │   └── patientMenu.sh  
    ├── UsersInfo/  
    │   ├── doctors.txt           
    │   ├── patients.txt      
    │   └── appointments.txt              
    ├── mainSystem.sh  
    └── README.md      
 - **Exit status:**  
0: no error.  
1: doctors.txt doesn't exist.  
2: doctors.txt isn't an ordinary file.  
3: patients.txt doesn't exist.  
4: patients.txt isn't an ordinary file.  
5: appointments.txt doesn't exist.  
6: appointments.txt isn't an ordinary file.  

**Execution:**  
to execute the program, you have to run this command, `./mainSystem.sh` inside the `System/` directory, make sure that this file is in your current directory, and its executable.  

**Notes:**  
- Date is in the form YYYY-MM-DD, e.g. 2024-09-15.  
- Time is in the form HH:MM, e.g. 06:05.  
- The ID is entered as a number, without D, P, or A.  
- Day is in the form of 3 letters, e.g. Mon, Thu, Wen.  
- When entering multiple days, **don't** make spaces.   

**Warning:** make sure that the files are the same in the file structure section. Also, make sure that the files are executable.  
**Authers:** Mohyeddin Eis - 1230256, Samar Hmedan - 1230925  
