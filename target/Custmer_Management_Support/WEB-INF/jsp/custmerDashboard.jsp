<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>😊 Customer Dashboard</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(135deg, #fceabb, #f8b500);
            overflow-x: hidden;
        }

        h2 {
            font-size: 2rem;
            font-weight: 600;
            color: #fd7e14;
            margin-bottom: 30px;
            animation: fadeInDown 1s ease;
        }

        .kpi-box {
            background-color: #ffffff;
            border-radius: 16px;
            padding: 20px;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.05);
            transition: transform 0.2s ease;
            animation: fadeInUp 1s ease;
        }

        .kpi-box:hover {
            transform: translateY(-2px);
        }

        .kpi-box h5 {
            font-weight: 500;
            color: #343a40;
            margin-bottom: 10px;
        }

        .update-box {
            background-color: #ffffff;
            border-radius: 16px;
            padding: 20px;
            margin-bottom: 30px;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.05);
        }

        .update {
            font-style: italic;
            margin-bottom: 10px;
            color: #495057;
        }

        .highlight {
            font-weight: bold;
        }

        .highlight-red { color: #dc3545; }
        .highlight-green { color: #198754; }
        .highlight-yellow { color: #ffc107; }

        .section-title {
            font-size: 1.5rem;
            font-weight: 600;
            color: #343a40;
            margin-bottom: 20px;
            animation: fadeInDown 1s ease;
        }

        @keyframes fadeInUp {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        @keyframes fadeInDown {
            from { opacity: 0; transform: translateY(-20px); }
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

<div class="emoji-bg">😊</div>
<div class="emoji-bg">📩</div>
<div class="emoji-bg">✅</div>
<div class="emoji-bg">📊</div>

<div class="container py-4">
    <h2>😊 Welcome, ${customerName}!</h2>

    <!-- Ticket Summary -->
    <div class="row g-4">
        <div class="col-md-6">
            <div class="kpi-box h-100">
                <h5>🎫 Open Tickets</h5>
                <p>Count: <span class="highlight highlight-red">${openTickets}</span></p>
            </div>
        </div>
        <div class="col-md-6">
            <div class="kpi-box h-100">
                <h5>✅ Closed Tickets</h5>
                <p>Count: <span class="highlight highlight-green">${closedTickets}</span></p>
                <p>Last Closed: <span class="highlight">${lastClosedDate}</span></p>
            </div>
        </div>
    </div>

    <!-- Action Buttons -->
    <div class="text-center mt-4">
        <form action="getRaiseTicketForm" style="display:inline-block;">
            <button type="submit" class="btn btn-dark btn-lg shadow-sm me-2">
                📝 Raise New Ticket
            </button>
        </form>

        <form action="getUpdateTicketForm" style="display:inline-block;">
            <button type="submit" class="btn btn-success btn-lg shadow-sm">
                🔄 Update Existing Ticket
            </button>
        </form>
         <form action="getDeleteTicketForm" style="display:inline-block;">
        <button type="submit" class="btn btn-danger btn-lg shadow-sm">
            🗑️ Delete Ticket
        </button>
    </form>
        
    </div>

    <!-- Recent Updates Placeholder -->
    <div class="section-title mt-5">📩 Recent Ticket Updates</div>
    <div class="update-box">
        <p class="text-muted">Recent updates are currently not available.</p>
    </div>
</div>

</body>
</html>