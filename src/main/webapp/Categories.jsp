<%@page import="java.util.List"%>
<%@page import="org.hibernate.Transaction"%>
<%@page import="org.hibernate.Session"%>
<%@page import="org.hibernate.SessionFactory"%>
<%@page import="org.hibernate.boot.MetadataSources"%>
<%@page import="org.hibernate.boot.Metadata"%>
<%@page import="org.hibernate.boot.registry.StandardServiceRegistryBuilder"%>
<%@page import="org.hibernate.boot.registry.StandardServiceRegistry"%>
<%@page import="com.example.Categories"%>

<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Categories</title>
</head>
<body>

<h2>Add Category</h2>

<form action="addCategory" method="post">
    Category Name :
    <input type="text" name="categoryname" required>
    <br><br>

    Type :
    <select name="type">
        <option value="EXPENSE">Expense</option>
        <option value="INCOME">Income</option>
    </select>
    <br><br>

    <button type="submit">Add Category</button>
</form>

<%
    if ("exists".equals(request.getParameter("error"))) {
%>
    <p style="color:red;">Category already exists</p>
<%
    }
%>

<hr>

<h2>My Categories</h2>

<table border="1">
    <tr>
        <th>Category Name</th>
        <th>Type</th>
          <th>Action</th>
    </tr>

<%
    HttpSession hs = request.getSession(false);

    if (hs == null || hs.getAttribute("userId") == null) {
        response.sendRedirect("Login.jsp");
        return;
    }

    int userId = (int) hs.getAttribute("userId");

    StandardServiceRegistry ssr =
        new StandardServiceRegistryBuilder()
            .configure("hibernate.cfg.xml")
            .build();

    Metadata md = new MetadataSources(ssr)
        .getMetadataBuilder()
        .build();

    SessionFactory sf = md.buildSessionFactory();
    Session s = sf.openSession();
    Transaction t = s.beginTransaction();

    List<Categories> list =s.createQuery("from Categories where userId = :uid",Categories.class).setParameter("uid", userId).list();

    for (Categories c : list) {
%>

<tr>
    <td><%= c.getCategoryname() %></td>
    <td><%= c.getType() %></td>
     <td>
        <form action="deleteCategory" method="post">
            <input type="hidden" name="id" value="<%= c.getId() %>">
            <button type="submit">Delete</button>
        </form>
    </td>

    <td>
        <form action="Updatecategories.jsp" method="get">
            <input type="hidden" name="id" value="<%= c.getId() %>">
            <button type="submit">Update</button>
        </form>
    </td>
</tr>

<%
    }
    t.commit();
    s.close();
%>

</table>

</body>
</html>
