-- Phần I : THIẾT KẾ VÀ KHỞI TẠO CSDL (20 điểm)

-- Câu 1. Tạo CSDL và các bảng 

create database HospitalManagement;

use HospitalManagement;

create table Patients(
	PatientId varchar(10) primary key,
	FullName varchar(100) not null,
	DOB DATE,
	Gender enum('Nam','Nu') default 'Nam',
	PhoneNumber varchar(15) unique
);

create table Doctors(
	DoctorId varchar(10) primary key,
	FullName varchar(100) not null,
	Specialization varchar(50),
	YearsOfExperience int
);

create table MedicalRecords(
	PatientId varchar(10),
	foreign key (PatientId) references Patients(PatientId),
	DoctorId varchar(10),
	foreign key (DoctorId) references Doctors(DoctorId),
	ExamDate date,
	Diagnosis varchar(255),
	Fee decimal(10, 2)
);

-- PHẦN 2: THAO TÁC DỮ LIỆU (DML)

insert into Patients
values  ('BN01', 'Nguyen Van An', '1990-01-01', 'Nam', '0901111111'),
		('BN02', 'Tran Thi Binh', '1995-05-05', 'Nu', '0902222222'),
		('BN03', 'Le Van Cuong', '1985-08-20', 'Nam', '0903333333'),
		('BN04', 'Pham Thi Dung', '2000-12-10', 'Nu', '0904444444'),
		('BN05', 'Hoang Van Em', '1998-02-28', 'Nam', '0905555555');

insert into Doctors
values  ('BS01', 'Dr. House', 'Noi Khoa', 10),
		('BS02', 'Dr. Strange', 'Ngoai Khoa', 15),
		('BS03', 'Dr. Watson', 'Nhi Khoa', 5);

insert into MedicalRecords 
values  ('BN01', 'BS01', '2023-05-01', 'Viem Hong', 500.00),
		('BN01', 'BS02', '2023-05-05', 'Gay Xuong', 1500.00),
		('BN02', 'BS01', '2023-06-10', 'Cam Cum', 300.00),
		('BN02', 'BS03', '2023-06-12', 'Sot Xuat Huyet', 800.00),
		('BN03', 'BS02', '2023-07-01', 'Dau Ruot Thua', 2000.00),
		('BN04', 'BS01', '2023-07-05', 'Dau Dau', 400.00),
		('BN05', 'BS01', '2023-07-10', 'Roi loan tieu hoa', 450.00);
        
-- Câu 3: Cập nhật dữ liệu (10 điểm)

-- 1.Cập nhật số năm kinh nghiệm (YearsOfExperience) của bác sĩ 'BS01' thành 12 năm.
update Doctors
set YearsOfExperience=12
where DoctorId='BS01';

-- 2.Sửa chẩn đoán (Diagnosis) của bệnh nhân 'BN01' khám với bác sĩ 'BS02' thành 'Gay Xuong Tay'.
update medicalrecords
set Diagnosis ='Gay Xuong Tay'
where PatientId='BN05';

-- 3.Xóa hồ sơ khám bệnh của bệnh nhân 'BN05' khám với bác sĩ 'BS01'.
delete from medicalrecords
where PatientId='BN05' and DoctorId='BS01';
 
 -- PHẦN 3: TRUY VẤN DỮ LIỆU 
 
 -- Câu 4: Truy vấn cơ bản.
 
-- 1.Lấy ra danh sách bệnh nhân (PatientId, FullName, DOB) có giới tính là 'Nam'.
select PatientId, FullName, DOB
from patients
where Gender='Nam';

-- 2.Lấy ra danh sách các bác sĩ (DoctorId, FullName, Specialization) thuộc chuyên khoa 'Noi Khoa'.
select DoctorId, FullName, Specialization
from doctors
where Specialization='Noi Khoa';

-- 3.Lấy ra danh sách các lượt khám bệnh (PatientId, DoctorId, Fee) có chi phí khám lớn hơn 1000.
select PatientId, DoctorId, Fee
from medicalrecords
where Fee>=1000;

-- 4.Tìm các bệnh nhân có FullName chứa chữ "Thi".
select *
from patients
where FullName like('%Thi%');

-- 5.Lấy ra danh sách các lượt khám bệnh, sắp xếp theo chi phí (Fee) giảm dần.
select *
from medicalrecords
order by Fee desc;

-- 6.Lấy ra thông tin của bác sĩ có ít kinh nghiệm nhất.
select *
from doctors
order by YearsOfExperience asc
limit 1;