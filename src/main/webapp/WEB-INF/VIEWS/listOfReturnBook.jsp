<%@page import="com.prince.pojo.IssueBook"%>
<%@page import="java.util.ArrayList"%>
<%@page import="com.prince.pojo.Student"%>
<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
<%@include file="bootstrap.jsp"%>
</head>
<body>
<div class="container mt-3">
  <h2>Return Book Table :</h2>
  <p></p> 

	<%
    	List<IssueBook> s = (ArrayList)request.getAttribute("issueBookList");
    	if(s!=null){
    		%><table  class="table table-striped table-hover  table-bordered">
    		<tr>
    			<th>Issue Id</th>
    			<th>Book Id</th>
    			<th>Student Id</th>
    			<th>Issue Date</th>
    			<th>Return Date</th>
    			
    		
    		</tr>
    		<% for(int i=0;i<s.size();i++)
    		{
    			IssueBook s1 = s.get(i);
    			if(s1.getReturndate()!=null){
    			%>
    		
    		<tr>
    		<th><%=s1.getIssueId() %></th>
    		<th><%=s1.getBookId()%></th>
    		<th><%=s1.getStudentId() %></th>
    		<th><%=s1.getIssuedate() %></th>
    		<th><%=s1.getReturndate() %></th>
    		
    		</tr>
    		<% 
    		}
    		}
    		%>
    		
    		</table>
				
				<%		
    	}else{
    		String msg = (String)request.getAttribute("msg");
    		if(msg!=null){
    			%>
				<h3 class="font-weight-bold text-danger  "><%=msg %></h3>

				<%
    		}
    	}
    %>
</div>
</body>
</html>