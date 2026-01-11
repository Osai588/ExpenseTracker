package com.example;

import java.io.IOException;
import java.util.Date;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.hibernate.Session;
import org.hibernate.Transaction;

@WebServlet("/addtransaction")
public class Addtransactionservlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		HttpSession httpSession = req.getSession(false);
		if (httpSession == null || httpSession.getAttribute("userId") == null) {
			resp.sendRedirect("Login.jsp");
			return;
		}

		int userId = (int) httpSession.getAttribute("userId");

		String type = req.getParameter("type");
		String category = req.getParameter("category").trim();
		category = category.substring(0, 1).toUpperCase() + category.substring(1).toLowerCase();

		Double amount = Double.parseDouble(req.getParameter("amount"));
		String description = req.getParameter("description");
		Date date = java.sql.Date.valueOf(req.getParameter("date"));

		Session session = null;
		Transaction tx = null;

		try {
			session = HibernateUtil.getSessionFactory().openSession();
			tx = session.beginTransaction();

			Addtransaction add = new Addtransaction();
			add.setType(type);
			add.setCategory(category);
			add.setAmount(amount);
			add.setDescription(description);
			add.setDate(date);

			add.setUserId(userId);

			session.persist(add);
			tx.commit();

			resp.sendRedirect("Addtransaction.jsp");

		} catch (Exception e) {
			if (tx != null)
				tx.rollback();
			e.printStackTrace();
		} finally {
			if (session != null)
				session.close();
		}
	}
}
