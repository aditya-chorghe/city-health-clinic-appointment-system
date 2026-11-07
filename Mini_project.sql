drop database if exists miniproject;
create database miniproject;
use miniproject;

/* City Health Clinic Appointment System */
/* PART A */

/* dep_id , dep_name , description , floor_no , extension */
create table department (
dep_id int  primary key auto_increment,
dep_name varchar(30) not null,
description varchar(40) not null,
floor_no int not null,
extension int not null
);

/* doc_id , doc_name , doc_number , yeo , dep_id foreign key */
create table doctor (
doc_id  int primary key auto_increment,
doc_name varchar(30) not null,
doc_number bigint not null unique, 
yoe int ,
dep_id int not null,
foreign key (dep_id) references department(dep_id)
);

/* patient_id , p_name , dob ,gender , phone , address */
create table patients(
patient_id int primary key auto_increment,
p_name varchar(30) not null,
dob date,
gender varchar(10) not null,
phone bigint,
address varchar(40)
);

/*ap_id,a ap_datetime , ap_status,patient_id  foreign key , doc_id foreign key */
create table appointment(
ap_id int primary key auto_increment,
ap_datetime datetime,
ap_status varchar(30) check(ap_status in('Scheduled', 'Completed', 'Cancelled')),
patient_id int not null,
doc_id int not null,
foreign key (patient_id) references patients (patient_id),
foreign key (doc_id) references  doctor(doc_id)
);

/* m_id , catalogue , medi_name , manufacture , unit_price */
create table medicine(
m_id int primary key auto_increment,
catalogue varchar(30) not null,
medi_name varchar(30) not null,
manufacture varchar(30) not null,
unit_price int not null
);

/* pre_id , dosage , quantity , app_id foreign key , medi _id foreign key  */
create table Prescriptions(
pre_id int primary key auto_increment,
dosage varchar(20) not null,
quantity int not null,
app_id int not null,
medi_id int not null,
foreign key (app_id) references  appointment(ap_id),
foreign key (medi_id) references medicine(m_id)
);

/* department data insertion */
insert into department(dep_id, dep_name, description, floor_no,extension)
values(1,'Cardiology','Heart and cardiovascular care',101,1010);
insert into department(dep_id, dep_name, description, floor_no,extension)
values(2,'Pediatrics','Child healthcare and treatment',102,2020);
insert into department(dep_id, dep_name, description, floor_no,extension)
values(3,'Orthopedics','Bone and joint care',103,3030);
insert into department(dep_id, dep_name, description, floor_no,extension)
values(4,'Dermatology','Skin and hair care',104,4040);
insert into department(dep_id, dep_name, description, floor_no,extension)
values(5,'Neurology','Brain and nervous system care',105,5050);
insert into department(dep_id, dep_name, description, floor_no,extension)
values(6,'Dentist','Dental and oral care',106,6060);
insert into department(dep_id, dep_name, description, floor_no, extension)
values(7,'ENT','Ear nose and throat care',107,7070);

select * from department;

/* doctor data insertion*/
insert into doctor(doc_id, doc_name ,doc_number , yoe, dep_id) 
values (001,'Aditya Nilesh Chorghe',1010101010,7,1);
insert into doctor(doc_id, doc_name ,doc_number , yoe, dep_id) 
values (002,'Aditi Nilesh Chorghe',2020202002,5,2);
insert into doctor(doc_id, doc_name ,doc_number , yoe, dep_id) 
values (003,'Smit Sachin Chorghe',3030303030,3,3);
insert into doctor(doc_id, doc_name ,doc_number , yoe, dep_id) 
values (004,'Kartik Jagdish Gharat',4040404040,8,4);
insert into doctor(doc_id, doc_name, doc_number, yoe, dep_id)
values (005,'Vikas Shantaram Bhosale',5050505050,6,5);
insert into doctor(doc_id, doc_name ,doc_number , yoe, dep_id) 
values (006,'Saurabh Pandurang Chavan',6060606060,6,6);
insert into doctor(doc_id, doc_name ,doc_number , yoe, dep_id) 
values (007,'Kalpit Amol Mhatre',7070707007,8,4);
insert into doctor(doc_id, doc_name ,doc_number , yoe, dep_id) 
values (008,'Nikhil Ashok Ghadge',8080808080,null,5);
insert into doctor(doc_id, doc_name ,doc_number , yoe, dep_id) 
values (009,'Rajesh Amit Pawar',9090909090,null,3);
insert into doctor(doc_id, doc_name ,doc_number , yoe, dep_id) 
values (010,'Rohan Vijay Deshmukh',1100110011,10,2);

select * from doctor;

/*  patient data insertion */
insert into patients( patient_id, p_name, dob,gender, phone, address)
values(1001,'Pratik Patil','2001-02-03','Male',1020304050,'Panvel');
insert into patients( patient_id, p_name, dob,gender, phone, address)
values(1002,'Sneha More','2002-02-11','Female',2050405060,'Taloja');
insert into patients( patient_id, p_name, dob,gender, phone, address)
values(1003,'Yash Pawar','2003-11-23','Male',Null,null);
insert into patients( patient_id, p_name, dob,gender, phone, address)
values(1004,'Bhavik Mhatre','2005-11-28','Male',9956324598,'Uran');
insert into patients( patient_id, p_name, dob,gender, phone, address)
values(1005,'Saurav patil','2006-06-01','Male',null,null);
insert into patients( patient_id, p_name, dob,gender, phone, address)
values(1006,'Shubham Gharat','2006-01-06','Male',null,'Pen');
insert into patients( patient_id, p_name, dob,gender, phone, address)
values(1007,'Neha Kulkarni','2007-11-08','Female',6050903070,null);
insert into patients( patient_id, p_name, dob,gender, phone, address)
values(1008,'Mihir Latke','2005-06-09','Male',null,null);
insert into patients( patient_id, p_name, dob,gender, phone, address)
values(1009,'Pooja Naik','2003-11-23','Female',null,null);
insert into patients( patient_id, p_name, dob,gender, phone, address)
values(1010,'Riya Sawant','2006-02-03','Female',7021605080,'Vashi');

select * from patients;

/* appointment data insertion */
insert into appointment(ap_id ,ap_datetime ,ap_status ,patient_id ,doc_id )
values(1111,'2026-09-08 14:05:14','Scheduled',1001,001);
insert into appointment(ap_id ,ap_datetime ,ap_status ,patient_id ,doc_id )
values(1112,'2026-09-09 10:30:00', 'Completed', 1002, 002);
insert into appointment(ap_id ,ap_datetime ,ap_status ,patient_id ,doc_id )
values(1113,'2026-09-10 11:15:00', 'Completed', 1001, 001);
insert into appointment(ap_id ,ap_datetime ,ap_status ,patient_id ,doc_id )
values(1114,'2026-09-11 15:00:00', 'Cancelled', 1003, 003);
insert into appointment(ap_id ,ap_datetime ,ap_status ,patient_id ,doc_id )
values(1115,'2026-09-12 09:45:00', 'Completed', 1004, 001);
insert into appointment(ap_id ,ap_datetime ,ap_status ,patient_id ,doc_id )
values(1116,'2026-09-13 13:20:00', 'Scheduled', 1005, 005);
insert into appointment(ap_id ,ap_datetime ,ap_status ,patient_id ,doc_id )
values(1117,'2026-09-14 16:00:00', 'Completed', 1002, 002);
insert into appointment(ap_id ,ap_datetime ,ap_status ,patient_id ,doc_id )
values(1118,'2026-09-15 12:10:00', 'Scheduled', 1006, 006);
insert into appointment(ap_id ,ap_datetime ,ap_status ,patient_id ,doc_id )
values(1119,'2026-09-18 10:00:00', 'Completed', 1003, 001);
insert into appointment(ap_id ,ap_datetime ,ap_status ,patient_id ,doc_id )
values(1120,'2026-09-17 14:30:00', 'Scheduled', 1001, 004);
insert into appointment(ap_id, ap_datetime, ap_status, patient_id, doc_id)
values (1121,'2026-09-19 11:00:00','Completed',1005,005);

select * from appointment;

/* medicine data insertion */
insert into  medicine( m_id,catalogue , medi_name, manufacture, unit_price)
values(1,'CAT101','Paracetamol','Cipla',35);
insert into medicine(m_id, catalogue, medi_name, manufacture, unit_price)
values(2,'CAT102','Amoxicillin','Sun Pharma',80);
insert into medicine(m_id, catalogue, medi_name, manufacture, unit_price)
values(3,'CAT103','Cetirizine','Dr Reddys',45);
insert into medicine(m_id, catalogue, medi_name, manufacture, unit_price)
values(4,'CAT104','Ibuprofen','Abbott',60);
insert into medicine(m_id, catalogue, medi_name, manufacture, unit_price)
values(5,'CAT105','Azithromycin','Cipla',120);
insert into medicine(m_id, catalogue, medi_name, manufacture, unit_price)
values(6,'CAT106','Omeprazole','Lupin',55);

select * from medicine;

/* Prescriptions data insertion */
insert into Prescriptions(pre_id ,dosage ,quantity ,app_id ,medi_id )
values(1,'1 tablet daily',5,1112,1);
insert into Prescriptions(pre_id ,dosage ,quantity ,app_id ,medi_id )
values(2,'3 tablet daily',3,1117,6);
insert into Prescriptions(pre_id ,dosage ,quantity ,app_id ,medi_id )
values(3,'4 tablet daily',5,1115,5);
insert into Prescriptions(pre_id ,dosage ,quantity ,app_id ,medi_id )
values(4,'2 tablet daily',6,1119,3);
insert into Prescriptions(pre_id, dosage, quantity, app_id, medi_id)
values(5,'2 tablets daily',7,1113,1);
insert into Prescriptions(pre_id, dosage, quantity, app_id, medi_id)
values(6,'1 tablet daily',4,1117,3);
insert into Prescriptions(pre_id, dosage, quantity, app_id, medi_id)
values(7,'1 tablet daily',8,1119,1);

select * from Prescriptions;


/* PART B */

/* Give me a list of all doctors along with the department name they work in */
select doctor.doc_name , department.dep_name
from doctor inner join department 
on doctor.dep_id = department.dep_id;

/* I want to see all appointments that are still "Scheduled", along with the patient's
name and the doctor's name for each. */	
select appointment.patient_id  , patients.p_name  , doctor.doc_name
from appointment inner join patients
on appointment.patient_id = patients.patient_id
inner join doctor 
on appointment.doc_id = doctor.doc_id
where appointment.ap_status ='Scheduled' ;

/* Show me every patient's name and phone number, but for anyone whose phone
number is missing, just show the text "Not Provided" instead of a blank. */
select p_name,
coalesce(phone,'Not Provided') as phone
from patients;

/* How many doctors do we have in each department? I want the department name
and the doctor count, even if a department currently has zero doctors.*/
select department.dep_name,count(doc_id)
from department left join doctor
on department.dep_id=doctor.dep_id
group by dep_name;      

/* List all distinct medicines that have ever been prescribed — I don't want
duplicates if a medicine was prescribed many times.*/
select distinct medicine.medi_name 
from medicine inner join Prescriptions
on medicine.m_id = Prescriptions.medi_id;

/*  For each doctor, tell me how many completed appointments they have handled in
total. Only show doctors who have handled more than 2 completed appointments.*/
select COUNT(appointment.ap_id),doctor.doc_id
from doctor inner join appointment
on doctor.doc_id = appointment.doc_id
where appointment.ap_status = 'Completed'
group by doctor.doc_id
HAVING COUNT(appointment.ap_id) > 2;

/* I need the full name of every patient, their appointment date, and the doctor they
saw — but only for appointments with status "Completed". */
select patients.p_name , appointment.ap_datetime,doctor.doc_id,doc_name,appointment.ap_status
from patients inner join appointment
on patients.patient_id = appointment.patient_id
inner join doctor
on appointment.doc_id= doctor.doc_id
where appointment.ap_status='Completed';

/*  Show me all appointments (with patient name and doctor name) where no
medicine was prescribed at all — these might be simple check-ups */
select patients.p_name ,doctor.doc_name, Prescriptions.pre_id
from appointment inner join patients
on appointment.patient_id  = patients.patient_id
inner join doctor
on appointment.doc_id = doctor.doc_id
left join Prescriptions
on Prescriptions.app_id = appointment.ap_id
where Prescriptions.pre_id is null ;

/* For every completed appointment, list the patient name, the medicines prescribed
in that appointment, and the quantity of each. If an appointment had no prescriptions,
still show the appointment with the patient name (medicine fields can be empty). */
select appointment.ap_status, patients.p_name, medicine.medi_name, Prescriptions.quantity, appointment.ap_id
from appointment inner join patients
on appointment.patient_id = patients.patient_id
left join Prescriptions
on appointment.ap_id = Prescriptions.app_id
left join medicine
on Prescriptions.medi_id= medicine.m_id
where appointment.ap_status ='Completed';

/* What is the average years of experience of doctors in each department? Ignore
doctors whose years of experience is not known while calculating the average, and
only show departments with an average above 5 years. */
select department.dep_name, avg(doctor.yoe)
from department inner join doctor
on department.dep_id = doctor.dep_id
group by department.dep_name
having avg(doctor.yoe) > 5; 
 
 /* Give me the full name of every doctor and how many distinct patients they have
ever seen (count each patient only once, even if seen multiple times). */
select doctor.doc_name, count(distinct(patients.patient_id))
from doctor left join appointment
on doctor.doc_id = appointment.doc_id
left join patients
on appointment.patient_id = patients.patient_id
group by doctor.doc_name;

/* List all medicines along with the manufacturer name, sorted so the most
expensive medicine (by unit price) comes first. */
select medicine.medi_name,medicine.manufacture,medicine.unit_price
from medicine
order by medicine.unit_price desc;

/*  I want to know which patients have never booked any appointment yet — give me
their names */
select patients.patient_id ,patients.p_name, appointment.ap_id
from patients left join appointment
on patients.patient_id = appointment.patient_id
where appointment.ap_id is null;

/* Show the total quantity of each medicine that has been prescribed across all
appointments, but only for medicines that have been prescribed more than 10 units in
total. */
select medicine.medi_name,sum(prescriptions.quantity)
from medicine inner join prescriptions
on medicine.m_id = prescriptions.medi_id
group by medicine.medi_name
having sum(prescriptions.quantity) > 10;

/* For each department, tell me the name of the doctor in that department with the
most years of experience. (You may assume no ties for simplicity, or handle ties if you
like — just describe your approach.) */
SELECT d.dep_name, doc.doc_name, doc.yoe
FROM department d
INNER JOIN doctor doc
ON d.dep_id = doc.dep_id
WHERE doc.yoe = (
    SELECT MAX(doc2.yoe)
    FROM doctor doc2
    WHERE doc2.dep_id = doc.dep_id
);