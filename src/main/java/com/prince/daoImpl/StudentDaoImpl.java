package com.prince.daoImpl;

import java.util.List;

import org.hibernate.Session;
import org.hibernate.query.Query;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.orm.hibernate5.HibernateTemplate;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;

import com.prince.dao.StudentDao;
import com.prince.pojo.Admin;
import com.prince.pojo.Student;
@Component
public class StudentDaoImpl implements StudentDao{
private HibernateTemplate hTemplate;
	
	@Autowired
	public void sethTemplate(HibernateTemplate hTemplate) {
		this.hTemplate = hTemplate;
	}
	
	@Transactional
	@Override
	public boolean addStudent(Student s) {
		  try {
		       
		        return hTemplate.execute(session -> {
		            session.save(s);
		            return true; // Return true if successful
		        });
		    } catch (Exception e) {
		        e.printStackTrace(); // Logs the exception to the console
		        return false; // Return false in case of an error
		    }
		}

	@Override
	public boolean studentValidation(Student s) {
		  try {
		    	 
		        return hTemplate.execute(session -> {
		            Query<Student> q = session.createQuery("from Student where roll = :roll and password = :pass", Student.class);
		            q.setParameter("roll", s.getRoll());
		            q.setParameter("pass", s.getPassword());
		            return !q.getResultList().isEmpty();
		        });
		    } catch (Exception e) {
		        e.printStackTrace(); // Logs the exception to the console
		        return false;
		    }
	}

	@Override
	public Student selectStudent(int roll) {
		
		       
	        return hTemplate.execute(session -> {
	           Student s = session.get(Student.class,roll);
	            return  s;
	            });
	     
	        }
	@Transactional
	@Override
	public boolean deleteStudent(int roll) {
		try {
//			System.out.println(roll);
//			Student s = hTemplate.get(Student.class, roll);
//			hTemplate.delete(s);
//			return true;
			
			return hTemplate.execute(session -> {
				
				Student s = hTemplate.get(Student.class,roll);
				session.delete(s);
		            return  true;
		            });
			
		} catch (Exception e) {
			e.printStackTrace();
			return false;
		}
	     
	}

	@Override
	public List<Student> getAllStudent() {
		 return hTemplate.loadAll(Student.class);
	            
	}
	@Transactional
	@Override
	public boolean updateStudent(Student s) {
		  try {
		        return hTemplate.execute(session -> {
		            session.update(s); // Update the book object instead of saving it
		            return true; // Return true if successful
		        });
		    } catch (Exception e) {
		        e.printStackTrace(); // Logs the exception to the console
		        return false; // Return false in case of an error
		    }
	}
	        

}


