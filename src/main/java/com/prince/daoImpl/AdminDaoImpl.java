package com.prince.daoImpl;

import org.hibernate.query.Query;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.orm.hibernate5.HibernateTemplate;
import org.springframework.stereotype.Component;

import com.prince.dao.AdminDao;
import com.prince.pojo.Admin;
import com.prince.pojo.Student;
@Component
public class AdminDaoImpl implements AdminDao{
	private HibernateTemplate hTemplate;
	@Autowired
	public void sethTemplate(HibernateTemplate hTemplate) {
		this.hTemplate = hTemplate;
	}





	@Override
	public boolean adminValidation(Admin a) {
		  try {
		    	 System.out.println("Username: " + a.getName());
			        System.out.println("Password: " + a.getPassword());
		        return hTemplate.execute(session -> {
		            Query<Admin> q = session.createQuery("from Admin where roll = :roll and password = :pass", Admin.class);
		            q.setParameter("roll", a.getRoll());
		            q.setParameter("pass", a.getPassword());
		            return !q.getResultList().isEmpty();
		        });
		    } catch (Exception e) {
		        e.printStackTrace(); // Logs the exception to the console
		        return false;
		    }
	}





	@Override
	public Admin selectStudent(int roll) {
		 return hTemplate.execute(session -> {
	           Admin s = session.get(Admin
	        		   .class,roll);
	            return  s;
	            });
	}

}
