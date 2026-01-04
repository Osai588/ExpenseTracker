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
        background-color: #F4F6F7;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
        margin: 0;
    }

    .form-container {
        background-color: #FFFFFF;
        padding: 30px;
        width: 350px;
        border-radius: 8px;
        box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
        border-top: 5px solid #0A3D62;
    }

    h2 {
        text-align: center;
        color: #0A3D62;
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
        border-color: #0A3D62;
    }

    button {
        width: 100%;
        padding: 10px;
        background-color: #0A3D62;
        color: white;
        border: none;
        border-radius: 4px;
        font-size: 16px;
        cursor: pointer;
        margin-top: 15px;
    }

    button:hover {
        background-color: #1E8449;
    }

    .register-link {
        text-align: center;
        margin-top: 10px;
        font-size: 14px;
    }

    .register-link a {
        color: #0A3D62;
        text-decoration: none;
        font-weight: bold;
    }

    .register-link a:hover {
        text-decoration: underline;
    }

    .error {
        color: red;
        font-weight: bold;
        text-align: center;
        margin-bottom: 10px;
    }
</style>

</head>
<body>

<div class="form-container">
    <h2>Login</h2>

    <!-- ERROR MESSAGE -->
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
            Don’t have an account? <a href="Registration.jsp">Register</a>
        </div>

        <button type="submit">Login</button>
    </form>
</div>

</body>
</html>
