<%@ page contentType="text/html; charset=UTF-8" %>



<style>
/* RESET */
body {
    margin: 0;
    font-family: Arial, sans-serif;
}

/* NAVBAR */
.navbar {
    background-color: #1F3C88;
    padding: 12px 20px;
    display: flex;
    justify-content: space-between;
    align-items: center;
}

/* LOGO */
.logo {
    color: #FFFFFF;
    font-size: 20px;
    font-weight: bold;
}

/* NAV LINKS */
.nav-links {
    display: flex;
    align-items: center;
    gap: 20px;
}

.nav-links a {
    color: #FFFFFF;
    text-decoration: none;
    font-size: 15px;
}

.nav-links a:hover {
    text-decoration: underline;
}
</style>

<div class="navbar">
    <div class="logo">Expense Tracker</div>

    <div class="nav-links">
        <a href="dashboard">Dashboard</a>
        <a href="Categories.jsp">Categories</a>
        <a href="Addtransaction.jsp">Add Transaction</a>
        <a href="transactions">View Transactions</a>
        <a href="Profile">Profile</a>
    </div>
</div>
