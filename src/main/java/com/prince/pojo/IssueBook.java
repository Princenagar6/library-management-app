package com.prince.pojo;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.Table;
@Entity
@Table
public class IssueBook {
	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	private int issueId;
	private int studentId;
	private int bookId;
	private String issuedate;
	private String returndate;
	public IssueBook(int issueId, int studentId, int bookId, String issuedate, String returndate) {
		super();
		this.issueId = issueId;
		this.studentId = studentId;
		this.bookId = bookId;
		this.issuedate = issuedate;
		this.returndate = returndate;
	}
	public IssueBook() {
		super();
		// TODO Auto-generated constructor stub
	}
	public int getIssueId() {
		return issueId;
	}
	public void setIssueId(int issueId) {
		this.issueId = issueId;
	}
	public int getStudentId() {
		return studentId;
	}
	public void setStudentId(int studentId) {
		this.studentId = studentId;
	}
	public int getBookId() {
		return bookId;
	}
	public void setBookId(int bookId) {
		this.bookId = bookId;
	}
	public String getIssuedate() {
		return issuedate;
	}
	public void setIssuedate(String issuedate) {
		this.issuedate = issuedate;
	}
	public String getReturndate() {
		return returndate;
	}
	public void setReturndate(String returndate) {
		this.returndate = returndate;
	}
	
	
	

}
