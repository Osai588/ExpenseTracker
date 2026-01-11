<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login</title>

<style>
    body {
        font-family: Arial, sans-serif;
        background-color: #F4F6F9;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
        margin: 0;
    }

    .form-container {
        background-color: #FFFFFF;
        padding: 30px;
        width: 360px;
        border-radius: 10px;
        box-shadow: 0 4px 12px rgba(0,0,0,0.15);
        border-top: 5px solid #1F3C88;
        transition: transform 0.3s ease, box-shadow 0.3s ease;
    }

    .form-container:hover {
        transform: translateY(-5px);
        box-shadow: 0 8px 20px rgba(0,0,0,0.2);
    }

    h2 {
        text-align: center;
        color: #1F3C88;
        margin-bottom: 20px;
    }

    input {
        width: 100%;
        padding: 10px;
        margin: 10px 0;
        border: 1px solid #CCD1D1;
        border-radius: 4px;
        font-size: 14px;
    }

    input:focus {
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
        margin-top: 15px;
        transition: background-color 0.3s ease;
    }

    button:hover {
        background-color: #27AE60;
    }

    .register-link {
        text-align: center;
        margin-top: 10px;
        font-size: 14px;
    }

    .register-link a {
        color: #1F3C88;
        text-decoration: none;
        font-weight: bold;
    }

    .register-link a:hover {
        text-decoration: underline;
    }

    .error {
        color: #E74C3C;
        font-weight: bold;
        text-align: center;
        margin-bottom: 10px;
    }
</style>

</head>
<body>

<div class="form-container">
    <h2>Login</h2>


    <%
        String error = request.getParameter("error");
        if ("email".equals(error)) {
    %>
        <p class="error">Email not found</p>
    <%
        } else if ("password".equals(error)) {
    %>
        <p class="error">Password is wrong</p>
    <%
        } else if ("server".equals(error)) {
    %>
        <p class="error">Server error. Please try again later.</p>
    <%
        }
    %>

    <form action="Login" method="post">
        <input type="email" placeholder="Enter Email" name="email" required>
        <input type="password" placeholder="Enter Password" name="password" required>

        <div class="register-link">
            Don’t have an account?
            <a href="Registration.jsp">Register</a>
        </div>

        <button type="submit">Login</button>
    </form>
</div>

</body>
</html>
