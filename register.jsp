<%@ page language="java" contentType="text/html; charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>
<title>User Registration</title>

<style>
body{
    margin:0;
    padding:0;
    font-family: Arial, sans-serif;

    /* Background Image */
    background: url('images/hotel-light.jpg');
    background-size: cover;
    background-position: center;

    display:flex;
    justify-content:center;
    align-items:center;
    height:100vh;
}

/* 🔥 Dark overlay for visibility */
body::before{
    content:"";
    position:absolute;
    width:100%;
    height:100%;
    background: rgba(0,0,0,0.4);
}

/* 🔥 Visible Professional Box */
.register-box{
    position: relative;
    background: #ffffff;
    padding:30px;
    width:350px;
    border-radius:10px;

    box-shadow: 0 4px 15px rgba(0,0,0,0.3);

    text-align:center;
}

/* Heading */
h2{
    color:#2c3e50;
    margin-bottom:20px;
}

/* Inputs */
input{
    width:100%;
    padding:10px;
    margin:10px 0;

    border-radius:6px;
    border:1px solid #ccc;

    font-size:14px;
}

/* Focus */
input:focus{
    border-color:#3498db;
    outline:none;
}

/* Button */
button{
    width:100%;
    padding:10px;
    background:#2ecc71;
    color:white;
    border:none;
    border-radius:6px;
    font-size:15px;
    cursor:pointer;
}

button:hover{
    background:#27ae60;
}

/* Link */
.link{
    margin-top:15px;
}

a{
    text-decoration:none;
    color:#3498db;
    font-weight:bold;
}
</style>

</head>

<body>

<div class="register-box">

<h2>User Registration</h2>

<form action="RegisterServlet" method="post">

<input type="text" name="username" placeholder="Username" required>

<input type="password" name="password" placeholder="Password" required>

<button type="submit">Register</button>

</form>

<div class="link">
<p>Already have an account?</p>
<a href="login.jsp">Back to Login</a>
</div>

</div>

</body>
</html>