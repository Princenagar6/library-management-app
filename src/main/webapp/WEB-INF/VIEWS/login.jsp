

<html>
<head>
<%@include file="bootstrap.jsp"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<style>
body {
  background-image: url("images/login.jpg");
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
<%String msg = (String)request.getAttribute("msg"); %>

<body>

<div class="container">
  <div class="row h-100 d-flex align-items-center justify-content-center">
    <div class="col-sm-6">
    <h1 class="font-weight-bold text-white  " >Welcome to the  Library System</h1>
    <p class="text-white">Login to Continue...</p>
    </div>
    <div class="col-sm-6">
      <div class="h-100 d-flex align-items-center justify-content-center " >
      	<div  id="login" class="bg-dark border border-5 rounded">
      	<h3 class="bg-light text-dark p-2 text-center font-weight-bold">Login Here</h3>
      	 <form action="checkUser" method="POST" class="p-2">
            <div class="form-group">
               <input name="roll" type="text" class="form-control" placeholder="Enter Rollno id"/>
            </div>
            <div class="form-group">
               <input name="password" type="password" class="form-control" placeholder="Enter password"/>
            </div>
            <div class="form-group">
            <select name="role" class="form-control" placeholder = "Select Role">
             <option >Select Role</option>
            <option value="admin">Admin</option>
            <option value="student">Student</option>
            </select>
            </div>
            
            <div class="form-group">
               <button type="submit" class="text-white btn btn btn-secondary" style="width:100%;">Login</button>
            </div>
            <p class="text-center text-primary" style="cursor:pointer;"><a href="reg">Register new student ?</a></p>
           <%if(msg!=null){ %>
            <p class="text-center text-danger" style="cursor:pointer;"><%=msg %></p>
            <%} %>
             </div>
            


             
             
            
          
          </form>
         
      	
      	
      	</div>
      
      </div>
    </div>
   
  </div>
</div>





</body>
</html>
