<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="java.time.Month" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="com.example.Addtransaction" %>

<%
    Integer selectedMonth = (Integer) request.getAttribute("selectedMonth");
    Integer selectedYear  = (Integer) request.getAttribute("selectedYear");

    List<Addtransaction> transactions =
        (List<Addtransaction>) request.getAttribute("transactions");

    SimpleDateFormat sdf = new SimpleDateFormat("dd-MM-yyyy");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Transactions</title>

<style>
body { font-family: Arial; background:#F4F6F9; }
h2 { text-align:center; color:#1F3C88; }

table {
    width:90%;
    margin:auto;
    border-collapse:collapse;
    background:#fff;
}
th, td {
    border:1px solid #CCD1D1;
    padding:10px;
    text-align:center;
}
th { background:#F4F6F9; }

.expense { color:#C0392B; font-weight:bold; }
.income  { color:#27AE60; font-weight:bold; }

.filter-form { text-align:center; margin:20px; }
.no-data { font-weight:bold; color:#1F3C88; }
</style>
</head>

<body>
<%@ include file="Header.jsp" %>
<h2>
    Transactions for
    <%= Month.of(selectedMonth) %> <%= selectedYear %>
</h2>

<form action="transactions" method="get" class="filter-form">
    <select name="month">
        <% for(int i=1;i<=12;i++){ %>
            <option value="<%=i%>"
                <%= (selectedMonth==i)?"selected":"" %>>
                <%= Month.of(i) %>
            </option>
        <% } %>
    </select>

    <input type="number" name="year"
           value="<%=selectedYear%>" />

    <button type="submit">Filter</button>
</form>

<table>
<tr>
    <th>Type</th>
    <th>Category</th>
    <th>Amount</th>
    <th>Description</th>
    <th>Date</th>
</tr>

<% if(transactions!=null && !transactions.isEmpty()){ 
       for(Addtransaction t:transactions){ %>
<tr class="<%= t.getType().equals("EXPENSE")?"expense":"income" %>">
    <td><%= t.getType() %></td>
    <td><%= t.getCategory() %></td>
    <td>₹ <%= t.getAmount() %></td>
    <td><%= t.getDescription() %></td>
    <td><%= sdf.format(t.getDate()) %></td>
</tr>
<% } } else { %>
<tr>
    <td colspan="5" class="no-data">No transactions found</td>
</tr>
<% } %>

</table>

</body>
</html>
