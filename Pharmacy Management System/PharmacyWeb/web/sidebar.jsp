<%@ page contentType="text/html;charset=UTF-8" %>

<%
    String role = (String) session.getAttribute("role");
    boolean isAdmin = "admin".equalsIgnoreCase(role);
%>

<div class="sidebar">

    <!-- Logo -->
    <div class="sidebar-logo">
        <h2>💊 Pharmacy</h2>
        <p>Management System</p>
    </div>

    <!-- Menu -->
    <div class="sidebar-menu">

        <!-- Dashboard -->
        <a href="dashboard.jsp" class="sidebar-link">
            <span>🏠</span>
            <span>Dashboard</span>
        </a>

        <!-- Medicines -->
        <a href="MedicineServlet?action=list" class="sidebar-link">
            <span>💊</span>
            <span>Medicines</span>
        </a>

        <!-- Sales -->
        <a href="add-sale.jsp" class="sidebar-link">
            <span>🛒</span>
            <span>Sales</span>
        </a>

        <!-- Sales List -->
        <a href="sales.jsp" class="sidebar-link">
            <span>📋</span>
            <span>Sales List</span>
        </a>

        <% if (isAdmin) { %>

            <!-- Admin only -->
            <a href="notice.jsp" class="sidebar-link">
                <span>🔔</span>
                <span>Notice</span>
            </a>

            <a href="LogoutServlet" class="sidebar-link logout-link">
                <span>🚪</span>
                <span>Admin Logout</span>
            </a>

        <% } else { %>

            <!-- Client -->
            <a href="login.jsp" class="sidebar-link">
                <span>🔐</span>
                <span>Admin Login</span>
            </a>

        <% } %>

        <!-- System Status -->
        <a href="system-status.jsp" class="sidebar-link">
            <span>🟢</span>
            <span>System Status</span>
        </a>

    </div>

</div>
