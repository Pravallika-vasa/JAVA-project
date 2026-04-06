<%@ page language="java" contentType="text/html; charset=UTF-8" %>

<%
if(request.getParameter("register") != null){
%>
<p style="color:green; text-align:center;">✅ Registration Successful! Please Login.</p>
<%
}
%>

<!DOCTYPE html>
<html>
<head>
<title>Hotel Management System - Login</title>

<style>
body{
    margin:0;
    padding:0;
    font-family: 'Segoe UI', sans-serif;

    background: url('images/hotel-light.jpg');
    background-size: cover;
    background-position: center;

    display:flex;
    justify-content:center;
    align-items:center;
    height:100vh;
}

/* 🌿 Soft overlay */
body::before{
    content:"";
    position:absolute;
    width:100%;
    height:100%;
    background: rgba(255,255,255,0.6);
}

/* 🌟 MATCH WITH BACKGROUND */
.login-box{
    position: relative;

    /* 🔥 Transparent glass effect */
    background: rgba(255, 255, 255, 0.55);
    backdrop-filter: blur(12px);

    padding:35px;
    width:360px;
    border-radius:15px;

    box-shadow: 0 8px 25px rgba(0,0,0,0.15);

    text-align:center;
}

/* Heading */
h2{
    color:#2c3e50;
    margin-bottom:20px;
}

/* 🌟 PREMIUM INPUT STYLE */
input, select{
    width:100%;
    padding:12px;
    margin:10px 0;

    border-radius:10px;
    border:1px solid #ddd;

    background: rgba(255,255,255,0.8);

    font-size:14px;
    transition:0.3s;
}

/* ✨ Focus effect */
input:focus, select:focus{
    border-color:#3498db;
    box-shadow:0 0 8px rgba(52,152,219,0.3);
    outline:none;
}

/* 🔵 Login Button */
button{
    width:100%;
    padding:12px;
    background:#3498db;
    color:white;
    border:none;
    border-radius:10px;
    font-size:15px;
    cursor:pointer;
    transition:0.3s;
}

button:hover{
    background:#2980b9;
}

/* 🟢 Register Button */
.register-btn{
    background:#2ecc71;
    margin-top:10px;
}

.register-btn:hover{
    background:#27ae60;
}

/* spacing */
.link{
    margin-top:15px;
}
</style>

</head>

<body>

<div class="login-box">

<h2>🏨 Hotel Login</h2>

<form action="LoginServlet" method="post">

<label>Username</label>
<input type="text" name="username" placeholder="👤 Username" required>


<label>Password</label>
<input type="password" name="password" placeholder="🔒 Password" required>

<label>Select Role</label>
<select name="role" required>
<option value="">-- Select Role --</option>
<option value="ADMIN">Admin</option>
<option value="USER">User</option>
</select>

<br>

<button type="submit">Login</button>

</form>

<div class="link">
<h4>New User?</h4>
<a href="register.jsp">
<button class="register-btn">Register</button>
</a>
</div>

</div>

</body>
</html>