<%@page import="com.pack1.UserBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Profile</title>

<style>
    body {
        background: aqua;
        font-family: 'Poppins', sans-serif;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
        margin: 0;
    }

    .form-box {
        background: #fff;
        border-radius: 15px;
        width: 420px;
        padding: 30px;
        text-align: center;
        box-shadow: 0px 0px 15px rgba(0,0,0,0.2);
    }

    h1 {
        color: #333;
        margin-bottom: 10px;
    }

    .session {
        color: #666;
        font-weight: 600;
        margin-bottom: 20px;
    }

    form {
        text-align: left;
    }

    label {
        display: block;
        margin-top: 12px;
        font-weight: 600;
        color: #333;
    }

    input[type="text"] {
        width: 100%;
        padding: 10px;
        margin-top: 6px;
        border-radius: 8px;
        border: 1px solid #ccc;
        font-size: 15px;
        outline: none;
        transition: border-color 0.3s;
    }

    input[type="text"]:focus {
        border-color: #4aa3df;
    }

    input[type="submit"] {
        background-color: #4aa3df;
        color: white;
        border: none;
        width: 100%;
        padding: 12px;
        margin-top: 25px;
        border-radius: 8px;
        font-weight: bold;
        font-size: 16px;
        cursor: pointer;
        transition: background-color 0.3s;
    }

    input[type="submit"]:hover {
        background-color: #357ab8;
    }
</style>
</head>
<body>
    <div class="form-box">
        <%
            UserBean ub = (UserBean) application.getAttribute("UserBean");
            String fn = (String) request.getAttribute("fname");
            out.println("this session "+fn);
        %>

        <h1>Edit Profile</h1>
        <p class="session">This Session Belongs to <%= fn %></p>

        <form action="update" method="post">
            <label>First Name:</label>
            <input type="text" name="first" value="<%= ub.getF_name() %>">

            <label>Last Name:</label>
            <input type="text" name="last" value="<%= ub.getl_name() %>">

            <label>Email ID:</label>
            <input type="text" name="email" value="<%= ub.getMail() %>">

            <label>Phone Number:</label>
            <input type="text" name="phn_no" value="<%= ub.getPhone() %>">

            <input type="submit" value="Update">
        </form>
    </div>
</body>
</html>
