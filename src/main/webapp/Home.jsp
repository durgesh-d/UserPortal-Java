<%@page import="com.pack1.UserBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Welcome Page</title>
<style>
    /* ======= Page Base ======= */
    body {
        background: aqua;
        font-family: 'Poppins', sans-serif;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
        margin: 0;
    }

    /* ======= Welcome Box ======= */
    .welcome-box {
        background: #fff;
        border-radius: 15px;
        width: 400px;
        padding: 30px;
        text-align: center;
    }

    h1 {
        color: #333;
        margin-bottom: 25px;
    }

    /* ======= Button Links ======= */
    a {
        display: block;
        text-decoration: none;
        background-color: #4aa3df;
        color: white;
        margin: 8px auto;
        width: 200px;
        padding: 10px;
        border-radius: 5px;
        font-weight: bold;
        transition: 0.3s;
    }

    a:hover {
        background-color: #357ab8;
    }
</style>
</head>
<body>
    <div class="welcome-box">
        <%
            UserBean u = (UserBean) application.getAttribute("UserBean");
            if (u != null) {
                out.println("<h1>Welcome, " + u.getF_name() + "!</h1>");
            } else {
                out.println("<h1>Welcome, User!</h1>");
            }
        %>
        <a href="view">View Profile</a>
        <a href="edit">Edit Profile</a>
        <a href="logout">Logout</a>
    </div>
</body>
</html>
