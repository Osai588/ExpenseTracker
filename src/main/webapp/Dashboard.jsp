<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="java.util.Map"%>

<%
    Double incomeObj  = (Double) request.getAttribute("totalIncome");
    Double expenseObj = (Double) request.getAttribute("totalExpense");
    Double balanceObj = (Double) request.getAttribute("balance");

    double totalIncome  = (incomeObj  != null) ? incomeObj  : 0;
    double totalExpense = (expenseObj != null) ? expenseObj : 0;
    double balance      = (balanceObj != null) ? balanceObj : 0;

    Map<String, Double> incomeByCategory =
        (Map<String, Double>) request.getAttribute("incomeByCategory");

    Map<String, Double> expenseByCategory =
        (Map<String, Double>) request.getAttribute("expenseByCategory");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Dash board</title>

<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

<style>
body {
	font-family: Arial, sans-serif;
	background-color: #F4F6F9;
	padding: 20px;
}

h2 {
	text-align: center;
	color: #1F3C88;
}

.cards {
	display: flex;
	justify-content: space-around;
	margin: 20px 0;
}

.card {
	background: #fff;
	padding: 20px;
	width: 25%;
	text-align: center;
	border-radius: 10px;
	box-shadow: 0 4px 8px rgba(0, 0, 0, 0.15);
}

.income {
	color: #27AE60;
	font-weight: bold;
}

.expense {
	color: #C0392B;
	font-weight: bold;
}

.balance {
	color: #1F3C88;
	font-weight: bold;
}

.charts {
	display: flex;
	justify-content: space-around;
	margin-top: 40px;
}

.chart-box {
	width: 45%;
	background: #fff;
	padding: 20px;
	border-radius: 10px;
	box-shadow: 0 4px 8px rgba(0, 0, 0, 0.15);
}
</style>
</head>

<body>
<%@ include file="Header.jsp" %>
	<h2>Dash board – Current Month</h2>

	<div class="cards">
		<div class="card">
			<h3>Total Income</h3>
			<div class="income">
				₹
				<%= totalIncome %></div>
		</div>

		<div class="card">
			<h3>Total Expense</h3>
			<div class="expense">
				₹
				<%= totalExpense %></div>
		</div>

		<div class="card">
			<h3>Balance</h3>
			<div class="balance">
				₹
				<%= balance %></div>
		</div>
	</div>

	<div class="charts">


		<div class="chart-box">
			<h3 style="text-align: center;">Income vs Expense
				(Category-wise)</h3>
			<canvas id="barChart"></canvas>
		</div>


		<div class="chart-box">
			<h3 style="text-align: center;">Income And Expense Distribution</h3>
			<canvas id="pieChart"></canvas>
		</div>

	</div>

	<script>
    // ===== BAR CHART =====
    const barLabels = [];
    const incomeData = [];
    const expenseData = [];

    <% if (incomeByCategory != null) {
        for (Map.Entry<String, Double> e : incomeByCategory.entrySet()) { %>
            barLabels.push("<%= e.getKey() %>");
            incomeData.push(<%= e.getValue() %>);
            expenseData.push(0);
    <% } }

       if (expenseByCategory != null) {
        for (Map.Entry<String, Double> e : expenseByCategory.entrySet()) {
            boolean exists = false;
            for (String key : incomeByCategory.keySet()) {
                if (key.equals(e.getKey())) {
                    exists = true;
                    break;
                }
            }
    %>
            if (!barLabels.includes("<%= e.getKey() %>")) {
                barLabels.push("<%= e.getKey() %>");
                incomeData.push(0);
                expenseData.push(<%= e.getValue() %>);
            } else {
                expenseData[barLabels.indexOf("<%= e.getKey() %>")] = <%= e.getValue() %>;
            }
    <% } } %>

    new Chart(document.getElementById('barChart'), {
        type: 'bar',
        data: {
            labels: barLabels,
            datasets: [
                { label: 'Income', data: incomeData },
                { label: 'Expense', data: expenseData }
            ]
        }
    });

    
    const pieLabels = [];
    const pieValues = [];

    <% if (incomeByCategory != null) {
        for (Map.Entry<String, Double> e : incomeByCategory.entrySet()) { %>
            pieLabels.push("Income - <%= e.getKey() %>");
            pieValues.push(<%= e.getValue() %>);
    <% } }

       if (expenseByCategory != null) {
        for (Map.Entry<String, Double> e : expenseByCategory.entrySet()) { %>
            pieLabels.push("Expense - <%= e.getKey() %>");
            pieValues.push(<%= e.getValue() %>);
    <% } } %>

    new Chart(document.getElementById('pieChart'), {
        type: 'pie',
        data: {
            labels: pieLabels,
            datasets: [{
                data: pieValues,
                backgroundColor: [
                    '#4CAF50','#FFEB3B','#FF9800',
                    '#E91E63','#000000','#424242',
                    '#6D4C41', '#2E7D32','#EF6C00'
                ]
            }]
        }
    });
</script>

</body>
</html>
