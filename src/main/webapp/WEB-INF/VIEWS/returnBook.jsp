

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
    			<th>Return Date</th>
    		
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
    		<th><%=b1.getReturndate()%></th>
    		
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
						<h3 class="bg-light text-dark p-2 text-center font-weight-bold">Return
							Book</h3>
						<form action="rebook" method="POST" class="p-2">
							<div class="form-group">
							<input name="issueId" type="number" class="form-control"
									placeholder="Enter Issue Id" required="required" />
							
							</div>

							<div class="form-group">
							<input name="studentId" type="number" class="form-control"
									placeholder="Enter Student Id" required="required" />
							
							</div>
									

							<div class="form-group">
								<input name="bookId" type="number" class="form-control"
									placeholder="Enter Enter Book Id"  required="required"/>

							</div>
							<div class="form-group">
								<input name="returndate" type="date" class="form-control"
									placeholder="Enter Date"  required="required"/>
							</div>
							

							<div class="form-group">
								<button type="submit" class="text-white btn btn btn-secondary"
									style="width: 100%;">Return Book</button>
							</div>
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
