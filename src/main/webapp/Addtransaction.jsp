<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    if (session == null || session.getAttribute("userId") == null) {
        response.sendRedirect("Login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Transaction</title>


<link rel="stylesheet" href="${pageContext.request.contextPath}/css/navbar.css">

<style>
body {
    font-family: Arial, sans-serif;
    background-color: #F4F6F9;
    margin: 0;
}

.page-content {
    display: flex;
    justify-content: center;
    align-items: center;
    min-height: calc(100vh - 60px);
}

.form-container {
    background-color: #FFFFFF;
    padding: 30px;
    width: 380px;
    border-radius: 10px;
    box-shadow: 0 4px 12px rgba(0,0,0,0.15);
    border-top: 5px solid #1F3C88;
}

h2 {
    text-align: center;
    color: #1F3C88;
    margin-bottom: 20px;
}

label {
    font-weight: bold;
    margin-top: 12px;
    display: block;
}

input, select, textarea {
    width: 100%;
    padding: 10px;
    margin-top: 6px;
    border: 1px solid #CCD1D1;
    border-radius: 4px;
    font-size: 14px;
}

textarea {
    resize: vertical;
    height: 80px;
}

.add-btn {
    width: 100%;
    padding: 12px;
    background-color: #2ECC71;
    color: #FFFFFF;
    border: none;
    border-radius: 5px;
    font-size: 16px;
    font-weight: bold;
    cursor: pointer;
    margin-top: 20px;
}

.add-btn:hover {
    background-color: #27AE60;
}
</style>
</head>

<body>


<%@ include file="Header.jsp" %>


<div class="page-content">
    <div class="form-container">
        <h2>Add Transaction</h2>

        <form action="addtransaction" method="post">

            <label>Type</label>
            <select name="type" required>
                <option value="EXPENSE">Expense</option>
                <option value="INCOME">Income</option>
            </select>

            <label>Category</label>
            <input type="text" name="category" placeholder="e.g. Food, Travel" required>

            <label>Amount</label>
            <input type="number" name="amount" required>

            <label>Description</label>
            <textarea name="description" required></textarea>

            <label>Date</label>
            <input type="date" name="date" required>

            <button type="submit" class="add-btn">Add Transaction</button>
        </form>
    </div>
</div>

</body>
</html>
