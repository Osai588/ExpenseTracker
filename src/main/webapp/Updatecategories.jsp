<%@page import="org.hibernate.Session"%>
<%@page import="org.hibernate.Transaction"%>
<%@page import="com.example.Categories"%>
<%@page import="com.example.HibernateUtil"%>

<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Categories</title>
</head>
<body>

<%
    int id = Integer.parseInt(request.getParameter("id"));

    Session s = HibernateUtil.getSessionFactory().openSession();
    Categories c = s.get(Categories.class, id);
    s.close();
%>

<form action="updatecategories" method="post">

    <!-- IMPORTANT FIX -->
    <input type="hidden" name="id" value="<%= c.getId() %>">

    Category Name:
    <input type="text" name="Categoryname"
           value="<%= c.getCategoryname() %>" required>
    <br><br>

    Type:
    <select name="type">
        <option value="EXPENSE"
            <%= "EXPENSE".equals(c.getType()) ? "selected" : "" %>>
            Expense
        </option>
        <option value="INCOME"
            <%= "INCOME".equals(c.getType()) ? "selected" : "" %>>
            Income
        </option>
    </select>
    <br><br>

    <button type="submit">Save</button>
</form>

</body>
</html>
