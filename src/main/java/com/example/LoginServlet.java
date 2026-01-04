package com.example;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.hibernate.Session;
import org.hibernate.Transaction;

@WebServlet("/Login")
public class LoginServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String email = req.getParameter("email");
		String password = req.getParameter("password");

		Session hibSession = null;
		Transaction tx = null;

		try {
			hibSession = HibernateUtil.getSessionFactory().openSession();
			tx = hibSession.beginTransaction();

			Registration reg = hibSession.createQuery("from Registration where email = :email", Registration.class)
					.setParameter("email", email).uniqueResult();

			tx.commit();

			if (reg == null) {
				resp.sendRedirect("Login.jsp?error=email");
				return;
			}

			if (!reg.getPassword().equals(password)) {
				resp.sendRedirect("Login.jsp?error=password");
				return;
			}

			HttpSession session = req.getSession();
			session.setAttribute("userId", reg.getId());
			session.setAttribute("userName", reg.getFullname());

			resp.sendRedirect("Homepage.jsp");

		} catch (Exception e) {
			if (tx != null)
				tx.rollback();
			e.printStackTrace();
			resp.sendRedirect("Login.jsp?error=server");
		} finally {
			if (hibSession != null)
				hibSession.close();
		}

	}
}
