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
<% String msg = (String)request.getAttribute("msg"); %>

<div class="container">
  <div class="row h-100 d-flex align-items-center justify-content-center">
    
    <div class="col-sm-6">
      <div class="h-100 d-flex align-items-center justify-content-center " >
      	<div  id="login" class="bg-dark border border-5 rounded">
      	<h3 class="bg-light text-dark p-2 text-center font-weight-bold">Update Student</h3>
      	 <form action="updStudent" method="POST"  class="p-2" >
      	 	<div class="form-group">
               <input name="roll"type="number" class="form-control" placeholder="Enter Student Roll"
               />
            </div>
            
            <div class="form-group">
               <input name="name"type="text" class="form-control" placeholder="Enter Student Name"/>
            </div>
            <div class="form-group">
               <input type="text" name="branch"  class="form-control" placeholder="Enter Student Branch"/>
            </div>
            
            <div class="form-group">
               <input name="password"  type="password" class="form-control" placeholder="Enter password"/>
            </div>
            <div class="form-group">
              <input   type="submit" class="form-control" value="Submit"/>
            
               
            </div>
            <p class="text-center text-primary" style="cursor:pointer;"><a href="adminhome">Home Page</a></p>
         	<%if(msg!= null){
         		%>
         		<p class="text-center text-danger"  style="cursor:pointer;"><%=msg %></p>
         	<%} %>
         
          </form>
      	
      	
      	</div>
      
      </div>
    </div>
   
  </div>
</div>





</body>
</html>
