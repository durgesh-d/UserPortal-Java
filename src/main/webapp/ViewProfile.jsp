<%@page import="com.pack1.UserBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Profile</title>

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
    .profile-box {
        background: #fff;
        border-radius: 15px;
        width: 420px;
        padding: 30px;
        text-align: center;
        box-shadow: 0px 0px 10px rgba(0,0,0,0.2);
    }

    h1 {
        color: #333;
        margin-bottom: 20px;
    }

    p {
        color: #444;
        line-height: 1.6;
        text-align: left;
        margin-left: 10px;
    }

    a {
        display: inline-block;
        text-decoration: none;
        background-color: #4aa3df;
        color: white;
        margin: 8px 5px;
        width: 150px;
        padding: 10px;
        border-radius: 5px;
        font-weight: bold;
        transition: 0.3s;
    }

    a:hover {
        background-color: #357ab8;
    }

    .session {
        color: #555;
        margin-bottom: 15px;
        font-weight: bold;
    }
</style>
</head>
<body>
    <div class="profile-box">
        <%
            UserBean ub = (UserBean) application.getAttribute("UserBean");
            String fn = (String) request.getAttribute("fname");
            String pass = ub.getPass();
            String confPass = pass.substring(0, 1) + "*****" + pass.substring(pass.length() - 1);
        %>

        <h1>View Profile</h1>
        <p class="session">This Session Belongs to <%= fn %></p>

        <p>
        
            <b>Username:</b> <%= ub.getU_name() %><br>
            <b>Password:</b> <%= confPass %><br>
            <b>First Name:</b> <%= ub.getF_name() %><br>
            <b>Last Name:</b> <%= ub.getl_name() %><br>
            <b>Email:</b> <%= ub.getMail() %><br>
            <b>Phone:</b> <%= ub.getPhone() %><br>
            
        </p>

        <a href="edit">Edit Profile</a>
        <a href="logout">Logout</a>
    </div>
</body>
</html>
