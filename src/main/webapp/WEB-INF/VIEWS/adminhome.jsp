<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
<%@include file="bootstrap.jsp"%>
<style>
body {
	background-image: url("images/bglogin5.jpg");
	background-repeat: no-repeat;
	background-size: cover;
}

</style>
</head>
<body>
	<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
		<div class="container-fluid">


			<a class="navbar-brand" href="#"> <img src="images/reg.png"
				alt="" width="40" height="28">
			</a> <a class="navbar-brand" href="#">LIBRARY</a>
			<button class="navbar-toggler" type="button"
				data-bs-toggle="collapse" data-bs-target="#navbarSupportedContent"
				aria-controls="navbarSupportedContent" aria-expanded="false"
				aria-label="Toggle navigation">
				<span class="navbar-toggler-icon"></span>
			</button>
			<div class="collapse navbar-collapse" id="navbarSupportedContent">
				<ul class="navbar-nav me-auto mb-2 mb-lg-0">
					<li class="nav-item"><a class="nav-link active"
						aria-current="page" href="#">Home</a></li>
					<li class="nav-item"><a class="nav-link" href="#">Link</a></li>

				</ul>

			</div>
		</div>
	</nav>


	<div class="jumbotron text-center">
		<h1>Welcome Admin Home Page</h1>
		<p>Library Management System</p>
	</div>

	<div class="container ">
		<div class="row m-500">
			<div class="jumbotron  col-sm-4 m-50" >
				<h3>STUDENT</h3>
				<p>Student Detail</p>
				<img src="images/student.png"
				alt="" width="150" height="150">
				<div class="dropdown">
					<button class="btn btn-primary dropdown-toggle" type="button"
						data-toggle="dropdown">
						Manage Student <span class="caret"></span>
					</button>
					<ul class="dropdown-menu">
						<li><a class="dropdown-item " href="reg">Add Student</a></li>
						<li><hr class="dropdown-divider"></li>
						<li><a class="dropdown-item" data-toggle="modal"
							data-target="#myModal" href="ds">Delete Student</a></li>
						<hr class="dropdown-divider"></li>
						<li><a class="dropdown-item " href="updateStudent">Update Student</a></li>
						<li><hr class="dropdown-divider"></li>
						<li><a class="dropdown-item " href="selectStudent">Student
								Detail</a></li>
						<li><hr class="dropdown-divider"></li>
						<li><a class="dropdown-item " href="listOfAllStudent">List
								All Student</a></li>
					</ul>
				</div>

			</div>
			<div class=" jumbotron col-sm-4 ">
				<h3>BOOK</h3>
				<p>BOOK MANAGEMENT SYSTEM</p>
				<img src="images/book.png"
				alt="" width="150" height="150">
				
				<div class="dropdown ">
					<button class="btn btn-primary dropdown-toggle " type="button"
						data-toggle="dropdown">
						Manage Book <span class="caret"></span>
					</button>
					<ul class="dropdown-menu">
						<li><a class="dropdown-item" href="addBookPage">Add Book</a></li>
						
						<li><hr class="dropdown-divider"></li>
						<li><a class="dropdown-item" href="dBook">Delete Book</a></li>
						
						<li><hr class="dropdown-divider"></li>
						<li><a class="dropdown-item" href="updateBook">Update Book</a></li>
						
						<li><hr class="dropdown-divider"></li>
						<li><a class="dropdown-item" href="selectBook">Book
								Detail</a></li>
						<li><hr class="dropdown-divider"></li>
						<li><a class="dropdown-item" href="listAllBook">List All Book</a></li>
					</ul>
				</div>
			</div>

			<div class=" jumbotron col-sm-4">
				<h3>Issue Book</h3>
				<p>Detail......</p>
				<img src="images/issuebook.png"
				alt="" width="150" height="150">

				<div class="dropdown">
					<button class="btn btn-primary dropdown-toggle" type="button"
						data-toggle="dropdown">
						Book <span class="caret"></span>
					</button>
					<ul class="dropdown-menu">
						<li><a class="dropdown-item" href="issuebookpage">Issue Book</a></li>
						<li><hr class="dropdown-divider"></li>
						<li><a class="dropdown-item" href="returnBookPage">Return Book</a></li>
						<li><hr class="dropdown-divider"></li>
						<li><a class="dropdown-item" href="listIssuedBook">List of Issued Book</a></li>
					    <li><hr class="dropdown-divider"></li>
						<li><a class="dropdown-item" href="listreturnBook">List of Return Book</a></li>
					
					</ul>
				</div>
			</div>

		</div>
	</div>



	<div class="jumbotron text-center">
		<h1>Detail................</h1>
		<p></p>
	</div>

	<%
	String msg = (String) request.getAttribute("msg");
	%>

	<!-- student delete Modal content-->
	<div id="myModal" class="modal fade" role="dialog">
		<div class="modal-dialog">

			<!-- Modal content-->
			<div class="modal-content">
				<div class="modal-header">
					<h3>Delete Student</h3>
					<button type="button" class="close" data-dismiss="modal">&times;</button>

				</div>
				<div class="modal-body">


					<div
						class="h-100 d-flex align-items-center justify-content-center ">


						<form action="deleteStudent" method="POST" class="p-2">
							<div class="form-group">
								<input name="roll" type="text" class="form-control"
									placeholder="Enter Rollno id"  required="required"/>
							</div>


							<div class="form-group">
								<button type="submit" class="text-white btn btn btn-secondary"
									style="width: 100%;">Delete Student</button>
							</div>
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
			<div class="modal-footer">
				<button type="button" class="btn btn-default" data-dismiss="modal">Close</button>
			</div>
		</div>

	</div>
	</div>
	
	
	<!-- ------------------------------------------------ -->







</body>
</html>