<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Welcome to Support Portal</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(135deg, #c3ecf7, #f0f4f8);
            height: 100vh;
            overflow: hidden;
        }

        .container {
            position: relative;
            top: 50%;
            transform: translateY(-50%);
            max-width: 600px;
            margin: auto;
            background-color: #ffffff;
            padding: 40px;
            border-radius: 16px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.1);
            text-align: center;
        }

        h1 {
            font-size: 2.5rem;
            margin-bottom: 20px;
            animation: fadeInDown 1s ease;
        }

        .lead {
            font-size: 1.2rem;
            margin-bottom: 30px;
            animation: fadeInUp 1s ease;
        }

        .btn-custom {
            margin: 10px;
            padding: 12px 24px;
            font-size: 18px;
            border-radius: 8px;
            transition: transform 0.2s ease;
        }

        .btn-custom:hover {
            transform: scale(1.05);
        }

        @keyframes fadeInDown {
            from { opacity: 0; transform: translateY(-20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        @keyframes fadeInUp {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .emoji-bg {
            position: absolute;
            font-size: 4rem;
            opacity: 0.1;
            animation: float 10s infinite linear;
        }

        .emoji-bg:nth-child(1) { top: 10%; left: 5%; }
        .emoji-bg:nth-child(2) { top: 80%; left: 10%; }
        .emoji-bg:nth-child(3) { top: 40%; left: 85%; }
        .emoji-bg:nth-child(4) { top: 70%; left: 70%; }

        @keyframes float {
            0% { transform: translateY(0); }
            50% { transform: translateY(-20px); }
            100% { transform: translateY(0); }
        }
    </style>
</head>
<body>

<div class="emoji-bg">💬</div>
<div class="emoji-bg">🛠️</div>
<div class="emoji-bg">📞</div>
<div class="emoji-bg">📊</div>

<div class="container">
    <h1>🙌 Welcome to the Support Portal</h1>
    <p class="lead">Please choose an option to continue:</p>
    <a href="loginPage" class="btn btn-primary btn-custom">🔐 Login</a>
    <a href="registerPage" class="btn btn-success btn-custom">📝 Register</a>
</div>

</body>
</html>