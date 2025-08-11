package jobportal.Servlets;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import jobportal.DAO.MyDao;
import jobportal.DTO.Recruiter;

@WebServlet("/loginrecruiter")
public class RecruiterLogin extends HttpServlet {
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String orgName = req.getParameter("organizationName");
		String orgPassword = req.getParameter("organizationPassword");
		
		Recruiter recruiter = MyDao.recruiterLogin(orgName, orgPassword);
		
		if(recruiter!=null)
		{
			HttpSession session = req.getSession();
			session.setAttribute("sessiondata", recruiter);
			req.setAttribute("recruiterJobs", recruiter.getJobs());
			req.getRequestDispatcher("recruiterHome.jsp").forward(req, resp);
		}
		else
		{
			req.setAttribute("message", "Invalid Credentials");
			req.getRequestDispatcher("recruiterLogin.jsp").forward(req, resp);
		}
	}
		


}
