<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>🎧 Agent Dashboard</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(135deg, #c3ecf7, #f0f4f8);
            overflow-x: hidden;
        }

        h2 {
            font-size: 2rem;
            font-weight: 600;
            color: #0d6efd;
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

        .feedback-box {
            background-color: #ffffff;
            border-radius: 16px;
            padding: 20px;
            margin-bottom: 30px;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.05);
        }

        .feedback {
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

<div class="emoji-bg">🎧</div>
<div class="emoji-bg">📞</div>
<div class="emoji-bg">💬</div>
<div class="emoji-bg">📈</div>

<div class="container py-4">
    <h2>🎧 Customer Service Agent Dashboard</h2>

    <!-- KPI Row -->
    <div class="row g-4">
        <div class="col-md-4">
            <div class="kpi-box h-100">
                <h5>📞 Calls</h5>
                <p>Total: <span class="highlight highlight-green">${callsTotal}</span></p>
                <p>AHT (Individual): <span class="highlight">${callsAHTIndividual}</span></p>
                <p>AHT (Team): <span class="highlight">${callsAHTTeam}</span></p>
            </div>
        </div>
        <div class="col-md-4">
            <div class="kpi-box h-100">
                <h5>💬 Chats</h5>
                <p>Total: <span class="highlight highlight-green">${chatsTotal}</span></p>
                <p>AHT (Individual): <span class="highlight">${chatsAHTIndividual}</span></p>
                <p>AHT (Team): <span class="highlight">${chatsAHTTeam}</span></p>
            </div>
        </div>
        <div class="col-md-4">
            <div class="kpi-box h-100">
                <h5>🎫 Tickets</h5>
                <p>Total: <span class="highlight highlight-green">${ticketsTotal}</span></p>
                <p>AHT (Individual): <span class="highlight">${ticketsAHTIndividual}</span></p>
                <p>AHT (Team): <span class="highlight">${ticketsAHTTeam}</span></p>
            </div>
        </div>
    </div>

    <!-- CSAT -->
    <div class="row g-4 mt-4">
        <div class="col-md-6">
            <div class="kpi-box h-100">
                <h5>🌟 CSAT Score</h5>
                <p>Score: <span class="highlight highlight-green">${csatScore}%</span></p>
                <p>Agent: <strong>${agentName}</strong></p>
            </div>
        </div>
        <div class="col-md-6">
            <div class="kpi-box h-100">
                <h5>📈 Escalation Rate</h5>
                <canvas id="escalationChart" height="100"></canvas>
            </div>
        </div>
    </div>

    <!-- Feedback -->
    <div class="section-title mt-5">💬 Latest Customer Feedback</div>
    <div class="feedback-box">
        <c:forEach var="feedback" items="${feedbackList}">
            <div class="feedback">🗣️ "${feedback.text}" <small>– ${feedback.customer}</small></div>
        </c:forEach>
    </div>
</div>

<!-- Chart.js -->
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
<script>
    const ctx = document.getElementById('escalationChart').getContext('2d');
    const escalationChart = new Chart(ctx, {
        type: 'line',
        data: {
            labels: ${escalationLabels},
            datasets: [{
                label: 'Escalation Rate',
                data: ${escalationData},
                borderColor: '#dc3545',
                backgroundColor: 'rgba(220,53,69,0.1)',
                fill: true
            }]
        },
        options: {
            responsive: true,
            plugins: { legend: { position: 'bottom' } }
        }
    });
</script>
</body>
</html>