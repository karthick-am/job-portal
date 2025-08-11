<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Recruiter Signup</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-LN+7fdVzj6u52u30Kp6M/trliBMCMKTyK833zpbD+pXdCLuTusPj697FH4R/5mcr" crossorigin="anonymous">
<style type="text/css">
#rsmain{
margin-left: 700px;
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
background: rgba(0,0,0,0.5) url("job-background.jpg");
background-repeat: no-repeat;
background-size: cover;
}
</style>
</head>
<body>
<div class="col-md-5" id="rsmain">
<div class="row col-md-12">
<div class="col-md-5">
<img alt="" src="logo.png" style="width: 150px;height: 50px">
</div>
<div class="col-md-7">
<h2 style="align-content: center;">Recruiter Signup</h2><br>
</div>
</div>
<form action="signuprecruiter" method="post">
<div class="row col-md-12">
	<div class="col-md-7">
	<label>Organization Name</label>
	</div>
	<div class="col-md-5">
	<input type="text" name="organizationName" required>
	</div>
</div><br>

<div class="row col-md-12">
<div class="col-md-7">
	<label>Organization About</label>
	</div>
	<div class="col-md-5">
	<textarea rows="3" cols="" name="organizationAbout" required></textarea>
	</div>
</div><br>

<div class="row col-md-12">
<div class="col-md-7">
	<label>Organization Website</label>
	</div>
	<div class="col-md-5">
	<input type="text" name="organizationWebsite" required>
	</div>
</div><br>

<div class="row col-md-12">
<div class="col-md-7">
	<label>Organization Employee Count</label>
	</div>
	<div class="col-md-5">
	<input type="number" name="organizationEmployeeCount" required>
	</div>
</div><br>

<div class="row col-md-12">
<div class="col-md-7">
	<label>Password</label>
	</div>
	<div class="col-md-5">
	<input type="text" name="organizationPassword" required>
	</div>
</div><br>
<div class="row col-md-12">
<div class="col-md-8">
	</div>
	<div class="col-md-4">
	<input type="submit" value="Signup" id="rsbutton">
	</div>
</div><br>
<div class="row col-md-12">
<div class="col-md-8">
Already Registered? <a href="recruiterLogin.jsp">Login</a>
	</div>
</form>
</div>
</body>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js" integrity="sha384-ndDqU0Gzau9qJ1lfW4pNLlhNTkCfHzAVBReH9diLvGRem5+R9g2FzA8ZGN954O5Q" crossorigin="anonymous"></script>
</html>