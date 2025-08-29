package com.prince.daoImpl;

import java.util.List;

import org.hibernate.Session;
import org.hibernate.query.Query;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.orm.hibernate5.HibernateTemplate;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;

import com.prince.dao.BookDao;
import com.prince.pojo.Admin;
import com.prince.pojo.Book;
@Component
public class BookDaoImpl implements BookDao{
	private HibernateTemplate hTemplate;
	
	@Autowired
	public void sethTemplate(HibernateTemplate hTemplate) {
		this.hTemplate = hTemplate;
	}
	@Transactional
	@Override
	public boolean addBook(Book b) {
		try {
		       
	        return hTemplate.execute(session -> {
	            session.save(b);
	            return true; // Return true if successful
	        });
	    } catch (Exception e) {
	        e.printStackTrace(); // Logs the exception to the console
	        return false; // Return false in case of an error
	    }
	}
	@Transactional
	@Override
	public boolean delete(int id) {
		try {
//			System.out.println(roll);
//			Student s = hTemplate.get(Student.class, roll);
//			hTemplate.delete(s);
//			return true;
			
			return hTemplate.execute(session -> {
				
				Book s = hTemplate.get(Book.class,id);
				session.delete(s);
		            return  true;
		            });
			
		} catch (Exception e) {
			e.printStackTrace();
			return false;
		}
	     
	}
	
	@Transactional
	@Override
	public boolean update(Book b) {
		  try {
		        return hTemplate.execute(session -> {
		            session.update(b); // Update the book object instead of saving it
		            return true; // Return true if successful
		        });
		    } catch (Exception e) {
		        e.printStackTrace(); // Logs the exception to the console
		        return false; // Return false in case of an error
		    }
	}

	@Override
	public Book selectBook(int id) {
	    
        return hTemplate.execute(session -> {
           Book b = session.get(Book.class,id);
            return  b;
            });
     
	}

	@Override
	public List<Book> getAllBook() {
		 return hTemplate.loadAll(Book.class);
	}
	@Transactional
	@Override
	
	public boolean updateStatus(int id) {
		try {
			Book b = hTemplate.get(Book.class,id);
			System.out.println(b.getName());
		if(b.isAvailable()) {
			b.setAvailable(false);
			return true;
		}else {
			b.setAvailable(true);
			return true;
			
		}
		} catch (Exception e) {
			// TODO: handle exception
			return false;
		}
		
	}
	
	
	

}
