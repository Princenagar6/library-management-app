package com.prince.dao;

import java.util.List;

import com.prince.pojo.Book;

public interface BookDao {
	public boolean addBook(Book b);
	public boolean delete(int id);
	public boolean update(Book b);
	public Book selectBook(int id);
	public List<Book> getAllBook();
	public boolean updateStatus(int id);
	

}
