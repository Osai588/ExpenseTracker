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

<style>
    body {
        font-family: Arial, sans-serif;
        background-color: #F4F6F9;
        margin: 0;
        padding: 20px;
    }

    h2 {
        color: #1F3C88;
        text-align: center;
        margin-bottom: 15px;
    }

    /* ADD CATEGORY CARD */
    .box {
        background: white;
        padding: 25px;
        border-radius: 10px;
        width: 360px;
        margin: 30px auto;
        box-shadow: 0 4px 12px rgba(0,0,0,0.15);
        transition: transform 0.3s ease, box-shadow 0.3s ease;
    }

    .box:hover {
        transform: translateY(-6px);
        box-shadow: 0 8px 20px rgba(0,0,0,0.2);
    }

    input, select {
        width: 100%;
        padding: 8px;
        margin-top: 6px;
        margin-bottom: 15px;
    }

    .add-btn {
        width: 100%;
        background-color: #2ECC71;
        color: white;
        border: none;
        padding: 10px;
        border-radius: 5px;
        cursor: pointer;
    }

    .add-btn:hover {
        background-color: #27AE60;
    }

    .error {
        color: red;
        text-align: center;
        margin-top: 10px;
    }

    /* TABLE */
    table {
        width: 100%;
        background: white;
        border-collapse: collapse;
        box-shadow: 0 2px 8px rgba(0,0,0,0.1);
    }

    th {
        background-color: #1F3C88;
        color: white;
        padding: 10px;
    }

    td {
        padding: 10px;
        border-bottom: 1px solid #ddd;
        text-align: center;
    }

    /* ACTION BUTTONS */
    .action-buttons {
        display: flex;
        justify-content: center;
        gap: 10px;
    }

    .action-btn,
    .update-btn {
        background: transparent;
        border: 1px solid #ccc;
        color: #555;
        padding: 6px 12px;
        border-radius: 4px;
        cursor: pointer;
        transition: all 0.3s ease;
    }

    .action-btn:hover {
        background-color: #E74C3C;
        color: white;
        border-color: #E74C3C;
    }

    .update-btn:hover {
        background-color: #3498DB;
        color: white;
        border-color: #3498DB;
    }
</style>

</head>
<body>
<%@ include file="Header.jsp" %>
<h2>Add Category</h2>

<div class="box">
    <form action="addCategory" method="post">
        Category Name
        <input type="text" name="categoryname" required>

        Type
        <select name="type">
            <option value="EXPENSE">Expense</option>
            <option value="INCOME">Income</option>
        </select>

        <button type="submit" class="add-btn">Add Category</button>
    </form>

    <%
        if ("exists".equals(request.getParameter("error"))) {
    %>
        <div class="error">Category already exists</div>
    <%
        }
    %>
</div>

<h2>My Categories</h2>

<table>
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

    List<Categories> list =
        s.createQuery("from Categories where userId = :uid", Categories.class)
         .setParameter("uid", userId)
         .list();

    for (Categories c : list) {
%>

<tr>
    <td><%= c.getCategoryname() %></td>
    <td><%= c.getType() %></td>

    <td>
        <div class="action-buttons">
            <form action="deleteCategory" method="post">
                <input type="hidden" name="id" value="<%= c.getId() %>">
                <button class="action-btn" type="submit">Delete</button>
            </form>

            <form action="Updatecategories.jsp" method="get">
                <input type="hidden" name="id" value="<%= c.getId() %>">
                <button class="update-btn" type="submit">Update</button>
            </form>
        </div>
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
