<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page language="java" %>
<html>
<head>
<title>Review Room</title>
<style>
body { font-family: Arial; text-align:center; }
.box { margin-top:50px; }
</style>
</head>
<body>

<div class="box">
<h2>Give Your Review</h2>

<form action="reviewuser" method="post">
    <input type="hidden" name="room_id" value="<%= request.getParameter("room_id") %>">

    <input type="text" name="user" placeholder="Your Name" required><br><br>

    Rating:
    <select name="rating">
        <option value="5">⭐⭐⭐⭐⭐</option>
        <option value="4">⭐⭐⭐⭐</option>
        <option value="3">⭐⭐⭐</option>
        <option value="2">⭐⭐</option>
        <option value="1">⭐</option>
    </select><br><br>

    <textarea name="comment" placeholder="Write review..." required></textarea><br><br>

    <button type="submit">Submit</button>
</form>

</div>

</body>
</html>