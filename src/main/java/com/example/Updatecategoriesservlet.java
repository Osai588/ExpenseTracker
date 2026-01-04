package com.example;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.hibernate.Session;
import org.hibernate.Transaction;
@WebServlet("/updatecategories")
public class Updatecategoriesservlet extends HttpServlet{
	private static final long serialVersionUID=1L;
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		int id=Integer.parseInt(req.getParameter("id"));
		String Categoryname=req.getParameter("Categoryname");
		String type=req.getParameter("type");
		 
		Session session=null;
		Transaction tx=null;
		try {
			session=HibernateUtil.getSessionFactory().openSession();
			tx=session.beginTransaction();
			Categories cat=session.get(Categories.class, id);
			cat.setCategoryname(Categoryname);
			cat.setType(type);
			tx.commit();
			resp.sendRedirect("Categories.jsp");
			
			
		} catch (Exception e) {
			if(tx!=null)
				tx.rollback();	
			e.printStackTrace();
		}
		finally {
			if(session !=null)
				session.close();
		}
		
	}

}
