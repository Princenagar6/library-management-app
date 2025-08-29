<%@page import="com.prince.pojo.Book"%>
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

	<%
    	List<Book> b = (ArrayList)request.getAttribute("book");
    	if(b!=null){
    		%><table  class="table table-striped table-hover">
    		<tr>
    			<th>Book Id</th>
    			<th>Name</th>
    			<th>Author</th>
    			<th>Available</th>
    		
    		</tr>
    		<% for(int i=0;i<b.size();i++)
    		{
    			Book b1 = b.get(i);
    			%>
    		
    		<tr>
    		<th><%=b1.getId() %></th>
    		<th><%=b1.getName() %></th>
    		<th><%=b1.getAuthor() %></th>
    		<th><%=b1.isAvailable() %></th>
    		
    		</tr>
    		<% 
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

</body>
</html>