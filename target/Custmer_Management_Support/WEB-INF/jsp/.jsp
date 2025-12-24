<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>📊 Customer Support Dashboard</title>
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

        .section-title {
            margin-top: 40px;
            margin-bottom: 20px;
            font-size: 1.5rem;
            font-weight: 600;
            color: #343a40;
        }

        .metric-box {
            background-color: #ffffff;
            border-radius: 16px;
            padding: 20px;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.05);
            transition: transform 0.2s ease;
            animation: fadeInUp 1s ease;
        }

        .metric-box:hover {
            transform: translateY(-2px);
        }

        .metric-box h5 {
            color: #343a40;
            margin-bottom: 15px;
            font-weight: 500;
        }

        .feedback {
            font-style: italic;
            margin-bottom: 10px;
            color: #495057;
        }

        .agent-online {
            color: #198754;
            font-weight: 500;
        }

        .agent-offline {
            color: #6c757d;
            font-weight: 500;
        }

        .highlight-red {
            color: #dc3545;
            font-weight: bold;
        }

        .highlight-green {
            color: #198754;
            font-weight: bold;
        }

        .highlight-yellow {
            color: #ffc107;
            font-weight: bold;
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

<div class="emoji-bg">📊</div>
<div class="emoji-bg">💬</div>
<div class="emoji-bg">👥</div>
<div class="emoji-bg">🎫</div>

<div class="container py-4">
    <h2>📊 Customer Support Ticketing System</h2>

    <!-- Metrics Row -->
    <div class="row g-4">
        <div class="col-md-3">
            <div class="metric-box h-100">
                <h5>🎫 Live Tickets</h5>
                <p>Open: <strong class="highlight-red">🔴 ${openTickets}</strong></p>
                <p>Unassigned: <strong class="highlight-red">⚠️ ${unassignedTickets}</strong></p>
            </div>
        </div>
        <div class="col-md-3">
            <div class="metric-box h-100">
                <h5>⏱️ Response Time</h5>
                <p>Avg: <strong>🕒 ${avgResponseTime} mins</strong></p>
                <p class="highlight-yellow">⚡ ${responseChange}% faster than yesterday</p>
                <p class="highlight-green">✅ ${slaCompliance}% within SLA</p>
            </div>
        </div>
        <div class="col-md-3">
            <div class="metric-box h-100">
                <h5>😊 Customer Satisfaction</h5>
                <p>Today: <strong class="highlight-green">🌟 ${csatToday}%</strong></p>
                <p>Average: <strong>📈 ${csatAverage}%</strong></p>
            </div>
        </div>
        <div class="col-md-3">
            <div class="metric-box h-100">
                <h5>🏆 Top Solvers</h5>
                <ul class="list-unstyled mb-0">
                    <c:forEach var="solver" items="${topSolvers}">
                        <li>👤 ${solver.name}: ${solver.count} tickets</li>
                    </c:forEach>
                </ul>
            </div>
        </div>
    </div>

    <!-- Ticket Trends -->
    <div class="section-title">📈 Ticket Trends</div>
    <div class="metric-box">
        <canvas id="ticketTrendChart" height="100"></canvas>
    </div>

    <!-- Customer Feedback -->
    <div class="section-title">💬 Customer Feedback</div>
    <div class="metric-box">
        <c:forEach var="comment" items="${feedbackList}">
            <div class="feedback">🗣️ "${comment.text}" <small>(${comment.timeAgo})</small></div>
        </c:forEach>
    </div>

    <!-- Agent Status -->
    <div class="section-title">👥 Agent Status</div>
    <div class="row g-4">
        <div class="col-md-6">
            <div class="metric-box h-100">
                <h5>🟢 Online Agents</h5>
                <ul class="list-unstyled mb-0">
                    <c:forEach var="agent" items="${onlineAgents}">
                        <li class="agent-online">✅ ${agent.name} – ${agent.status}</li>
                    </c:forEach>
                </ul>
            </div>
        </div>
        <div class="col-md-6">
            <div class="metric-box h-100">
                <h5>⚫ Offline Agents</h5>
                <ul class="list-unstyled mb-0">
                    <c:forEach var="agent" items="${offlineAgents}">
                        <li class="agent-offline">🚫 ${agent.name}</li>
                    </c:forEach>
                </ul>
            </div>
        </div>
    </div>
</div>

<!-- Chart.js for Ticket Trends -->
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
<script>
    const ctx = document.getElementById('ticketTrendChart').getContext('2d');
    const ticketTrendChart = new Chart(ctx, {
        type: 'line',
        data: {
            labels: ${trendLabels},
            datasets: [
                {
                    label: 'New Tickets',
                    data: ${newTickets},
                    borderColor: '#0d6efd',
                    backgroundColor: 'rgba(13,110,253,0.1)',
                    fill: true
                },
                {
                    label: 'Closed Tickets',
                    data: ${closedTickets},
                    borderColor: '#198754',
                    backgroundColor: 'rgba(25,135,84,0.1)',
                    fill: true
                }
            ]
        },
        options: {
            responsive: true,
            plugins: { legend: { position: 'bottom' } }
        }
    });
</script>
</body>
</html>