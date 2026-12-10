<%@ page contentType="text/html;charset=UTF-8" %>

<%@ page import="java.util.List" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="common.model.Notification" %>

<%
        String currentPage = request.getServletPath();

    boolean isAdmin =
            session != null
            && "admin".equalsIgnoreCase(
                    String.valueOf(
                            session.getAttribute("role")
                    )
            );

    List<Notification> notifications =
            (List<Notification>)
            request.getAttribute("notifications");

    if (notifications == null) {

        notifications =
                new ArrayList<>();
    }
%>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <title>
        PharmaCare - Notices
    </title>

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">


    <style>

        * {
            box-sizing: border-box;
        }

        body {

            margin: 0;

            min-height: 100vh;

            font-family:
                "Segoe UI",
                Arial,
                sans-serif;

            background: #f4f7fb;

            color: #263b50;
        }

        /* =================================================
           SIDEBAR
           ================================================= */

        .sidebar {

            position: fixed;

            top: 0;
            left: 0;

            width: 245px;
            height: 100vh;

            background: white;

            border-right:
                1px solid #e6edf3;

            padding:
                25px 16px;

            box-shadow:
                5px 0 25px
                rgba(35,55,80,0.04);

            z-index: 1000;

            overflow-y: auto;

            display: flex;

            flex-direction: column;

        }


        /* =================================================
           RESET
           ================================================= */

        * {
            box-sizing: border-box;
        }


        html,
        body {
            margin: 0;
            padding: 0;
        }


        body {

            font-family:
                "Segoe UI",
                Arial,
                sans-serif;

            background: #f4f7fb;

            color: #263b50;

        }


        a {
            text-decoration: none;
        }


        /* =================================================
           SIDEBAR
           ================================================= */

        .sidebar {

            position: fixed;

            top: 0;
            left: 0;

            width: 245px;
            height: 100vh;

            background: white;

            border-right:
                1px solid #e6edf3;

            padding:
                25px 16px;

            box-shadow:
                5px 0 25px
                rgba(35,55,80,0.04);

            z-index: 1000;

            overflow-y: auto;

            display: flex;

            flex-direction: column;

        }


        /* =================================================
           BRAND
           ================================================= */

        .brand {

            display: flex;

            align-items: center;

            gap: 12px;

            padding:
                5px 10px 28px;

            border-bottom:
                1px solid #edf1f5;

            margin-bottom: 25px;

            flex-shrink: 0;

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

            flex-shrink: 0;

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


        /* =================================================
           MENU TITLE
           ================================================= */

        .menu-title {

            padding: 0 12px;

            margin-bottom: 10px;

            font-size: 10px;

            font-weight: 700;

            color: #9aa7b4;

            letter-spacing: 1px;

            flex-shrink: 0;

        }


        /* =================================================
           MENU
           ================================================= */

        .menu {

            display: flex;

            flex-direction: column;

            gap: 6px;

            flex-shrink: 0;

        }


        /* =================================================
           MENU ITEM
           ================================================= */

        .menu-item {

            display: flex;

            align-items: center;

            gap: 12px;

            padding: 13px 14px;

            border-radius: 11px;

            color: #607080;

            font-size: 13px;

            font-weight: 600;

            text-decoration: none;

            transition:
                all 0.2s ease;

        }


        .menu-item:hover {

            background: #eaf8f1;

            color: #188153;

            transform:
                translateX(3px);

        }


        /* =================================================
           ACTIVE MENU
           ================================================= */

        .menu-item.active {

            background: #eaf8f1;

            color: #188153;

        }


        /* =================================================
           MENU ICON
           ================================================= */

        .menu-icon {

            width: 30px;
            height: 30px;

            display: flex;

            align-items: center;

            justify-content: center;

            border-radius: 8px;

            background: #f4f7fa;

            flex-shrink: 0;

            font-size: 15px;

        }


        .menu-item:hover
        .menu-icon {

            background: white;

        }


        /* =================================================
           LOGOUT
           ================================================= */

        .logout-item:hover {

            background: #fff0f0;

            color: #dc3545;

        }


        .logout-item:hover
        .menu-icon {

            background: #ffe3e3;

        }


        /* =================================================
           SIDEBAR BOTTOM
           ================================================= */

        .sidebar-bottom {

            margin-top: auto;

            padding-top: 20px;

            flex-shrink: 0;

        }


        /* =================================================
           SYSTEM CARD
           ================================================= */

        .system-card {

            padding: 14px;

            border-radius: 12px;

            background:
                linear-gradient(
                    135deg,
                    #f0f8ff,
                    #f1faf6
                );

            border:
                1px solid #e3edf3;

        }


        .system-card-title {

            font-size: 11px;

            font-weight: 700;

            color: #486177;

            margin-bottom: 4px;

        }


        .system-card-text {

            font-size: 10px;

            color: #8b9aaa;

            line-height: 1.5;

        }


        /* =================================================
           MAIN
           ================================================= */

        .main {

            margin-left: 245px;

            min-height: 100vh;

            padding:
                30px 35px 45px;

        }


        .page {

            max-width: 1450px;

            margin: auto;

        }


        /* =================================================
           HEADER
           ================================================= */

        .header {

            display: flex;

            justify-content:
                space-between;

            align-items: center;

            margin-bottom: 24px;

        }


        .header h1 {

            margin: 0;

            font-size: 30px;

            color: #173f5f;

        }


        .header p {

            margin:
                7px 0 0;

            color: #8593a1;

            font-size: 13px;

        }


        /* =================================================
           NEW SALE BUTTON
           ================================================= */

        .add-btn {

            display: inline-flex;

            align-items: center;

            gap: 8px;

            padding:
                12px 18px;

            border-radius: 10px;

            background:
                linear-gradient(
                    135deg,
                    #258b5b,
                    #1f9b72
                );

            color: white;

            font-size: 13px;

            font-weight: 700;

            box-shadow:
                0 8px 20px
                rgba(37,139,91,0.20);

        }


        .add-btn:hover {

            transform:
                translateY(-1px);

            box-shadow:
                0 10px 24px
                rgba(37,139,91,0.25);

        }


        /* =================================================
           SUCCESS
           ================================================= */

        .success {

            padding:
                13px 16px;

            margin-bottom: 20px;

            border-radius: 10px;

            background: #eaf8f0;

            border:
                1px solid #cdebd9;

            color: #198754;

            font-size: 12px;

            font-weight: 600;

        }


        /* =================================================
           ERROR
           ================================================= */

        .error {

            padding:
                13px 16px;

            margin-bottom: 20px;

            border-radius: 10px;

            background: #fff0f0;

            border:
                1px solid #f2cccc;

            color: #dc3545;

            font-size: 12px;

            font-weight: 600;

        }


        /* =================================================
           STATISTICS
           ================================================= */

        .stats {

            display: grid;

            grid-template-columns:
                repeat(3, 1fr);

            gap: 17px;

            margin-bottom: 22px;

        }


        .stat-card {

            background: white;

            border:
                1px solid #e5ecf2;

            border-radius: 16px;

            padding:
                18px 20px;

            display: flex;

            align-items: center;

            gap: 14px;

            box-shadow:
                0 6px 22px
                rgba(35,55,80,0.04);

        }


        .stat-icon {

            width: 46px;
            height: 46px;

            border-radius: 12px;

            display: flex;

            align-items: center;

            justify-content: center;

            background: #edf8f3;

            font-size: 20px;

            flex-shrink: 0;

        }


        .stat-label {

            font-size: 10px;

            color: #8b99a7;

            font-weight: 700;

            letter-spacing: .5px;

        }


        .stat-value {

            margin-top: 4px;

            font-size: 22px;

            font-weight: 800;

            color: #294861;

        }


        /* =================================================
           TABLE CARD
           ================================================= */

        .table-card {

            background: white;

            border:
                1px solid #e5ecf2;

            border-radius: 17px;

            box-shadow:
                0 7px 25px
                rgba(35,55,80,0.05);

            overflow: hidden;

        }


        .table-header {

            padding:
                18px 20px;

            border-bottom:
                1px solid #edf1f5;

        }


        .table-title {

            color: #294861;

            font-size: 15px;

            font-weight: 700;

        }


        .table-subtitle {

            color: #8a98a7;

            font-size: 10px;

            margin-top: 4px;

        }


        .table-wrapper {

            width: 100%;

            overflow-x: auto;

        }


        table {

            width: 100%;

            min-width: 850px;

            border-collapse:
                collapse;

        }


        thead th {

            padding:
                13px 15px;

            background: #f8fafc;

            color: #748494;

            text-align: left;

            font-size: 10px;

            font-weight: 700;

            text-transform:
                uppercase;

            border-bottom:
                1px solid #e8edf2;

        }


        tbody td {

            padding:
                15px;

            color: #506274;

            font-size: 12px;

            border-bottom:
                1px solid #edf1f5;

            vertical-align:
                middle;

        }


        tbody tr:hover {

            background:
                #f9fcff;

        }


        /* =================================================
           TABLE CONTENT
           ================================================= */

        .row-number {

            color: #246bce;

            font-weight: 700;

        }


        .medicine {

            color: #294861;

            font-weight: 700;

            line-height: 1.6;

            white-space: normal;

            min-width: 280px;

        }


        .quantity {

            text-align: center;

            font-weight: 700;

        }


        .total {

            color: #198754;

            font-weight: 800;

        }


        /* =================================================
           PAYMENT
           ================================================= */

        .payment {

            display: inline-flex;

            padding:
                6px 10px;

            border-radius: 20px;

            font-size: 10px;

            font-weight: 700;

        }


        .cash {

            background: #eaf8f0;

            color: #198754;

        }


        .card {

            background: #edf5ff;

            color: #246bce;

        }


        .mobile {

            background: #f3edff;

            color: #7555c9;

        }


        .other {

            background: #f1f3f5;

            color: #687785;

        }


        /* =================================================
           EMPTY
           ================================================= */

        .empty {

            padding:
                65px 20px;

            text-align: center;

        }


        .empty-icon {

            font-size: 35px;

        }


        .empty h3 {

            color: #334e68;

            font-size: 17px;

        }


        .empty p {

            color: #8a98a8;

            font-size: 12px;

        }


        /* =================================================
           RESPONSIVE
           ================================================= */

        @media (max-width: 800px) {

            .sidebar {

                width: 68px;

                padding:
                    20px 8px;

            }


            .brand {

                justify-content:
                    center;

                padding-left: 0;

                padding-right: 0;

            }


            .brand-text,
            .menu-title {

                display: none;

            }


            .menu-item {

                justify-content:
                    center;

                padding: 10px;

            }


            .menu-item > span:last-child {

                display: none;

            }


            .menu-icon {

                width: 35px;

                height: 35px;

            }


            .sidebar-bottom {

                display: none;

            }


            .main {

                margin-left: 68px;

                padding:
                    20px 12px;

            }


            .header {

                flex-direction:
                    column;

                align-items:
                    flex-start;

                gap: 15px;

            }


            .add-btn {

                width: 100%;

                justify-content:
                    center;

            }


            .stats {

                grid-template-columns:
                    1fr;

            }

        }

    
        /* =================================================
           BRAND
           ================================================= */

        .brand {

            display: flex;

            align-items: center;

            gap: 12px;

            padding:
                5px 10px 28px;

            border-bottom:
                1px solid #edf1f5;

            margin-bottom: 25px;

            flex-shrink: 0;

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

            flex-shrink: 0;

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


        /* =================================================
           MENU TITLE
           ================================================= */

        .menu-title {

            padding: 0 12px;

            margin-bottom: 10px;

            font-size: 10px;

            font-weight: 700;

            color: #9aa7b4;

            letter-spacing: 1px;

            flex-shrink: 0;

        }


        /* =================================================
           MENU
           ================================================= */

        .menu {

            display: flex;

            flex-direction: column;

            gap: 6px;

            flex-shrink: 0;

        }


        /* =================================================
           MENU ITEM
           ================================================= */

        .menu-item {

            display: flex;

            align-items: center;

            gap: 12px;

            padding: 13px 14px;

            border-radius: 11px;

            color: #607080;

            font-size: 13px;

            font-weight: 600;

            text-decoration: none;

            transition:
                all 0.2s ease;

        }


        .menu-item:hover {

            background: #eaf8f1;

            color: #188153;

            transform:
                translateX(3px);

        }


        /* =================================================
           ACTIVE MENU
           ================================================= */

        .menu-item.active {

            background: #eaf8f1;

            color: #188153;

        }


        /* =================================================
           MENU ICON
           ================================================= */

        .menu-icon {

            width: 30px;
            height: 30px;

            display: flex;

            align-items: center;

            justify-content: center;

            border-radius: 8px;

            background: #f4f7fa;

            flex-shrink: 0;

            font-size: 15px;

        }


        .menu-item:hover
        .menu-icon {

            background: white;

        }



        /* =========================================
           SIDEBAR
           ========================================= */

        .sidebar {

            position: fixed;

            left: 0;
            top: 0;
            bottom: 0;

            width: 245px;

            background: white;

            border-right:
                1px solid #e6edf3;

            padding: 25px 16px;

            box-shadow:
                5px 0 25px
                rgba(35,55,80,0.04);
        }


        .brand {

            display: flex;

            align-items: center;

            gap: 12px;

            padding:
                5px 10px 28px;

            border-bottom:
                1px solid #edf1f5;

            margin-bottom: 25px;
        }


        .brand-icon {

            width: 44px;
            height: 44px;

            display: flex;

            align-items: center;

            justify-content: center;

            border-radius: 13px;

            background:
                linear-gradient(
                    135deg,
                    #238b62,
                    #22a579
                );

            color: white;

            font-size: 22px;
        }


        .brand h2 {

            margin: 0;

            color: #173f5f;

            font-size: 18px;
        }


        .brand span {

            display: block;

            margin-top: 3px;

            color: #91a0ae;

            font-size: 10px;
        }


        /* =========================================
           MENU
           ========================================= */

        .menu {

            display: flex;

            flex-direction: column;

            gap: 7px;
        }


        .menu a {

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


        .menu a:hover {

            background: #f1f8f5;

            color: #20845c;
        }


        .menu a.active {

            background: #e8f7f0;

            color: #188153;
        }


        /* =========================================
           MAIN
           ========================================= */

        .main {

            margin-left: 245px;

            padding: 35px;
        }


        .content {

            max-width: 1100px;

            margin: auto;
        }


        /* =========================================
           HEADER
           ========================================= */

        .header {

            display: flex;

            justify-content:
                space-between;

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


        .count {

            padding: 8px 14px;

            border-radius: 20px;

            background: #fff4df;

            color: #c27a18;

            font-size: 12px;

            font-weight: 700;
        }


        /* =========================================
           NOTICE CARD
           ========================================= */

        .card {

            background: white;

            border:
                1px solid #e5ecf2;

            border-radius: 17px;

            box-shadow:
                0 7px 25px
                rgba(35,55,80,0.05);

            overflow: hidden;
        }


        .notice {

            display: flex;

            align-items: flex-start;

            gap: 15px;

            padding: 18px 22px;

            border-bottom:
                1px solid #edf1f5;
        }


        .notice:last-child {

            border-bottom: none;
        }


        .notice-icon {

            width: 42px;
            height: 42px;

            flex-shrink: 0;

            display: flex;

            align-items: center;

            justify-content: center;

            border-radius: 12px;

            background: #fff3df;

            font-size: 20px;
        }


        .notice-content {

            flex: 1;
        }


        .notice-title {

            color: #173f5f;

            font-size: 14px;

            font-weight: 700;

            margin-bottom: 5px;
        }


        .notice-text {

            color: #43586c;

            font-size: 13px;

            font-weight: 600;

            line-height: 1.5;
        }


        .notice-date {

            margin-top: 7px;

            color: #98a6b4;

            font-size: 11px;
        }


        /* =========================================
           EMPTY
           ========================================= */

        .empty {

            padding: 70px 20px;

            text-align: center;
        }


        .empty-icon {

            font-size: 45px;

            margin-bottom: 15px;
        }


        .empty h3 {

            margin:
                0 0 7px;

            color: #334e68;
        }


        .empty p {

            margin: 0;

            color: #8a98a8;

            font-size: 12px;
        }


        /* =========================================
           BOTTOM
           ========================================= */

        .bottom {

            display: flex;

            justify-content:
                space-between;

            margin-top: 20px;
        }


        .btn {

            padding:
                11px 18px;

            border-radius: 9px;

            text-decoration: none;

            font-size: 12px;

            font-weight: 700;

            border: none;

            cursor: pointer;
        }


        .back {

            background: #eef5ff;

            color: #246bce;
        }


        .clear {

            background: #fff0f0;

            color: #d04444;
        }


        @media (max-width: 768px) {

            .sidebar {

                width: 190px;
            }

            .main {

                margin-left: 190px;

                padding: 20px;
            }

            .header {

                flex-direction: column;

                align-items: flex-start;

                gap: 15px;
            }
        }

    </style>

</head>


<body>


<!-- =========================================
     SIDEBAR
     ========================================= -->

<aside class="sidebar">


    <!-- BRAND -->

    <div class="brand">

        <div class="brand-icon">
            💊
        </div>


        <div class="brand-text">

            <h2>
                PharmaCare
            </h2>

            <span>
                PHARMACY MANAGEMENT
            </span>

        </div>

    </div>


    <!-- MENU TITLE -->

    <div class="menu-title">
        MAIN MENU
    </div>


    <!-- =================================================
         SIDEBAR MENU
    ================================================= -->

    <nav class="menu">


        <!-- DASHBOARD -->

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


        <!-- MEDICINES -->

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


        <!-- SALES -->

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


        <!-- SALES LIST -->

        <a
            href="<%=request.getContextPath()%>/SalesServlet"
            class="menu-item ">

            <span class="menu-icon">
                📋
            </span>

            <span>
                Sales List
            </span>

        </a>


        <!-- =================================================
             ADMIN / CLIENT
        ================================================= -->

        <% if (isAdmin) { %>


            <!-- NOTICE -->

            <a
                href="<%=request.getContextPath()%>/NoticeServlet"
                class="menu-item">

                <span class="menu-icon">
                    🔔
                </span>

                <span>
                    Notice
                </span>

            </a>


            <!-- ADMIN LOGOUT -->

            <a
                href="<%=request.getContextPath()%>/AdminLogoutServlet"
                class="menu-item logout-item">

                <span class="menu-icon">
                    🚪
                </span>

                <span>
                    Admin Logout
                </span>

            </a>


        <% } else { %>


            <!-- ADMIN LOGIN -->

            <a
                href="<%=request.getContextPath()%>/admin-login.jsp"
                class="menu-item">

                <span class="menu-icon">
                    🔐
                </span>

                <span>
                    Admin Login
                </span>

            </a>


        <% } %>


        <!-- SYSTEM STATUS -->
    </nav>


    <!-- =================================================
         SIDEBAR BOTTOM
    ================================================= -->

    <div class="sidebar-bottom">

        <div class="system-card">

            <div class="system-card-title">
                💚 System Online
            </div>

            <div class="system-card-text">
                Pharmacy management system
                is ready to use.
            </div>

        </div>

    </div>


</aside>


<!-- =========================================
     MAIN
     ========================================= -->

<main class="main">

<div class="content">


    <!-- =====================================
         HEADER
         ===================================== -->

    <div class="header">

        <div>

            <h1>
                Notices
            </h1>

            <div class="subtitle">

                Medicine search and system notices

            </div>

        </div>


        <div class="count">

            <%=notifications.size()%>
            Notice(s)

        </div>

    </div>


    <!-- =====================================
         NOTICE LIST
         ===================================== -->

    <div class="card">


        <%
            if (!notifications.isEmpty()) {

                for (Notification notification :
                        notifications) {
        %>


            <div class="notice">


                <div class="notice-icon">
                    🔔
                </div>


                <div class="notice-content">


                    <div class="notice-title">

                        <%=notification.getMedicineName()%>

                    </div>


                    <div class="notice-text">

                        <%=notification.getMessage()%>

                    </div>


                    <div class="notice-date">

                        <%=notification.getCreatedAt()%>

                    </div>


                </div>


            </div>


        <%
                }

            } else {
        %>


            <div class="empty">

                <div class="empty-icon">
                    🔔
                </div>


                <h3>
                    No Notices
                </h3>


                <p>
                    There are no notices at the moment.
                </p>

            </div>


        <%
            }
        %>


    </div>


    <!-- =====================================
         BUTTONS
         ===================================== -->

    <div class="bottom">


            <form
                method="post"
                action="<%=request.getContextPath()%>/NoticeServlet">


                <input
                    type="hidden"
                    name="action"
                    value="clear">


                <button
                    class="btn clear"
                    type="submit"
                    onclick="return confirm('Clear all notices?');">

                    🗑 Clear Notices

                </button>


            </form>

    </div>


</div>

</main>


</body>

</html>