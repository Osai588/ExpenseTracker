<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Profile</title>
</head>
<body>

<%
com.example.Registration r =
    (com.example.Registration) request.getAttribute("reg");

if (r == null) {
    response.sendRedirect("Login.jsp");
    return;
}
%>

<div class="profile-card">
    <h2>My Profile</h2>

    <p><b>Name:</b> <%= r.getFullname() %></p>
    <p><b>Email:</b> <%= r.getEmail() %></p>
    <p><b>Mobile:</b> <%= r.getMobilenumber() %></p>

    <form action="logout" method="post">
        <button>Logout</button>
    </form>
</div>

</body>
</html>
