package com.example;

import java.io.IOException;
import java.time.LocalDate;
import java.util.Date;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.hibernate.Session;

@WebServlet("/transactions")
public class Viewtransactions extends HttpServlet {

	private static final long serialVersionUID = 1L;

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		// 🔒 session check
		HttpSession httpSession = req.getSession(false);
		if (httpSession == null || httpSession.getAttribute("userId") == null) {
			resp.sendRedirect("Login.jsp");
			return;
		}

		int userId = (int) httpSession.getAttribute("userId");

	
		String monthParam = req.getParameter("month");
		String yearParam = req.getParameter("year");

		LocalDate now = LocalDate.now();

		int month = (monthParam != null) ? Integer.parseInt(monthParam) : now.getMonthValue();

		int year = (yearParam != null) ? Integer.parseInt(yearParam) : now.getYear();


		LocalDate startLocal = LocalDate.of(year, month, 1);
		LocalDate endLocal = startLocal.plusMonths(1);

		Date startDate = java.sql.Date.valueOf(startLocal);
		Date endDate = java.sql.Date.valueOf(endLocal);

		Session session = null;
		try {
			session = HibernateUtil.getSessionFactory().openSession();

			List<Addtransaction> transactions = session
					.createQuery("FROM Addtransaction t " + "WHERE t.userId = :userId " + "AND t.date >= :start "
							+ "AND t.date < :end", Addtransaction.class)
					.setParameter("userId", userId).setParameter("start", startDate).setParameter("end", endDate)
					.list();

			req.setAttribute("transactions", transactions);
			req.setAttribute("selectedMonth", month);
			req.setAttribute("selectedYear", year);

			req.getRequestDispatcher("Viewtransactions.jsp").forward(req, resp);

		} finally {
			if (session != null)
				session.close();
		}
	}
}
