-- Bài 1
    create table class(
	class_id varchar(10) primary key,
	class_name varchar(50) not null,
	year int not null
	);
	create table student(
	student_id varchar(10) primary key,
	student_name varchar(50) not null,
	date_of_birth date not null,
	class_id varchar(10) not null,

	constraint fk_student_class
			foreign key (class_id)
			references class(class_id)
	);
    
    -- Bài 2:
	create table student(
	student_id varchar(10) primary key,
	student_name varchar(50) not null
	);
	create table subject (
	subject_id varchar (10) primary key,
	subject_name varchar (50) not null,
	credits int not null check(credits>0) 
	);

-- Bài 3:
	create table student(
	student_id varchar(10) primary key,
	student_name varchar(50) not null
	);
	create table subject (
	subject_id varchar (10) primary key,
	subject_name varchar (50) not null,
	credits int not null check(credits>0) 
	);
	create table enrollment(
	subject_id varchar(10) not null,
    student_id varchar(10) not null,
    date_of_register date not null,
    
    constraint pk_enrollment primary key (subject_id,student_id),
    constraint fk_enrollment_student foreign key (student_id) references student(student_id),
    constraint fk_enrollment_subject foreign key (subject_id) references subject(subject_id)
    );
    
-- Bài 4:
	create table student(
	student_id varchar(10) primary key,
	student_name varchar(50) not null
	);
    
	create table teacher(
    teacher_id varchar(10) primary key,
    teacher_name varchar(50) not null,
    teacher_email varchar(50) not null
    );
    
	create table subject (
	subject_id varchar (10) primary key,
	subject_name varchar (50) not null,
	credits int not null check(credits>0) ,
    teacher_id varchar(10) not null,
    
    constraint fk_subject_teacher foreign key (teacher_id) references teacher(teacher_id)
	);
    
	create table enrollment(
	subject_id varchar(10) not null,
    student_id varchar(10) not null,
    date_of_register date not null,
    
    constraint pk_enrollment primary key (subject_id,student_id),
    constraint fk_enrollment_student foreign key (student_id) references student(student_id),
    constraint fk_enrollment_subject foreign key (subject_id) references subject(subject_id)
    );
    
  -- Bài 5:
  create table score (
  student_id varchar(10) not null,
  subject_id varchar(10) not null,
  process_score decimal (4,2) not null check(process_score between 0 and 10),
  final_score decimal (4,2) not null check(final_score between 0 and 10),
  constraint pk_score primary key (student_id,subject_id),
  constraint fk_score_student foreign key (student_id) references student(student_id),
  constraint fk_score_subject foreign key (subject_id) references subject(subject_id)
  );
  
-- Bài 6:
	create table student(
	student_id varchar(10) primary key,
	student_name varchar(50) not null
	);
    
	create table teacher(
    teacher_id varchar(10) primary key,
    teacher_name varchar(50) not null,
    teacher_email varchar(50) not null
    );
    
	create table subject (
	subject_id varchar (10) primary key,
	subject_name varchar (50) not null,
	credits int not null check(credits>0) ,
    teacher_id varchar(10) not null,
    
    constraint fk_subject_teacher foreign key (teacher_id) references teacher(teacher_id)
	);
    
	create table enrollment(
	subject_id varchar(10) not null,
    student_id varchar(10) not null,
    date_of_register date not null,
    
    constraint pk_enrollment primary key (subject_id,student_id),
    constraint fk_enrollment_student foreign key (student_id) references student(student_id),
    constraint fk_enrollment_subject foreign key (subject_id) references subject(subject_id)
    );
    
  create table score (
  student_id varchar(10) not null,
  subject_id varchar(10) not null,
  process_score decimal (4,2) not null check(process_score between 0 and 10),
  final_score decimal (4,2) not null check(final_score between 0 and 10),
  constraint pk_score primary key (student_id,subject_id),
  constraint fk_score_student foreign key (student_id) references student(student_id),
  constraint fk_score_subject foreign key (subject_id) references subject(subject_id)
  );





