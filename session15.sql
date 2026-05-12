create database StudentManagement;
use StudentManagement;
create table students (
	student_id VARCHAR(5) PRIMARY KEY,
	full_name VARCHAR(50) NOT NULL,
	total_debt DECIMAL(10,2) DEFAULT 0
);
create table subjects (
	subject_id VARCHAR(5) PRIMARY KEY,
	subject_name VARCHAR(50) NOT NULL,
	credits INT CHECK (credits > 0)
);
create table grades (
	student_id varchar(5),
    subject_id varchar(5),
	primary key (student_id,subject_id),
    foreign key (student_id) references students(student_id),
    foreign key (subject_id) references subjects(subject_id),
	score DECIMAL(4,2) CHECK (score BETWEEN 0 AND 10)
);
create table grade_log (
	log_id INT PRIMARY KEY AUTO_INCREMENT,
	student_id VARCHAR(5),
	FOREIGN KEY (student_id) references students(student_id),
	old_score DECIMAL(4,2),
	new_score DECIMAL(4,2),
	change_date DATETIME DEFAULT CURRENT_TIMESTAMP
);
insert into students() values
('ST001','LÊ VĂN HÙNG',100000),
('ST002','LÊ VĂN DUY',100000),
('ST003','LÊ VĂN ĐỨC',100000),
('ST004','LÊ VĂN HOÀNG',100000),
('ST005','LÊ VĂN HIẾU',100000);

insert into subjects() values
('MH001','TOÁN',1),
('MH002','VĂN',3),
('MH003','TIẾNG ANH',2),
('MH004','SỬ',5),
('MH005','ĐỊA',6);

INSERT INTO GRADES() VALUES
('ST001','MH002',8),
('ST002','MH001',7),
('ST003','MH003',6),
('ST004','MH005',9),
('ST005','MH004',10);

INSERT INTO GRADE_LOg(student_id,old_score,new_score) VALUES
('ST001',5,6),
('ST002',7,9),
('ST003',6,8),
('ST004',5,9),
('ST005',5,10);

-- Câu 1 
delimiter //
	create trigger tg_check_score 
    BEFORE INSERT on grades for each row
begin
	if new.score < 0 then
		set new.score  = 0;
	elseif new.score > 10 then
		set new.score  =10;
	end if;
end
// delimiter ;


-- Câu 2  
delimiter //
begin;
	start transaction;
		insert into students(student_id, full_name)
		values ('SV02','Ha Bich Ngoc');
		update students
		set total_debt = 5000000
        where student_id = 'SV02';
    commit;
end
// delimiter ;




-- CÂU 3
delimiter //
create trigger sp_pay_tuition 
AFTER UPDATE on grades for each row
begin
	if new
end
// delimiter ;

