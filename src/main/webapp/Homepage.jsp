<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page session="true"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Home</title>

<style>
body {
	margin: 0;
	font-family: Arial, sans-serif;
	background-color: #F4F6F9;
}

.dashboard {
	max-width: 1000px;
	margin: 40px auto;
	padding: 20px;
}

.dashboard h2 {
	color: #1F3C88;
	margin-bottom: 10px;
}

.dashboard p {
	color: #444;
	margin-bottom: 30px;
}

.cards {
	display: grid;
	grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
	gap: 20px;
}

.card {
	background-color: #FFFFFF;
	padding: 25px;
	border-radius: 10px;
	text-align: center;
	box-shadow: 0 4px 10px rgba(0, 0, 0, 0.12);
	border-top: 4px solid #1F3C88;
	cursor: pointer;
	transition: transform 0.2s ease;
}

.card:hover {
	transform: translateY(-5px);
}

.card h3 {
	color: #1F3C88;
	margin-bottom: 10px;
}

.card p {
	font-size: 14px;
	color: #555;
}
</style>
</head>

<body>


	<%@ include file="Header.jsp" %>


	<div class="dashboard">
		<h2>Welcome Home</h2>
		<p>Manage your expenses and income from one place.</p>

		<div class="cards">
			<div class="card" onclick="location.href='Addtransaction.jsp'">
				<h3>Add Transaction</h3>
				<p>Add new income or expense</p>
			</div>

			<div class="card" onclick="location.href='transactions'">
				<h3>View Transactions</h3>
				<p>See monthly income And expenses</p>
			</div>

			<div class="card" onclick="location.href='Categories.jsp'">
				<h3>Categories</h3>
				<p>Manage income And expense categories</p>
			</div>

			<div class="card" onclick="location.href='Profile'">
				<h3>Profile</h3>
				<p>View your account details</p>
			</div>
		</div>
	</div>

</body>
</html>
