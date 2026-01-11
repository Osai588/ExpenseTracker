package com.example;

import java.io.IOException;
import java.time.LocalDate;
import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.hibernate.Session;

@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		HttpSession httpSession = req.getSession(false);
		if (httpSession == null || httpSession.getAttribute("userId") == null) {
			resp.sendRedirect("Login.jsp");
			return;
		}

		int userId = (int) httpSession.getAttribute("userId");

		double totalIncome = 0;
		double totalExpense = 0;

		Map<String, Double> incomeByCategory = new HashMap<>();
		Map<String, Double> expenseByCategory = new HashMap<>();

		LocalDate now = LocalDate.now();
		LocalDate startOfMonth = now.withDayOfMonth(1);
		LocalDate startOfNextMonth = startOfMonth.plusMonths(1);

		Date startDate = java.sql.Date.valueOf(startOfMonth);
		Date endDate = java.sql.Date.valueOf(startOfNextMonth);

		Session session = null;

		try {
			session = HibernateUtil.getSessionFactory().openSession();

			List<Addtransaction> list = session
					.createQuery("FROM Addtransaction t " + "WHERE t.userId = :uid " + "AND t.date >= :start "
							+ "AND t.date < :end", Addtransaction.class)
					.setParameter("uid", userId).setParameter("start", startDate).setParameter("end", endDate).list();

			for (Addtransaction t : list) {

				String category = t.getCategory();
				double amount = t.getAmount();

				if ("INCOME".equalsIgnoreCase(t.getType())) {
					totalIncome += amount;

					double old = incomeByCategory.getOrDefault(category, 0.0);
					incomeByCategory.put(category, old + amount);
				} else if ("EXPENSE".equalsIgnoreCase(t.getType())) {
					totalExpense += amount;

					double old = expenseByCategory.getOrDefault(category, 0.0);
					expenseByCategory.put(category, old + amount);
				}
			}

		} finally {
			if (session != null)
				session.close();
		}

		double balance = totalIncome - totalExpense;

		req.setAttribute("totalIncome", totalIncome);
		req.setAttribute("totalExpense", totalExpense);
		req.setAttribute("balance", balance);
		req.setAttribute("incomeByCategory", incomeByCategory);
		req.setAttribute("expenseByCategory", expenseByCategory);

		req.getRequestDispatcher("Dashboard.jsp").forward(req, resp);
	}
}
