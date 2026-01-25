<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Registration Result</title>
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
    .message-box {
        background: #fff;
        border-radius: 15px;
        width: 400px;
        padding: 30px;
        text-align: center;
    }
    h1 {
        color: #333;
        margin-bottom: 20px;
    }
    a {
        display: inline-block;
        text-decoration: none;
        background-color: #4aa3df;
        color: white;
        padding: 10px 20px;
        border-radius: 5px;
        transition: 0.3s;
    }
    a:hover {
        background-color: #357ab8;
    }
</style>
</head>
<body>
    <div class="message-box">
        <h1>
            <%
                String data = (String) request.getAttribute("msg");
                out.println(data);
            %>
        </h1>
        <a href="index.html">Back to Login</a>
    </div>
</body>
</html>
