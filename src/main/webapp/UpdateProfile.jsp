<%@page import="com.pack1.UserBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Message Page</title>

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

    /* ======= Box ======= */
    .message-box {
        background: #fff;
        border-radius: 15px;
        width: 420px;
        padding: 30px;
        text-align: center;
        box-shadow: 0px 0px 15px rgba(0,0,0,0.2);
    }

    h1 {
        color: #333;
        margin-bottom: 15px;
    }

    p {
        color: #444;
        font-size: 16px;
        margin: 15px 0;
    }

    .session {
        font-weight: 600;
        color: #555;
        margin-bottom: 15px;
    }

    a {
        display: inline-block;
        text-decoration: none;
        background-color: #4aa3df;
        color: white;
        margin: 10px 5px;
        width: 150px;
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
    <div class="message-box">
        <%
            String data = (String) request.getAttribute("msg");
            String fn = (String) request.getAttribute("fname");
            UserBean ub = (UserBean) application.getAttribute("UserBean");
        %>

        <h1>Operation Result</h1>

        <% if (fn != null) { %>
            <p class="session">This Session Belongs To <%= fn %></p>
        <% } %>

        <% if (data != null) { %>
            <p><%= data %></p>
        <% } else { %>
            <p>No message available.</p>
        <% } %>

        <a href="view">View Profile</a>
        <a href="logout">Logout</a>
    </div>
</body>
</html>
