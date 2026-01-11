<%@page import="org.hibernate.Session"%>
<%@page import="com.example.Categories"%>
<%@page import="com.example.HibernateUtil"%>

<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Category</title>

<style>
    body {
        font-family: Arial, sans-serif;
        background-color: #F4F6F9;
        margin: 0;
        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
    }

    .card {
        background: #FFFFFF;
        width: 360px;
        padding: 30px;
        border-radius: 10px;
        box-shadow: 0 4px 12px rgba(0,0,0,0.15);
        border-top: 5px solid #1F3C88;
        transition: transform 0.3s ease, box-shadow 0.3s ease;
    }

    .card:hover {
        transform: translateY(-5px);
        box-shadow: 0 8px 20px rgba(0,0,0,0.2);
    }

    h2 {
        text-align: center;
        color: #1F3C88;
        margin-bottom: 20px;
    }

    label {
        font-size: 14px;
        font-weight: bold;
        color: #333;
    }

    input, select {
        width: 100%;
        padding: 10px;
        margin: 8px 0 15px;
        border: 1px solid #CCD1D1;
        border-radius: 4px;
        font-size: 14px;
    }

    input:focus, select:focus {
        outline: none;
        border-color: #1F3C88;
    }

    button {
        width: 100%;
        padding: 10px;
        background-color: #2ECC71;
        color: white;
        border: none;
        border-radius: 5px;
        font-size: 16px;
        cursor: pointer;
        transition: background-color 0.3s ease;
    }

    button:hover {
        background-color: #27AE60;
    }
</style>

</head>
<body>
<%@ include file="Header.jsp" %>
<%
    int id = Integer.parseInt(request.getParameter("id"));

    Session s = HibernateUtil.getSessionFactory().openSession();
    Categories c = s.get(Categories.class, id);
    s.close();
%>

<div class="card">
    <h2>Update Category</h2>

    <form action="updatecategories" method="post">

        <input type="hidden" name="id" value="<%= c.getId() %>">

        <label>Category Name</label>
        <input type="text" name="Categoryname"
               value="<%= c.getCategoryname() %>" required>

        <label>Type</label>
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

        <button type="submit">Save Changes</button>
    </form>
</div>

</body>
</html>
