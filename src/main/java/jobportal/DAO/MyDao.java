package jobportal.DAO;

import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;
import javax.persistence.EntityTransaction;
import javax.persistence.Persistence;
import javax.persistence.Query;

import jobportal.DTO.Applicant;
import jobportal.DTO.Application;
import jobportal.DTO.Job;
import jobportal.DTO.Recruiter;

public class MyDao {

	static EntityManagerFactory emf = Persistence.createEntityManagerFactory("abc");
	static EntityManager em = emf.createEntityManager();
	static EntityTransaction et = em.getTransaction();
	
	public static void recruiterSignup(Recruiter recruiter)
	{
		et.begin();
		em.persist(recruiter);
		et.commit();
	}
	
	public static Recruiter recruiterLogin(String orgName,String orgPassword)
	{
		Query query = em.createQuery("SELECT re FROM Recruiter re WHERE re.organizationName = ?1");
		query.setParameter(1, orgName);
		Recruiter dbRecruiter = (Recruiter) query.getSingleResult();
		if(dbRecruiter!=null && dbRecruiter.getOrganizationPassword().equals(orgPassword))
		{
			return dbRecruiter;
		}
		return null;
	}
	
	public static void createJob(int recruiterId,Job job)
	{
		Recruiter recruiter = em.find(Recruiter.class, recruiterId);
		if(recruiter.getJobs()==null)
		{
			List<Job> jobs = new ArrayList<Job>();
			jobs.add(job);
		}
		else
		{
			recruiter.getJobs().add(job);
		}
		
		et.begin();
		em.merge(recruiter);
		et.commit();
	}
	
	public static List<Job> findJobsByRecruiterId(int recruiterId)
	{
		List<Job> jobs = em.find(Recruiter.class, recruiterId).getJobs();
		return jobs;
	}
	
	public static Job findJobByJobId(int jobId)
	{
		return em.find(Job.class, jobId);
	}
	
	public static void updateJob(Job job)
	{
		et.begin();
		em.merge(job);
		et.commit();
	}
	
	public static void applicantSignup(Applicant applicant)
	{
		et.begin();
		em.persist(applicant);
		et.commit();
	}
	
	public static Applicant applicantLogin(String email,String password)
	{
		Query query = em.createQuery("SELECT ap FROM Applicant ap WHERE ap.email = ?1");
		query.setParameter(1, email);
		Applicant applicant = (Applicant) query.getSingleResult();
		if(applicant!=null && applicant.getPassword().equals(password))
		{
			return applicant;
		}
		return null;
	}
	
	public static void applicantJobApply(int applicantId,int jobId)
	{
		Applicant applicant = em.find(Applicant.class, applicantId);
		Job job = em.find(Job.class, jobId);
		LocalDate date = LocalDate.now();
		String stringDate = String.valueOf(date);
		
		Application application = new Application(applicantId, "pending", stringDate, job.getDesignation(), job.getSalary(), job.getExperience(), job.getLocation(), job.getSkill());
		
		applicant.getApplications().add(application);
		job.getApplications().add(application);
		et.begin();
		em.merge(applicant);
		em.merge(job);
		et.commit();
	}
	
	public static List<Application> applicantViewApplications(int applicantId)
	{
//		Query query = em.createQuery("SELECT ap FROM Application WHERE applicantId = ?");
//		query.setParameter(1, applicantId);
//		List<Application> application = query.getResultList();
//		return application;
		
		return em.find(Applicant.class, applicantId).getApplications();
	}
	
	public static List<Application> reccruiterViewJobApplication(int jobId)
	{
//		Query query = em.createQuery("SELECT ap FROM Application WHERE jobId = ?");
//		query.setParameter(1, jobId);
//		List<Application> application = query.getResultList();
//		return application;
		
		return em.find(Job.class, jobId).getApplications();
	}
}
