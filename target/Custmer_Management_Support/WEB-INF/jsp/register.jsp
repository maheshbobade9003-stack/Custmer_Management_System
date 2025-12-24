<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>📝 Register</title>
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

        .form-container {
            max-width: 600px;
            margin: 60px auto;
            background-color: #ffffff;
            padding: 30px;
            border-radius: 16px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.1);
            animation: fadeInUp 1s ease;
        }

        h2 {
            text-align: center;
            margin-bottom: 30px;
            font-size: 2rem;
        }

        input, select {
            margin-bottom: 15px;
        }

        .btn-register {
            width: 100%;
            padding: 12px;
            font-size: 18px;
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

<div class="emoji-bg">📝</div>
<div class="emoji-bg">👤</div>
<div class="emoji-bg">📱</div>
<div class="emoji-bg">🛡️</div>

<div class="form-container">
    <h2>📝 Register</h2>

    <form action="register" method="post">
        <input type="text" name="name" class="form-control" placeholder="👤 Full Name" required />
        <input type="email" name="email" class="form-control" placeholder="📧 Email Address" required />
       
        <input type="text" name="phone" class="form-control" placeholder="📱 Mobile Number" required />
        <input type="text" name="address" class="form-control" placeholder="🏠 Address" />
        <input type="date" name="dob" class="form-control" placeholder="🎂 Date of Birth" />

        <select name="gender" class="form-select">
            <option value="">⚧️ Gender</option>
            <option value="Male">♂️ Male</option>
            <option value="Female">♀️ Female</option>
            <option value="Other">⚧️ Other</option>
        </select>

        <select name="role" class="form-select" required>
            <option value="">🎭 Select Role</option>
            <option value="USER">👥 User</option>
            <option value="AGENT">🧑‍💼 Agent</option>
            <option value="ADMIN">🛡️ Admin</option>
        </select>

        <button type="submit" class="btn btn-success btn-register">✅ Submit Registration</button>
    </form>
</div>

</body>
</html>