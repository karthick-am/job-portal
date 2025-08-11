<%@page import="jobportal.DTO.Recruiter"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Create Job</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-LN+7fdVzj6u52u30Kp6M/trliBMCMKTyK833zpbD+pXdCLuTusPj697FH4R/5mcr" crossorigin="anonymous">
<style type="text/css">
#rsmain{
margin-left: 400px;
margin-top: 50px;
padding: 30px;
background-color: #e1dbdb;
border: 2px solid black;
border-radius: 20px;
height: auto;
}

#rsbutton{
background-color: #050548;
border-radius: 5px;
width: 120px;
height: 50px;
color: white;
}
body{
background-color: grey;
}
</style>
</head>
<body>



<div class="col-md-5" id="rsmain">
<div class="row col-md-12">
<div class="col-md-5">
<%HttpSession sess = request.getSession();
Recruiter recruiter = (Recruiter)sess.getAttribute("sessiondata");%>
<%if(recruiter!=null){ %>
<h2 style="align-content: center;"><%=recruiter.getOrganizationName() %></h2><br>
<%} %>
</div>
<div class="col-md-7">
<h2 style="align-content: center;">Create Job</h2><br></div>
</div>
<form action="createjob" method="post">
<div class="row col-md-12">
	<div class="col-md-7">
	<label>Designation</label>
	</div>
	<div class="col-md-5">
	<input type="text" name="designation" required>
	</div>
</div><br>

<div class="row col-md-12">
<div class="col-md-7">
	<label>Salary</label>
	</div>
	<div class="col-md-5">
	<input type="number" name="salary" required>
	</div>
</div><br>

<div class="row col-md-12">
<div class="col-md-7">
	<label>Experience</label>
	</div>
	<div class="col-md-5">
	<input type="text" name="experience" required>
	</div>
</div><br>

<div class="row col-md-12">
<div class="col-md-7">
	<label>Location</label>
	</div>
	<div class="col-md-5">
	<input type="text" name="location" required>
	</div>
</div><br>

<div class="row col-md-12">
<div class="col-md-7">
	<label>Skill</label>
	</div>
	<div class="col-md-5">
	<input type="text" name="skill" required>
	</div>
</div><br>
<div class="row col-md-12">
<div class="col-md-8">
	</div>
	<div class="col-md-4">
	<input type="submit" value="Create Job" id="rsbutton">
	</div>
</div>
</form>

</div>
</body>
</html>