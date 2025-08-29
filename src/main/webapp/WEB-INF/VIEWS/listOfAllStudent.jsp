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
  <h2>Student Table :</h2>
  <p></p> 

	<%
    	List<Student> s = (ArrayList)request.getAttribute("student");
    	if(s!=null){
    		%><table  class="table table-striped table-hover  table-bordered">
    		<tr>
    			<th>Student Id</th>
    			<th>Name</th>
    			<th>Branch</th>
    		
    		</tr>
    		<% for(int i=0;i<s.size();i++)
    		{
    			Student s1 = s.get(i);
    			%>
    		
    		<tr>
    		<th><%=s1.getRoll() %></th>
    		<th><%=s1.getName() %></th>
    		<th><%=s1.getBranch() %></th>
    		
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
</div>
</body>
</html>