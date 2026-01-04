package com.example;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.hibernate.Session;

@WebServlet("/Profile")
public class Userprofile extends HttpServlet {

	private static final long serialVersionUID = 1L;

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		HttpSession session = req.getSession(false);

		if (session == null || session.getAttribute("userId") == null) {
			resp.sendRedirect("Login.jsp");
			return;
		}

		int userId = (int) session.getAttribute("userId");

		Session hibSession = null;
		try {
			hibSession = HibernateUtil.getSessionFactory().openSession();

			Registration reg = hibSession.get(Registration.class, userId);

			if (reg == null) {
				resp.sendRedirect("Login.jsp");
				return;
			}

			req.setAttribute("reg", reg);

			req.getRequestDispatcher("Profile.jsp").forward(req, resp);

		} finally {
			if (hibSession != null)
				hibSession.close();
		}
	}
}
