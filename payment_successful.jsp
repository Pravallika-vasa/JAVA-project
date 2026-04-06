<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%
String paymentId = request.getParameter("payment_id");
%>

<!DOCTYPE html>
<html>
<head>
<title>Payment Successful</title>

<style>
body {
    font-family: Arial;
    background: #f4f6f9;
    text-align: center;
    padding-top: 100px;
}

.check {
    font-size: 80px;
    color: green;
    animation: pop 0.5s ease;
}

@keyframes pop {
    0% { transform: scale(0); }
    100% { transform: scale(1); }
}

h2 {
    color: green;
}
</style>

<script>
setTimeout(function(){
    window.location.href = "receipt.jsp?payment_id=<%= paymentId %>";
}, 2500);
</script>

</head>

<body>

<div class="check">✔</div>
<h2>Payment Successful!</h2>
<p>Redirecting to receipt...</p>

</body>
</html>