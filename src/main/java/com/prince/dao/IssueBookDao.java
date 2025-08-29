package com.prince.dao;

import java.util.List;

import com.prince.pojo.IssueBook;

public interface IssueBookDao {
	public boolean issueBook(IssueBook ib);
	public boolean returnBook(IssueBook ib);
	public List<IssueBook> issuedBook();

}
