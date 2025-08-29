package com.prince.controller;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;

import com.prince.dao.AdminDao;
import com.prince.dao.BookDao;
import com.prince.dao.IssueBookDao;
import com.prince.dao.StudentDao;
import com.prince.pojo.Admin;
import com.prince.pojo.Book;
import com.prince.pojo.IssueBook;
import com.prince.pojo.Student;

@Controller
public class LoginController {
	private StudentDao studentDaoImpl;
	@Autowired
	private BookDao bookDao;
	private AdminDao admindDao;
	@Autowired
	private IssueBookDao issueBookDao;

	@Autowired
	public void setAdmindDao(AdminDao admindDao) {
		this.admindDao = admindDao;
	}

	@Autowired
	public void setStudentDaoImpl(StudentDao studentDaoImpl) {
		this.studentDaoImpl = studentDaoImpl;
	}

	@RequestMapping(value = "/")
	public String loginPage() {
		return "login";
	}

	@RequestMapping(value = "/reg")
	public String regPage() {
		ModelMap m = new ModelMap();
		return "registerStudent";

	}

	@RequestMapping(value = "/adminhome")
	public String adminehome() {
		return "adminhome";
	}

	@RequestMapping(value = "/addStudent")
	public String addStudent(@ModelAttribute Student s, ModelMap m) {
		System.out.println("Username: " + s.getName());
		System.out.println("Password: " + s.getPassword());

		if (studentDaoImpl.addStudent(s)) {

			m.addAttribute("msg", "Added Successfully");

			return "registerStudent";
		} else {
			m.addAttribute("msg", "Something Error");
			return "registerStudent";
		}
	}

	@RequestMapping(value = "/checkUser")
	public ModelAndView validateUser(@ModelAttribute Admin a, HttpServletRequest req, Model m) {
		String role = req.getParameter("role");

		if ("admin".equalsIgnoreCase(role)) {
			m.addAttribute("username", a.getName());
		

			if (admindDao.adminValidation(a)) {
				Admin ad = admindDao.selectStudent(a.getRoll());
				ModelAndView mv = new ModelAndView("adminhome", "user",ad);
				

				return mv;
			} else {

    			m.addAttribute("msg","invalid admin username and password");
//    			return "login";
				ModelAndView mv = new ModelAndView("login");

				return mv;
			}

		} else if ("student".equalsIgnoreCase(role)) {
			Student s = new Student();
			s.setName(a.getName());
			s.setRoll(a.getRoll());
			s.setPassword(a.getPassword());
			if (studentDaoImpl.studentValidation(s)) {
				Student s1 = studentDaoImpl.selectStudent(s.getRoll());
				List<Book> book = bookDao.getAllBook();
				List<IssueBook> ib = issueBookDao.issuedBook();
				ModelAndView mv = new ModelAndView("studenthome", "user",s1);
				mv.addObject("issueBook",ib);
				mv.addObject("book",book);
				

				return mv;
//				return "studenthome";
			} else {
				m.addAttribute("msg", "invalid student username and password");
				ModelAndView mv = new ModelAndView("login");
				return mv;

//			return "login";
			}

		} else
			m.addAttribute("msg", "Select role ");
		ModelAndView mv = new ModelAndView("login");
		return mv;
//		return "login";

	}

	@RequestMapping(value = "/selectStudent")
	public String selectStudentPage() {
		return "selectStudent";
	}

	@RequestMapping(value = "/searchStudent")
	public ModelAndView searchStudent(@RequestParam("roll") int roll, Model m) {
		Student s1 = studentDaoImpl.selectStudent(roll);
		m.addAttribute("msg", "Student Detail Not Found");
		ModelAndView mv = new ModelAndView("selectStudent", "student", s1);
		return mv;

	}

	@RequestMapping(value = "/deleteStudent")
	public ModelAndView deleteStudent(@RequestParam("roll") int roll, Model m) {
		System.out.println(roll);
		if (studentDaoImpl.deleteStudent(roll)) {
			m.addAttribute("msg", "Student delete successfully");
			ModelAndView mv = new ModelAndView("adminhome");
			return mv;
		} else {
			m.addAttribute("msg", "Student Detail Not Found");
			ModelAndView mv = new ModelAndView("adminhome");
			return mv;
		}
	}

	@RequestMapping(value = "/listOfAllStudent")
	public ModelAndView getAllStudent(Model m) {
		List<Student> s = studentDaoImpl.getAllStudent();
		ModelAndView mv = new ModelAndView("listOfAllStudent", "student", s);
		return mv;
	}
	@RequestMapping(value = "/updStudent")
	public ModelAndView updateStudent(@ModelAttribute Student s) {
		ModelAndView mv = new ModelAndView();

		if (studentDaoImpl.updateStudent(s)) {
			mv.addObject("msg", "Updated Successfully");
			mv.setViewName("updateStudent");
			return mv;

		} else {
			mv.addObject("msg", " failed Updated");
			mv.setViewName("updateStudent");
			return mv;

		}

	}

	@RequestMapping(value = "/updateStudent")
	public String uodateStudentPage() {
		return "updateStudent";

	}
	

}
