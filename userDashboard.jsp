<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>User Dashboard</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;

            /* 🔥 Gradient + Light Image */
            background: linear-gradient(rgba(255,255,255,0.85), rgba(255,255,255,0.85)),
                        url('images/bg.jpg');
            background-size: cover;
            background-position: center;
        }

        .container {
            width: 90%;
            margin: auto;
            text-align: center;
            padding-top: 60px;
        }

        h1 {
            color: #2c3e50;
            margin-bottom: 30px;
        }

        .card-container {
            display: flex;
            justify-content: center;
            gap: 30px;
            flex-wrap: wrap;
        }

        .card {
            width: 220px;
            padding: 25px;
            border-radius: 15px;

            /* 🔥 Glass effect */
            background: rgba(255, 255, 255, 0.7);
            backdrop-filter: blur(10px);

            box-shadow: 0 8px 20px rgba(0,0,0,0.2);
            transition: 0.3s;
        }

        .card:hover {
            transform: translateY(-10px) scale(1.05);
            box-shadow: 0 12px 25px rgba(0,0,0,0.3);
        }

        .card h3 {
            margin-bottom: 15px;
            color: #34495e;
        }

        .btn {
            text-decoration: none;
            color: white;
            background: linear-gradient(45deg, #3498db, #2980b9);
            padding: 10px 18px;
            border-radius: 8px;
            display: inline-block;
            transition: 0.3s;
        }

        .btn:hover {
            background: linear-gradient(45deg, #2980b9, #1f6391);
        }
    </style>
</head>

<body>

<div class="container">
    <h1>Welcome User 👋</h1>

    <div class="card-container">

        <div class="card">
            <h3>🏨 View Rooms</h3>
            <a href="viewroomuser" class="btn">View</a>
        </div>

        <div class="card">
            <h3>📖 My Bookings</h3>
            <a href="userBookings.jsp" class="btn">View</a>
        </div>

    </div>
</div>

</body>
</html>