package com.example;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.hibernate.Session;
import org.hibernate.Transaction;
@WebServlet("/deleteCategory")
public class Deletecategoryservlet extends HttpServlet {
	private static final long serialVersionUID=1L;
@Override
protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
	  int id = Integer.parseInt(req.getParameter("id"));

      Session session = HibernateUtil.getSessionFactory().openSession();
      Transaction tx = session.beginTransaction();

      Categories c = session.get(Categories.class, id);

      if (c != null) {
          session.delete(c);
      }

      tx.commit();
      session.close();

      resp.sendRedirect("Categories.jsp");
  }
}

