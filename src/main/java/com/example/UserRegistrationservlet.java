package com.example;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.hibernate.Session;

import org.hibernate.Transaction;

@WebServlet("/register")
public class UserRegistrationservlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		String fullname = req.getParameter("fullname");
		String email = req.getParameter("email");
		String password = req.getParameter("password");
		String mobilenumber = req.getParameter("mobilenumber");
		if (mobilenumber == null || !mobilenumber.matches("^[0-9]{10}$")) {

			req.setAttribute("errorMessage", "Mobile number must be exactly 10 digits");

			req.getRequestDispatcher("Registration.jsp").forward(req, resp);

			return;
		}

		Session session = null;
		Transaction Tx = null;
		try {
			session = HibernateUtil.getSessionFactory().openSession();
			Tx = session.beginTransaction();
			Registration reg = new Registration();
			reg.setFullname(fullname);
			reg.setEmail(email);
			reg.setPassword(password);
			reg.setMobilenumber(mobilenumber);
			session.persist(reg);
			Tx.commit();
			resp.sendRedirect("Login.jsp");
		} catch (org.hibernate.exception.ConstraintViolationException e) {

			if (Tx != null)
				Tx.rollback();

			req.setAttribute("errorMessage", "Email already exists");

			req.getRequestDispatcher("Registration.jsp").forward(req, resp);

			return;
		}

		catch (Exception e) {
			if (Tx != null)
				Tx.rollback();
			e.printStackTrace();
		} finally {
			if (session != null)
				session.close();
		}
	}
}
