package com.prince.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;

import com.prince.dao.BookDao;
import com.prince.dao.IssueBookDao;
import com.prince.dao.StudentDao;
import com.prince.pojo.Book;
import com.prince.pojo.IssueBook;
import com.prince.pojo.Student;
import org.springframework.web.bind.annotation.RequestMethod;

@Controller
public class BookController {
	@Autowired
	private StudentDao studentdao;

	@Autowired
	private IssueBookDao issueBookDao;

	private BookDao bookdao;

	@Autowired
	public void setBookdao(BookDao bookdao) {
		this.bookdao = bookdao;
	}

	@RequestMapping(value = "/addBookPage")
	public String addBook() {
		return "addBookPage";

	}

	@RequestMapping(value = "/addBook")
	public String addStudent(@ModelAttribute Book b, ModelMap m) {
		System.out.println("Username: " + b.getName());

		if (bookdao.addBook(b)) {
			m.addAttribute("bookname", b.getName());

			m.addAttribute("hello", "Welcome");
			return "addBookPage";
		} else {
			return "addBookPage";
		}
	}

	@RequestMapping(value = "/selectBook")
	public String selectBook() {
		return "selectBook";
	}

	@RequestMapping(value = "/searchBook")
	public ModelAndView searchStudent(@RequestParam("id") int id, Model m) {
		Book b = bookdao.selectBook(id);
		m.addAttribute("msg", "Book Detail Not Found");
		ModelAndView mv = new ModelAndView("selectBook", "book", b);
		return mv;

	}

	@RequestMapping(value = "/listAllBook")
	public ModelAndView getAllStudent(Model m) {
		List<Book> b = bookdao.getAllBook();
		ModelAndView mv = new ModelAndView("listAllBook", "book", b);
		return mv;
	}

	@RequestMapping(value = "/dBook")
	public String deletepage() {
		return "deleteBook";
	}

	@RequestMapping(value = "/deleteBook")
	public ModelAndView deleteStudent(@RequestParam("id") int id, Model m) {
		System.out.println(id);
		if (bookdao.delete(id)) {
			m.addAttribute("msg", "Student delete successfully");
			ModelAndView mv = new ModelAndView("deleteBook");
			return mv;
		} else {
			m.addAttribute("msg", "Student Detail Not Found");
			ModelAndView mv = new ModelAndView("deleteBook");
			return mv;
		}
	}

	@RequestMapping(value = "/updBook")
	public ModelAndView updateBook(@ModelAttribute Book b) {
		ModelAndView mv = new ModelAndView();

		if (bookdao.update(b)) {
			mv.addObject("msg", "Updated Successfully");
			mv.setViewName("updateBook");
			return mv;

		} else {
			mv.addObject("msg", " failed Updated");
			mv.setViewName("updateBook");
			return mv;

		}

	}

	@RequestMapping(value = "/updateBook")
	public String uodatebookPage() {
		return "updateBook";

	}

	@RequestMapping("/issuebookpage")
	public ModelAndView requestMethodName(Model m) {
		List<Student> studlst = studentdao.getAllStudent();
		m.addAttribute("studentlist", studlst);
		List<Book> booklst = bookdao.getAllBook();
		m.addAttribute("booklist", booklst);
		List<IssueBook> lst = issueBookDao.issuedBook();
		m.addAttribute("issueBookList", lst);
		ModelAndView mv = new ModelAndView("issueBook");
		return mv;
	}

	@RequestMapping(value = "/issuebook")
	public ModelAndView issueBook(@RequestParam("bookId") int bid, @RequestParam("studentId") int sid,
			@RequestParam("issueDate") String date) {

		IssueBook is = new IssueBook();
		is.setBookId(bid);
		is.setStudentId(sid);
		is.setIssuedate(date);
		ModelAndView m = new ModelAndView("issueBook");
		List<Student> studlst = studentdao.getAllStudent();
		m.addObject("studentlist", studlst);
		List<Book> booklst = bookdao.getAllBook();
		m.addObject("booklist", booklst);
		List<IssueBook> lst1 = issueBookDao.issuedBook();
		m.addObject("issueBookList", lst1);

		if (issueBookDao.issueBook(is)) {
			bookdao.updateStatus(bid);
			m.addObject("msg", "issued successfully");
			List<IssueBook> lst = issueBookDao.issuedBook();
			m.addObject("issueBookList", lst);
			return m;

		} else {
			m.addObject("msg", "issued successfully");
			List<IssueBook> lst = issueBookDao.issuedBook();
			m.addObject("issueBookList", lst);

			return m;
		}

	}

	@RequestMapping(value = "/returnBookPage")
	public String returnBookPage() {
		return "returnBook";
	}

	@RequestMapping(value = "/rebook")
	public ModelAndView returnBook(@RequestParam("issueId")int isId,@RequestParam("bookId") int bid, @RequestParam("studentId") int sid,
			@RequestParam("returndate") String date) {
		IssueBook is = new IssueBook();
		is.setIssueId(isId);
		is.setBookId(bid);
		is.setStudentId(sid);
		is.setReturndate(date);
		if(issueBookDao.returnBook(is)) {
			bookdao.updateStatus(bid);
			ModelAndView mv = new ModelAndView("returnBook","msg","return book Successfully");
			return mv;
			
		}
		else {
			ModelAndView mv = new ModelAndView("returnBook","msg","Failed to return book");
			return mv;
		}

	}
	
	@RequestMapping(value = "/listIssuedBook")
	public ModelAndView listOfIssueBook() {
		List<IssueBook> lst = issueBookDao.issuedBook();
		ModelAndView mv = new ModelAndView("listOfAllIssueBook","issueBookList",lst);
		return mv;
	}
	@RequestMapping(value = "/listreturnBook")
	public ModelAndView listOfReturnBook() {
		List<IssueBook> lst = issueBookDao.issuedBook();
		ModelAndView mv = new ModelAndView("listOfReturnBook","issueBookList",lst);
		return mv;
	}
}
