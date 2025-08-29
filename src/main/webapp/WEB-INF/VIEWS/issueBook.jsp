

<%@page import="com.prince.pojo.IssueBook"%>
<%@page import="com.prince.pojo.Book"%>
<%@page import="java.util.ArrayList"%>
<%@page import="com.prince.pojo.Student"%>
<%@page import="java.util.List"%>
<html>
<head>
<%@include file="bootstrap.jsp"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>

<style>
body {
	background-image: url("images/login.jpg");
	background-repeat: no-repeat;
	background-size: cover;
}

#login {
	background-color: black;
	height: auto;
	width: 400px;
}
</style>

</head>


<body>

	<div class="container">
		<div
			class="row h-100 d-flex align-items-center justify-content-center">
			<div class="col-sm-6 h-100">
				<%
    	List<IssueBook> ib = (ArrayList)request.getAttribute("issueBookList");
    	if(ib!=null){
    		%><table  class="table table-dark table-sm">
    		<tr>
    			<th>Issue Id</th>
    			<th>Book Id</th>
    			<th>Student Id</th>
    			<th>Issue Date</th>
    			
    		
    		</tr>
    		<% for(int i=0;i<ib.size();i++)
    		{
    			IssueBook b1 = ib.get(i);
    			%>
    		
    		<tr>
    		<th><%=b1.getIssueId() %></th>
    		<th><%=b1.getBookId() %></th>
    		<th><%=b1.getStudentId() %></th>
    		<th><%=b1.getIssuedate()%></th>
    		
    		
    		</tr>
    		<% 
    		}
    		
    		%>
    		
    		</table>
				
				<%		
    	}
    %>

			</div>
			<div class="col-sm-6">
				<div class="h-100 d-flex align-items-center justify-content-center ">
					<div id="login" class="bg-dark border border-5 rounded">
						<h3 class="bg-light text-dark p-2 text-center font-weight-bold">Issue
							Book</h3>
						<form action="issuebook" method="POST" class="p-2">


							<div class="form-group">
								<select name="bookId" class="form-control"
									placeholder="Select Role" required="required">
									<option>Select book list</option>

									<%
									List<Book> lst = (ArrayList) request.getAttribute("booklist");
									if (lst != null && !lst.isEmpty()) {
										for (int i = 0; i < lst.size(); i++) {
											Book b = lst.get(i);
											if (b.isAvailable()) {
										// Process the book (display book details, etc.)
									%>

									<option value="<%=b.getId()%>"><%=b.getId()%>
										<%=b.getName()%></option>

									<%
									}
									}
									}
									%>
								</select>
							</div>



							<div class="form-group">
								<select name="studentId" class="form-control" placeholder="" required="required">
									<option>Select student list</option>

									<%
									List<Student> lst1 = (ArrayList) request.getAttribute("studentlist");
									if (lst1 != null) {
										for (int i = 0; i < lst1.size(); i++) {
											Student s = lst1.get(i);
									%>

									<option value="<%=s.getRoll()%>"><%=s.getRoll()%>
										<%=s.getName()%></option>

									<%
									}
									}
									%>
								</select>


							</div>
							<div class="form-group">
								<input name="issueDate" type="date" class="form-control"
									placeholder="Enter Date"  required="required"/>
							</div>

							<div class="form-group">
								<button type="submit" class="text-white btn btn btn-secondary"
									style="width: 100%;">Issue Book</button>
							</div>
							  <p class="text-center text-primary" style="cursor:pointer;"><a href="adminhome">Home Page</a></p>
							
							<%String msg = (String)request.getAttribute("msg"); %>
							<%
							if (msg != null) {
							%>
							<p class="text-center text-danger" style="cursor: pointer;"><%=msg%></p>
							<%
							}
							%>
						
					</div>







					</form>



				</div>

			</div>
		</div>

	</div>
	</div>





</body>
</html>
