<%@page import="jobportal.DTO.Recruiter"%>
<%@page import="jobportal.DTO.Job"%>
<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Recruiter Home</title>
<style>
    .job-grid-container {
        display: grid;
        grid-template-columns: repeat(6, 1fr); /* 6 columns */
        gap: 10px;
        padding: 10px;
        border: 2px solid #000;
        background-color: #f9f9f9;
    }

    .job-grid-header {
        font-weight: bold;
        background-color: #ccc;
        padding: 8px;
        text-align: center;
        border-bottom: 1px solid #999;
    }

    .job-grid-item {
        padding: 8px;
        background-color: #fff;
        border: 1px solid #ddd;
        text-align: center;
    }

    .create-job-link {
        display: inline-block;
        margin: 20px;
        font-weight: bold;
        text-decoration: none;
        background-color: #28a745;
        color: white;
        padding: 10px 15px;
        border-radius: 5px;
    }

    .create-job-link:hover {
        background-color: #218838;
    }
    .job-grid {
        display: grid;
        grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
        gap: 20px;
        padding: 20px;
    }

    .job-card {
        background-color: white;
        border: 1px solid #ccc;
        border-radius: 8px;
        box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        padding: 16px;
        transition: transform 0.2s ease;
    }

    .job-card:hover {
        transform: translateY(-5px);
    }

    .job-title {
        font-size: 18px;
        font-weight: bold;
        margin-bottom: 10px;
        color: #333;
    }

    .job-detail {
        margin: 6px 0;
        color: #555;
    }
</style>
</head>
<body>
<%HttpSession sess = request.getSession();
Recruiter recruiter = (Recruiter)sess.getAttribute("sessiondata");%>
<%if(recruiter!=null){ %>
<h2 style="align-content: center;">Welcome <%=recruiter.getOrganizationName() %></h2>
<%} %>
<a href="createJob.jsp" class="create-job-link">Create Job</a>

<%
    List<Job> jobs = (List)request.getAttribute("recruiterJobs");
    if (jobs != null && !jobs.isEmpty()) {
%>
<div class="job-grid">
    <% for (Job job : jobs) { %>
    <div class="job-card">
        <div class="job-title"><%= job.getDesignation() %></div>
        <div class="job-detail"><strong>Id:</strong> <%= job.getId() %></div>
        <div class="job-detail"><strong>Salary:</strong> <%= job.getSalary() %></div>
        <div class="job-detail"><strong>Experience:</strong> <%= job.getExperience() %></div>
        <div class="job-detail"><strong>Location:</strong> <%= job.getLocation() %></div>
        <div class="job-detail"><strong>Skill:</strong> <%= job.getSkill() %></div>
        <a href="editJob.jsp">Edit Job</a> || 
        <a href="deleteJob.jsp">Delete Job</a> || 
        <a href="viewApplication.jsp">View Application</a>
    </div>
    <% } %>
</div>
<% } else { %>
    <p>No Jobs Found</p>
<% } %>
</body>
</html>
