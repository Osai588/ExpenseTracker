<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Profile</title>

<style>
/* PAGE BASE */
body {
    font-family: Arial, sans-serif;
    background-color: #F4F6F9;
    margin: 0;
}

/* WRAPPER (centers profile card below navbar) */
.profile-wrapper {
    min-height: calc(100vh - 60px);
    display: flex;
    justify-content: center;
    align-items: center;
    padding: 20px;
}

/* PROFILE CARD */
.profile-card {
    background: #FFFFFF;
    width: 380px;
    padding: 30px;
    border-radius: 10px;
    box-shadow: 0 4px 12px rgba(0,0,0,0.15);
    border-top: 5px solid #1F3C88;
    transition: transform 0.3s ease, box-shadow 0.3s ease;
}

.profile-card:hover {
    transform: translateY(-4px);
    box-shadow: 0 8px 20px rgba(0,0,0,0.2);
}

/* TITLE */
.profile-card h2 {
    text-align: center;
    color: #1F3C88;
    margin-bottom: 20px;
}

/* TEXT */
.profile-card p {
    font-size: 15px;
    color: #333;
    margin: 10px 0;
}

.profile-card b {
    color: #1F3C88;
}

/* LOGOUT BUTTON */
.profile-card button {
    width: 100%;
    padding: 10px;
    background-color: #E74C3C;
    color: white;
    border: none;
    border-radius: 5px;
    font-size: 16px;
    cursor: pointer;
    margin-top: 20px;
}

.profile-card button:hover {
    background-color: #C0392B;
}
</style>

</head>
<body>

<%@ include file="Header.jsp" %>

<%
    com.example.Registration r =
        (com.example.Registration) request.getAttribute("reg");

    if (r == null) {
        response.sendRedirect("Login.jsp");
        return;
    }
%>

<div class="profile-wrapper">
    <div class="profile-card">
        <h2>My Profile</h2>

        <p><b>Name:</b> <%= r.getFullname() %></p>
        <p><b>Email:</b> <%= r.getEmail() %></p>
        <p><b>Mobile:</b> <%= r.getMobilenumber() %></p>

        <form action="logout" method="post">
            <button type="submit">Logout</button>
        </form>
    </div>
</div>

</body>
</html>
