<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Register - URL Shortener</title>
  <style>
    body {
      font-family: 'Segoe UI', sans-serif;
      background: linear-gradient(135deg, #fce4ec, #f3e5f5);
      display: flex;
      align-items: center;
      justify-content: center;
      height: 100vh;
      margin: 0;
      animation: fadeIn 0.7s ease-in-out;
    }

    .card {
      background-color: #ffffff;
      padding: 40px 50px;
      border-radius: 20px;
      box-shadow: 0 12px 30px rgba(0, 0, 0, 0.15);
      width: 100%;
      max-width: 400px;
      text-align: center;
      animation: slideUp 0.6s ease;
    }

    .card h2 {
      color: #7b1fa2;
      margin-bottom: 30px;
    }

    input[type="text"], input[type="password"], input[type="email"], input[type="tel"] {
      width: 100%;
      padding: 12px 15px;
      margin: 10px 0;
      border: 1px solid #ccc;
      border-radius: 8px;
      transition: border-color 0.3s ease, box-shadow 0.3s ease;
    }

    input:focus {
      border-color: #7b1fa2;
      box-shadow: 0 0 5px rgba(123, 31, 162, 0.4);
      outline: none;
    }

    .btn {
      margin-top: 20px;
      padding: 12px 25px;
      background-color: #7b1fa2;
      color: white;
      border: none;
      font-weight: bold;
      border-radius: 8px;
      cursor: pointer;
      transition: background-color 0.3s ease;
    }

    .btn:hover {
      background-color: #4a0072;
    }
    
    .link {
      margin-top: 20px;
      text-align: center;
    }

    .link a {
      color: #0097a7;
      text-decoration: none;
      transition: color 0.3s;
    }

    .link a:hover {
      color: #004d40;
    }

    @keyframes fadeIn {
      from { opacity: 0; }
      to { opacity: 1; }
    }

    @keyframes slideUp {
      from { transform: translateY(40px); opacity: 0; }
      to { transform: translateY(0); opacity: 1; }
    }
  </style>
</head>
<body>

  <div class="card">
    <h2>📝 Create Account</h2>
    <form action="/register" method="post">
      <input name="username" type="text" placeholder="Username" required />
      <input name="password" type="password" placeholder="Password" required />
      <input name="email" type="email" placeholder="Email" required />
      <input name="phoneNumber" type="tel" placeholder="Phone Number" required />
      <button class="btn">Register</button>
    </form>
    <div class="link">
      <p>Already registered? <a href="/login">Login</a></p>
    </div>
  </div>

</body>
</html>
