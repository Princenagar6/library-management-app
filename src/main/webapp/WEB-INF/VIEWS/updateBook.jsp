<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<html>
<head>
<%@include file="bootstrap.jsp"%>

<style>
body {
  background-image: url("images/regbg.jpg");
  background-repeat: no-repeat;
  background-size: cover;
}
#login{
	background-color:black;
	height: auto;
	width: 400px;

}

</style>

</head>

<body>

<div class="container">
  <div class="row h-100 d-flex align-items-center justify-content-center">
    <div class="col-sm-6">
    <h1 class="font-weight-bold text-white  " >Welcome to the  Library System</h1>
    <p class="text-white">Update Book to Continue...</p>
    </div>
    <div class="col-sm-6">
      <div class="h-100 d-flex align-items-center justify-content-center " >
      	<div  id="login" class="bg-dark border border-5 rounded">
      	<h3 class="bg-light text-dark p-2 text-center font-weight-bold">Update Book</h3>
      	 <form action="updBook" method="POST"  class="p-2" >
      	 <div class="form-group">
               <input name="id"type="number" class="form-control" placeholder="Enter Book Id" required="required"/>
            </div>
            
            <div class="form-group">
               <input name="name"type="text" class="form-control" placeholder="Enter Book Name" required="required"/>
            </div>
            <div class="form-group">
               <input type="text" name="author"  class="form-control" placeholder="Enter author name" required="required"/>
            </div>
            
            <div class="form-group">
            <select name="available" class="form-control" placeholder = "Select Role">
             <option >Available</option>
            <option value="yes">yes</option>
            <option value="No">No</option>
            </select>
            </div>
            <div class="form-group">
              <input   type="submit" class="form-control" value="Update Book"/>
            
               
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
          </form>
      	
      	
      	</div>
      
      </div>
    </div>
   
  </div>
</div>





</body>
</html>
