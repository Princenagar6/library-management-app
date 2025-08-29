package com.prince.dao;

import com.prince.pojo.Admin;


public interface AdminDao {
	public boolean adminValidation(Admin a);
	public Admin selectStudent(int roll);

}
