package com.prince.daoImpl;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.orm.hibernate5.HibernateTemplate;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;

import com.prince.dao.IssueBookDao;
import com.prince.pojo.Book;
import com.prince.pojo.IssueBook;

@Component
public class IssueBookDaoImpl implements IssueBookDao {
	@Autowired
	private HibernateTemplate hTemplate;

	@Transactional
	@Override
	public boolean issueBook(IssueBook ib) {
		try {

			return hTemplate.execute(session -> {
				session.save(ib);
				return true; // Return true if successful
			});
		} catch (Exception e) {
			e.printStackTrace(); // Logs the exception to the console
			return false; // Return false in case of an error
		}
	}
	@Transactional
	@Override
	public boolean returnBook(IssueBook ib) {
		try {
			return hTemplate.execute(session -> {

				IssueBook s = hTemplate.get(IssueBook.class, ib.getIssueId());
				s.setReturndate(ib.getReturndate());
				
				return true;
			});

		} catch (Exception e) {
			// TODO: handle exception
			return false;
		}
	}

	@Override
	public List<IssueBook> issuedBook() {
		return hTemplate.loadAll(IssueBook.class);
	}

}
