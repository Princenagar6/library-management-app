<!DOCTYPE html>
<%@page import="com.prince.pojo.IssueBook"%>
<%@page import="java.util.List"%>
<%@page import="java.util.ArrayList"%>
<%@page import="com.prince.pojo.Student"%>
<html>
<head>
<title>Student Home</title>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<%@include file="bootstrap.jsp"%>
<link rel="stylesheet" href="https://www.w3schools.com/w3css/4/w3.css">
<link rel="stylesheet"
	href="https://www.w3schools.com/lib/w3-theme-black.css">
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.3.0/css/font-awesome.min.css">
</head>
<body>

	

	<!-- Header -->
	<header class="w3-container w3-theme w3-padding" id="myHeader">
		<i onclick="w3_open()" class="fa fa-bars w3-xlarge w3-button w3-theme"></i>
		<div class="w3-center">
			<h4>WELCOME STUDENT HOME PAGE....</h4>
			<%
			Student s = (Student) request.getAttribute("user");
			%>
			<h1 class="w3-xxxlarge w3-animate-bottom"
				style="text-transform: uppercase"><%=s.getName()%></h1>
				<br>
				<br>
				<br>
				<br>
				
			
		</div>
	</header>

	<!-- Modal -->
	

	<div class="jumbotron text-center">
		<h1>Student Detail</h1>
		<br><br><br><br>
		<table class="table table-striped table-hover  table-bordered">
			<tr>
				<th>Student Id</th>
				<th>Name</th>
				<th>Branch</th>

			</tr>
			<tr>
				<th><%=s.getRoll()%></th>
				<th><%=s.getName()%></th>
				<th><%=s.getBranch()%></th>

			</tr>


		</table>
	</div>

	<div class="jumbotron text-center">
		<h1>List OF Issue Book</h1>
		<br><br><br><br>
		<%
		List<IssueBook> s2 = (ArrayList) request.getAttribute("issueBook");
		if (s != null) {
		%><table class="table table-striped table-hover  table-bordered">
			<tr>

				<th>Issue Id</th>
				<th>Book Id</th>
				<th>Issue Date</th>


			</tr>
			<%
			for (int i = 0; i < s2.size(); i++) {
				IssueBook s1 = s2.get(i);
				if (s1.getStudentId() == s.getRoll() && s1.getReturndate() == null) {
			%>

			<tr>

				<th><%=s1.getIssueId()%></th>
				<th><%=s1.getBookId()%></th>
				<th><%=s1.getIssuedate()%></th>


			</tr>
			<%
			}
			}
			%>

		</table>

		<%
		} else {
		String msg = (String) request.getAttribute("msg");
		if (msg != null) {
		%>
		<h3 class="font-weight-bold text-danger  "><%=msg%></h3>

		<%
		}
		}
		%>
	</div>

<div class="jumbotron text-center">
		<h1>List OF Return Book</h1>
		<br><br><br><br>
		<%
		List<IssueBook> s3 = (ArrayList) request.getAttribute("issueBook");
		if (s != null) {
		%><table class="table table-striped table-hover  table-bordered">
			<tr>

				<th>Issue Id</th>
				<th>Book Id</th>
				<th>Issue Date</th>
				<th>Return Date</th>
				


			</tr>
			<%
			for (int i = 0; i < s3.size(); i++) {
				IssueBook s1 = s3.get(i);
				if (s1.getStudentId() == s.getRoll() && s1.getReturndate()!= null) {
			%>

			<tr>

				<th><%=s1.getIssueId()%></th>
				<th><%=s1.getBookId()%></th>
				<th><%=s1.getIssuedate()%></th>
				<th><%=s1.getReturndate()%></th>
				


			</tr>
			<%
			}
			}
			%>

		</table>

		<%
		} else {
		String msg = (String) request.getAttribute("msg");
		if (msg != null) {
		%>
		<h3 class="font-weight-bold text-danger  "><%=msg%></h3>

		<%
		}
		}
		%>
	</div>





	<!-- Footer -->
	

	<!-- Script for Sidebar, Tabs, Accordions, Progress bars and slideshows -->
	<script>
		// Side navigation
		function w3_open() {
			var x = document.getElementById("mySidebar");
			x.style.width = "100%";
			x.style.fontSize = "40px";
			x.style.paddingTop = "10%";
			x.style.display = "block";
		}
		function w3_close() {
			document.getElementById("mySidebar").style.display = "none";
		}

		// Tabs
		function openCity(evt, cityName) {
			var i;
			var x = document.getElementsByClassName("city");
			for (i = 0; i < x.length; i++) {
				x[i].style.display = "none";
			}
			var activebtn = document.getElementsByClassName("testbtn");
			for (i = 0; i < x.length; i++) {
				activebtn[i].className = activebtn[i].className.replace(
						" w3-dark-grey", "");
			}
			document.getElementById(cityName).style.display = "block";
			evt.currentTarget.className += " w3-dark-grey";
		}

		var mybtn = document.getElementsByClassName("testbtn")[0];
		mybtn.click();

		// Accordions
		function myAccFunc(id) {
			var x = document.getElementById(id);
			if (x.className.indexOf("w3-show") == -1) {
				x.className += " w3-show";
			} else {
				x.className = x.className.replace(" w3-show", "");
			}
		}

		// Slideshows
		var slideIndex = 1;

		function plusDivs(n) {
			slideIndex = slideIndex + n;
			showDivs(slideIndex);
		}

		function showDivs(n) {
			var x = document.getElementsByClassName("mySlides");
			if (n > x.length) {
				slideIndex = 1
			}
			if (n < 1) {
				slideIndex = x.length
			}
			;
			for (i = 0; i < x.length; i++) {
				x[i].style.display = "none";
			}
			x[slideIndex - 1].style.display = "block";
		}

		showDivs(1);

		// Progress Bars
		function move() {
			var elem = document.getElementById("myBar");
			var width = 5;
			var id = setInterval(frame, 10);
			function frame() {
				if (width == 100) {
					clearInterval(id);
				} else {
					width++;
					elem.style.width = width + '%';
					elem.innerHTML = width * 1 + '%';
				}
			}
		}
	</script>

</body>
</html>
