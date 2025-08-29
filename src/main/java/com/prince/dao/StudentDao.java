package com.prince.dao;

import java.util.List;

import com.prince.pojo.Student;

public interface StudentDao {
	public boolean addStudent(Student s);
	public boolean studentValidation(Student s);
	public boolean updateStudent(Student s);
	public Student selectStudent(int roll);
	public boolean deleteStudent(int roll);
	List<Student> getAllStudent();

}
