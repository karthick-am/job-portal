package jobportal.Servlets;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import jobportal.DAO.MyDao;
import jobportal.DTO.Job;
import jobportal.DTO.Recruiter;

@WebServlet("/createjob")
public class CreateJob extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String designation = req.getParameter("designation");
		double salary = Double.parseDouble(req.getParameter("salary"));
		String experience = req.getParameter("experience");
		String location = req.getParameter("location");
		String skill = req.getParameter("skill");
		
		HttpSession session = req.getSession();
		Recruiter recruiter = (Recruiter)session.getAttribute("sessiondata");
		Job job = new Job(designation, salary, experience, location, skill, null);
		
		MyDao.createJob(recruiter.getId(), job);
		
		req.setAttribute("recruiterJobs", recruiter.getJobs());
		req.getRequestDispatcher("recruiterHome.jsp").forward(req, resp);
	}
}
