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

@WebServlet("/addCategory")
public class Categoriesservlet extends HttpServlet {
	private static final long serialVersionUID=1L;

    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        if (session == null || session.getAttribute("userId") == null) {
            resp.sendRedirect("Login.jsp");
            return;
        }

        int userId = (int) session.getAttribute("userId");

        String categoryname = req.getParameter("categoryname");
        String type = req.getParameter("type");

        Session hibSession = null;
        Transaction tx = null;

        try {
            hibSession = HibernateUtil.getSessionFactory().openSession();
            tx = hibSession.beginTransaction();

            Categories c = new Categories();
            c.setCategoryname(categoryname);
            c.setType(type);
            c.setUserId(userId);

            hibSession.persist(c);
            tx.commit();

            resp.sendRedirect("Categories.jsp");

        } catch (org.hibernate.exception.ConstraintViolationException e) {
            if (tx != null) tx.rollback();
            resp.sendRedirect("Categories.jsp?error=exists");
        } finally {
            if (hibSession != null) hibSession.close();
        }
    }
}
