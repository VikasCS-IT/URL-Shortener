<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib prefix="sec" uri="http://www.springframework.org/security/tags" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>URL Shortener</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;500;700&display=swap" rel="stylesheet">
    <style>
        body {
            margin: 0;
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, #1e1e2f, #2c3e50);
            color: #fff;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            transition: background 0.5s;
        }

        .container {
            background: rgba(255, 255, 255, 0.05);
            padding: 40px;
            border-radius: 16px;
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.37);
            backdrop-filter: blur(8px);
            text-align: center;
            animation: fadeIn 1s ease-out;
        }

        .container h1 {
            margin-bottom: 20px;
            font-weight: 600;
            font-size: 28px;
            color: #fff;
        }

        input[type="text"], input[type="datetime-local"] {
            padding: 10px;
            width: 80%;
            margin: 10px 0;
            border: none;
            border-radius: 8px;
            outline: none;
            font-size: 16px;
        }

        button {
            padding: 12px 25px;
            background-color: #00adb5;
            color: #fff;
            border: none;
            border-radius: 25px;
            font-size: 16px;
            font-weight: 500;
            cursor: pointer;
            transition: background-color 0.3s ease-in-out;
        }

        button:hover {
            background-color: #00787b;
        }

        .links {
            margin-top: 20px;
        }

        .links a {
            color: #00adb5;
            text-decoration: none;
            margin: 0 10px;
            font-weight: 500;
            transition: color 0.3s;
        }

        .links a:hover {
            color: #ffffff;
        }

        @keyframes fadeIn {
            from {opacity: 0; transform: translateY(-20px);}
            to {opacity: 1; transform: translateY(0);}
        }

        /* Optional dark mode toggle */
        .toggle-btn {
            position: absolute;
            top: 20px;
            right: 20px;
            cursor: pointer;
            background: #222;
            padding: 6px 12px;
            border-radius: 12px;
            color: #fff;
            font-size: 14px;
            border: 1px solid #00adb5;
            transition: background 0.3s ease;
        }

        .toggle-btn:hover {
            background: #00adb5;
        }
    </style>
    <script>
        function toggleDarkMode() {
            document.body.classList.toggle('light-mode');
            if (document.body.classList.contains('light-mode')) {
                document.body.style.background = '#f4f4f4';
                document.body.style.color = '#00787b';
            } else {
                document.body.style.background = 'linear-gradient(135deg, #1e1e2f, #2c3e50)';
                document.body.style.color = '#fff';
            }
        }
    </script>
</head>
<body>
    <div class="toggle-btn" onclick="toggleDarkMode()">Toggle Theme</div>

    <div class="container">
        <h1>🔗 Shorten Your URL</h1>
        <form action="/shorten" method="post">
            <input type="text" name="url" placeholder="Enter URL" required>
            <br>
            <input type="datetime-local" name="expiry" required>
            <br><br>
            <button type="submit">Shorten</button>
        </form>
        <div class="links">
            <sec:authorize access="!isAuthenticated()">
  				<a href="/login">Login</a> | <a href="/register">Register</a>
			</sec:authorize>

        </div>
    </div>
</body>
</html>
