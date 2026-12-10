<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List" %>

<%
    List<String> notices =
            (List<String>) request.getAttribute(
                    "adminNotices"
            );

    if (notices == null) {
        notices = new java.util.ArrayList<String>();
    }
%>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>PharmaCare - Admin Notices</title>

    <style>

        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: "Segoe UI", Arial, sans-serif;
            background: #f4f7fb;
            color: #263b50;
        }

        /* ================================
           SIDEBAR
           ================================ */

        .sidebar {

            position: fixed;

            left: 0;
            top: 0;
            bottom: 0;

            width: 245px;

            background: white;

            border-right: 1px solid #e6edf3;

            padding: 25px 16px;

            box-shadow:
                5px 0 25px rgba(35,55,80,0.04);
        }

        .brand {

            display: flex;

            align-items: center;

            gap: 12px;

            padding: 5px 10px 28px;

            border-bottom: 1px solid #edf1f5;

            margin-bottom: 25px;
        }

        .brand-icon {

            width: 44px;
            height: 44px;

            border-radius: 13px;

            display: flex;

            align-items: center;
            justify-content: center;

            background:
                linear-gradient(
                    135deg,
                    #238b62,
                    #22a579
                );

            color: white;

            font-size: 22px;
        }

        .brand-text h2 {

            margin: 0;

            font-size: 18px;

            color: #173f5f;
        }

        .brand-text span {

            display: block;

            margin-top: 3px;

            font-size: 10px;

            color: #91a0ae;
        }

        .menu-title {

            padding: 0 12px;

            margin-bottom: 10px;

            font-size: 10px;

            font-weight: 700;

            color: #9aa7b4;

            letter-spacing: 1px;
        }

        .menu {

            display: flex;

            flex-direction: column;

            gap: 6px;
        }

        .menu-item {

            display: flex;

            align-items: center;

            gap: 12px;

            padding: 13px 14px;

            border-radius: 11px;

            text-decoration: none;

            color: #607080;

            font-size: 13px;

            font-weight: 600;
        }

        .menu-item:hover {

            background: #f1f8f5;

            color: #20845c;
        }

        .menu-item.active {

            background: #e8f7f0;

            color: #188153;

            font-weight: 700;
        }

        .menu-icon {

            width: 30px;
            height: 30px;

            display: flex;

            align-items: center;
            justify-content: center;

            border-radius: 8px;

            background: #f4f7fa;
        }

        /* ================================
           MAIN
           ================================ */

        .main {

            margin-left: 245px;

            min-height: 100vh;

            padding: 35px;
        }

        .content {

            max-width: 1200px;

            margin: auto;
        }

        .topbar {

            display: flex;

            justify-content: space-between;

            align-items: center;

            margin-bottom: 25px;
        }

        h1 {

            margin: 0;

            color: #173f5f;

            font-size: 30px;
        }

        .subtitle {

            margin-top: 7px;

            color: #8593a1;

            font-size: 13px;
        }

        .clear-btn {

            border: none;

            background: #d04444;

            color: white;

            padding: 11px 18px;

            border-radius: 9px;

            font-size: 12px;

            font-weight: 700;

            cursor: pointer;
        }

        .clear-btn:hover {

            background: #b93434;
        }

        /* ================================
           NOTICE CARD
           ================================ */

        .card {

            background: white;

            border: 1px solid #e5ecf2;

            border-radius: 17px;

            box-shadow:
                0 7px 25px
                rgba(35,55,80,0.05);

            overflow: hidden;
        }

        .card-header {

            padding: 20px;

            border-bottom: 1px solid #edf1f5;

            display: flex;

            justify-content: space-between;

            align-items: center;
        }

        .card-title {

            font-size: 16px;

            font-weight: 700;

            color: #294861;
        }

        .count {

            background: #fff3e0;

            color: #c47700;

            padding: 6px 11px;

            border-radius: 20px;

            font-size: 10px;

            font-weight: 700;
        }

        .notice-list {

            padding: 20px;
        }

        .notice {

            display: flex;

            align-items: flex-start;

            gap: 15px;

            padding: 17px;

            margin-bottom: 12px;

            border: 1px solid #f0e2c7;

            background: #fffaf1;

            border-radius: 12px;
        }

        .notice:last-child {

            margin-bottom: 0;
        }

        .notice-icon {

            width: 40px;
            height: 40px;

            min-width: 40px;

            display: flex;

            align-items: center;
            justify-content: center;

            border-radius: 10px;

            background: #fff0d2;

            font-size: 19px;
        }

        .notice-text {

            color: #6b5940;

            font-size: 13px;

            line-height: 1.6;
        }

        .notice-title {

            font-weight: 700;

            color: #8b5e14;

            margin-bottom: 3px;
        }

        .empty {

            text-align: center;

            padding: 70px 20px;
        }

        .empty-icon {

            width: 65px;
            height: 65px;

            margin: auto;

            display: flex;

            align-items: center;
            justify-content: center;

            border-radius: 18px;

            background: #eef5ff;

            font-size: 28px;
        }

        .empty h3 {

            margin: 16px 0 6px;

            color: #334e68;

            font-size: 17px;
        }

        .empty p {

            margin: 0;

            color: #8a98a8;

            font-size: 12px;
        }

        @media(max-width:800px) {

            .sidebar {
                width: 70px;
            }

            .brand-text,
            .menu-title,
            .menu-item span:not(.menu-icon) {
                display: none;
            }

            .main {
                margin-left: 70px;
                padding: 20px;
            }

            .topbar {
                align-items: flex-start;
                flex-direction: column;
                gap: 15px;
            }

            .clear-btn {
                width: 100%;
            }
        }

    </style>

</head>

<body>

<!-- ================================
     SIDEBAR
     ================================ -->

<aside class="sidebar">

    <div class="brand">

        <div class="brand-icon">
            💊
        </div>

        <div class="brand-text">

            <h2>PharmaCare</h2>

            <span>
                PHARMACY MANAGEMENT
            </span>

        </div>

    </div>

    <div class="menu-title">
        MAIN MENU
    </div>

    <nav class="menu">

        <a
            href="<%=request.getContextPath()%>/DashboardServlet"
            class="menu-item">

            <span class="menu-icon">
                🏠
            </span>

            <span>
                Dashboard
            </span>

        </a>

        <a
            href="<%=request.getContextPath()%>/MedicineServlet"
            class="menu-item">

            <span class="menu-icon">
                💊
            </span>

            <span>
                Medicines
            </span>

        </a>

        <a
            href="<%=request.getContextPath()%>/AddSaleServlet"
            class="menu-item">

            <span class="menu-icon">
                🛒
            </span>

            <span>
                Sales
            </span>

        </a>

        <a
            href="<%=request.getContextPath()%>/SalesServlet"
            class="menu-item">

            <span class="menu-icon">
                📋
            </span>

            <span>
                Sales List
            </span>

        </a>

        <a
            href="<%=request.getContextPath()%>/AdminNoticeServlet"
            class="menu-item active">

            <span class="menu-icon">
                🔔
            </span>

            <span>
                Notices
            </span>

        </a>

    </nav>

</aside>


<!-- ================================
     MAIN
     ================================ -->

<main class="main">

<div class="content">

    <div class="topbar">

        <div>

            <h1>
                Admin Notices
            </h1>

            <div class="subtitle">
                Notifications about medicine searches
            </div>

        </div>

        <% if (!notices.isEmpty()) { %>

            <form
                method="post"
                action="<%=request.getContextPath()%>/AdminNoticeServlet">

                <input
                    type="hidden"
                    name="action"
                    value="clear">

                <button
                    type="submit"
                    class="clear-btn"
                    onclick="return confirm('Clear all notices?');">

                    🗑 Clear All

                </button>

            </form>

        <% } %>

    </div>


    <div class="card">

        <div class="card-header">

            <div class="card-title">
                Medicine Search Notices
            </div>

            <div class="count">

                <%=notices.size()%>
                Notice(s)

            </div>

        </div>


        <div class="notice-list">

        <% if (notices.isEmpty()) { %>

            <div class="empty">

                <div class="empty-icon">
                    🔔
                </div>

                <h3>
                    No Notices
                </h3>

                <p>
                    There are no medicine search notices yet.
                </p>

            </div>

        <% } else { %>

            <% for (int i = notices.size() - 1;
                    i >= 0;
                    i--) { %>

                <div class="notice">

                    <div class="notice-icon">
                        ⚠️
                    </div>

                    <div class="notice-text">

                        <div class="notice-title">
                            Medicine Search Alert
                        </div>

                        <%=notices.get(i)%>

                    </div>

                </div>

            <% } %>

        <% } %>

        </div>

    </div>

</div>

</main>

</body>

</html>