<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>


<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Dashboard - My Short URLs</title>
  <style>
    body {
      font-family: 'Segoe UI', sans-serif;
      background: linear-gradient(135deg, #f0f8ff, #e0f7fa);
      margin: 0;
      padding: 30px;
      animation: fadeIn 1s ease;
    }

    h2 {
      text-align: center;
      color: #333;
      margin-bottom: 30px;
    }

    table {
      width: 100%;
      border-collapse: collapse;
      box-shadow: 0 4px 10px rgba(0,0,0,0.1);
      background-color: white;
      border-radius: 10px;
      overflow: hidden;
      animation: slideIn 0.8s ease;
    }

    th, td {
      padding: 14px 20px;
      text-align: center;
    }

    th {
      background: #00bcd4;
      color: white;
      text-transform: uppercase;
      letter-spacing: 1px;
    }

    tr:nth-child(even) {
      background-color: #f4f8fb;
    }

    tr:hover {
      background-color: #e0f7fa;
      transition: background-color 0.3s ease;
    }

    button {
      background-color: #009688;
      color: white;
      border: none;
      padding: 8px 12px;
      border-radius: 5px;
      cursor: pointer;
      transition: background-color 0.3s ease;
    }

    button:hover {
      background-color: #00796b;
    }

    img {
      border-radius: 8px;
      transition: transform 0.3s ease;
    }

    img:hover {
      transform: scale(1.1);
    }

    @keyframes fadeIn {
      from { opacity: 0; transform: translateY(20px); }
      to { opacity: 1; transform: translateY(0); }
    }

    @keyframes slideIn {
      from { opacity: 0; transform: translateX(-30px); }
      to { opacity: 1; transform: translateX(0); }
    }

    .container {
      max-width: 1200px;
      margin: auto;
    }
  </style>
</head>
<body>

<div class="container">
	<div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px;">
    <div>
        <button onclick="window.location.href='/'" style="padding: 10px 20px; background: #28a745; color: white; border: none; border-radius: 5px; cursor: pointer;">
            ➕ Generate New Short URL
        </button>
    </div>
    <div>
        <form action="/logout" method="post" style="display: inline;">
            <button style="padding: 10px 20px; background: #dc3545; color: white; border: none; border-radius: 5px; cursor: pointer;">
                🔒 Logout
            </button>
        </form>
    </div>
</div>
	
  <h2>🔗 Active Shortened URLs</h2>

<table class="styled-table">
  <tr>
    <th>Original</th>
    <th>Short</th>
    <th>QR</th>
    <th>Copy</th>
    <th>Clicks</th>
    <th>Expires</th>
  </tr>
  <c:forEach var="url" items="${activeUrls}">
    <tr>
      <td><a href="${url.originalUrl}" target="_blank">${url.originalUrl}</a></td>
      <td><a href="/s/${url.shortCode}" target="_blank">/s/${url.shortCode}</a></td>
      <td><img width="80" src="https://api.qrserver.com/v1/create-qr-code/?size=100x100&data=http://localhost:8080/s/${url.shortCode}" /></td>
      <td><button onclick="navigator.clipboard.writeText('http://localhost:8080/s/${url.shortCode}')">Copy</button></td>
      <td>${url.clickCount}</td>
      <td>${url.expiresAt}</td>
    </tr>
  </c:forEach>
  <c:if test="${empty activeUrls}">
	  <tr>
	    <td colspan="6" style="text-align: center;">No active URLs found.</td>
	  </tr>
  </c:if>
  
</table>

<h2 style="margin-top: 40px; marging-bottum:20px;">Archived (Expired) Shortened URLs</h2>
<marquee style = "color:red;">IMPORTANT: Delete archived URLs after every 30 days of expired</marquee>
<table class="styled-table archived">
  <tr>
    <th>Original</th>
    <th>Short</th>
    <th>QR</th>
    <th>Clicks</th>
    <th>Expired At</th>
  </tr>
  <c:forEach var="url" items="${expiredUrls}">
    <tr>
      <td><a href="${url.originalUrl}" target="_blank">${url.originalUrl}</a></td>
      <td><a href="/s/${url.shortCode}" target="_blank">/s/${url.shortCode}</a></td>
      <td><img width="80" src="https://api.qrserver.com/v1/create-qr-code/?size=100x100&data=http://localhost:8080/s/${url.shortCode}" /></td>
      <td>${url.clickCount}</td>
      <td>${url.expiresAt}</td>
    </tr>
  </c:forEach>
  <c:if test="${empty expiredUrls}">
	  <tr>
	    <td colspan="5" style="text-align: center;">No expired URLs found.</td>
	  </tr>
  </c:if>
  
</table>

</div>

<script>
  function copyToClipboard(code) {
    const text = "http://localhost:8080/s/" + code;
    navigator.clipboard.writeText(text).then(() => {
      alert("Copied: " + text);
    }).catch(err => {
      console.error("Failed to copy: ", err);
    });
  }
</script>

</body>
</html>
