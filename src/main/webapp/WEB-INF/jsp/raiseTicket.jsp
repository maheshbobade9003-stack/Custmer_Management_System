<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>
<!DOCTYPE html>
<html>
<head>
    <title>📝 Raise Ticket</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>
<body style="background: linear-gradient(135deg, #fceabb, #f8b500); font-family: 'Segoe UI', sans-serif;">

<div class="container py-5">
    <h2 class="text-center text-dark mb-4">📝 Raise a New Ticket</h2>

    <form:form modelAttribute="ticketEntity" action="raiseTicketForm" method="post" class="bg-white p-4 rounded shadow-sm">
        <!-- Email (auto-filled) -->
        <div class="mb-3">
            <label for="email" class="form-label">📧 Your Email</label>
            <form:input path="email" cssClass="form-control" value="${ticketEntity.email}" readonly="true"/>
        </div>

        <!-- Subject -->
        <div class="mb-3">
            <label for="subject" class="form-label">🎯 Subject</label>
            <form:input path="subject" cssClass="form-control" required="true"/>
        </div>

        <!-- Description -->
        <div class="mb-3">
            <label for="description" class="form-label">📝 Description</label>
            <form:textarea path="description" cssClass="form-control" rows="4" required="true"/>
        </div>

        <!-- Priority -->
        <div class="mb-3">
            <label for="priority" class="form-label">🚦 Priority</label>
            <form:select path="priority" cssClass="form-select" required="true">
                <form:option value="" label="-- Select Priority --"/>
                <form:option value="LOW" label="🟢 Low"/>
                <form:option value="MEDIUM" label="🟡 Medium"/>
                <form:option value="HIGH" label="🔴 High"/>
            </form:select>
        </div>

        <!-- Category -->
        <div class="mb-3">
            <label for="category" class="form-label">🗂️ Category</label>
            <form:select path="category" cssClass="form-select" required="true">
                <form:option value="" label="-- Select Category --"/>
                <form:option value="TECHNICAL" label="💻 Technical"/>
                <form:option value="BILLING" label="💰 Billing"/>
                <form:option value="FEEDBACK" label="💬 Feedback"/>
                <form:option value="OTHER" label="📁 Other"/>
            </form:select>
        </div>

        <!-- Contact Method -->
        <div class="mb-3">
            <label for="contactMethod" class="form-label">📞 Preferred Contact Method</label>
            <form:select path="contactMethod" cssClass="form-select" required="true">
                <form:option value="" label="-- Select Method --"/>
                <form:option value="EMAIL" label="📧 Email"/>
                <form:option value="PHONE" label="📱 Phone"/>
                <form:option value="CHAT" label="💬 Chat"/>
            </form:select>
        </div>

        <!-- Status -->
        <div class="mb-3">
            <label for="status" class="form-label">📌 Status</label>
            <form:select path="status" cssClass="form-select" required="true">
                <form:option value="" label="-- Select Status --"/>
                <form:option value="OPEN" label="🟢 Open"/>
                <form:option value="CLOSED" label="🔒 Closed"/>
            </form:select>
        </div>

        <!-- Submit -->
        <button type="submit" class="btn btn-warning w-100">🚀 Submit Ticket</button>
    </form:form>
</div>

</body>
</html>