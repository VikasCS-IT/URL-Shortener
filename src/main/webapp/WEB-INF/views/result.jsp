<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Shortened URL</title>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(to right, #8e2de2, #4a00e0);
            color: white;
            text-align: center;
            padding: 40px;
        }
        .container{
        	border: 5px solid green;
        	padding:20px;
        	margin: 0 220px 0 220px;
        	border-radius: 20px;
        }
        a {
            color: #ffd700;
            font-size: 1.2em;
        }
        button {
            margin: 10px;
            padding: 10px 20px;
            background-color: #00c6ff;
            border: none;
            color: white;
            font-size: 1em;
            border-radius: 5px;
            cursor: pointer;
        }
        button:hover {
            background-color: #0072ff;
        }
        img {
            margin-top: 20px;
            border: 3px solid white;
            border-radius: 10px;
        }
        .actions {
            margin-top: 20px;
        }
    </style>
</head>
<body>
	<div class="container">
    <h2>Your shortened URL:</h2>
    <a id="shortUrl" href="${shortUrl}" target="_blank">${shortUrl}</a><br>

    <div class="actions">
        <button onclick="copyToClipboard()">📋 Copy</button>
        <button onclick="downloadQR()">⬇️ Download QR</button><br>

        <a id="whatsapp-share" target="_blank">
            <button>📱 Share on WhatsApp</button>
        </a>
        <a id="email-share" target="_blank">
            <button>📧 Share via Email</button>
        </a>
        <a id="linkedin-share" target="_blank">
            <button>🔗 Share on LinkedIn</button>
        </a>
    </div>

    <h3>QR Code:</h3>
    <img id="qrImage" src="${qrUrl}" alt="QR Code" />

    <div style="margin-top: 30px;">
        <a href="/dashboard"><button>📊 Go to Dashboard</button></a>
        <a href="/"><button>➕ Generate New URL</button></a>
    </div>

	</div>
    <script>
        function copyToClipboard() {
            const el = document.createElement("textarea");
            el.value = window.location.origin + document.getElementById("shortUrl").getAttribute("href");
            document.body.appendChild(el);
            el.select();
            document.execCommand("copy");
            document.body.removeChild(el);
            alert("Copied to clipboard!");
        }

        function downloadQR() {
            const link = document.createElement('a');
            link.href = document.getElementById("qrImage").src;
            link.download = 'qr_code.png';
            document.body.appendChild(link);
            link.click();
            document.body.removeChild(link);
        }

        // Dynamic sharing links
        const fullUrl = encodeURIComponent("http://localhost:8080${shortUrl}");
        const text = encodeURIComponent("Check out this short link:");

        document.getElementById("whatsapp-share").href = `https://wa.me/?text=${text}%20${fullUrl}`;
        document.getElementById("email-share").href = `mailto:?subject=Your Shortened Link&body=${text}%20${fullUrl}`;
        document.getElementById("linkedin-share").href = `https://www.linkedin.com/sharing/share-offsite/?url=${fullUrl}`;
    </script>

</body>
</html>
