

<%@page import="com.prince.pojo.Student"%>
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
			<div class="col-sm-6">
				<h1 class="font-weight-bold text-white  ">Student Detail :</h1>

				<%
    	Student s = (Student)request.getAttribute("student");
    	if(s!=null){
    		%><table  class="table table-dark table-sm">
    		<tr>
    			<th>Student Id</th>
    			<th>Name</th>
    			<th>Branch</th>
    		
    		</tr>
    		<tr>
    		<th><%=s.getRoll() %></th>
    		<th><%=s.getName() %></th>
    		<th><%=s.getBranch() %></th>
    		
    		</tr>
    		
    		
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
			<div class="col-sm-6">
				<div class="h-100 d-flex align-items-center justify-content-center ">
					<div id="login" class="bg-dark border border-5 rounded">
						<h3 class="bg-light text-dark p-2 text-center font-weight-bold">Search
							Here</h3>
						<form action="searchStudent" method="POST" class="p-2">
							<div class="form-group">
								<input name="roll" type="text" class="form-control"
									placeholder="Enter Rollno id" />
							</div>


							<div class="form-group">
								<button type="submit" class="text-white btn btn btn-secondary"
									style="width: 100%;">serach</button>
							</div>
							 <p class="text-center text-primary" style="cursor:pointer;"><a href="adminhome">Home Page</a></p>



						</form>



					</div>

				</div>
			</div>

		</div>
	</div>





</body>
</html>
