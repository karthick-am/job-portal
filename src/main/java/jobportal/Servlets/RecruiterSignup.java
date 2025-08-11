package jobportal.Servlets;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import jobportal.DAO.MyDao;
import jobportal.DTO.Recruiter;

@WebServlet("/signuprecruiter")
public class RecruiterSignup extends HttpServlet {
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String orgName = req.getParameter("organizationName");
		String orgAbout = req.getParameter("organizationAbout");
		String orgWebsite = req.getParameter("organizationWebsite");
		int orgEmpCount = Integer.parseInt(req.getParameter("organizationEmployeeCount"));
		String orgPassword = req.getParameter("organizationPassword");
		
		Recruiter recruiter = new Recruiter(orgName, orgPassword, orgAbout, orgWebsite, orgEmpCount, null);
		
		MyDao.recruiterSignup(recruiter);
		
		resp.sendRedirect("recruiterLogin.jsp");
		
	}

}
