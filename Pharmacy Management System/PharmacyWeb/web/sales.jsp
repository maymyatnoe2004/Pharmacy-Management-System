<%@ page contentType="text/html;charset=UTF-8" %>

<%@ page import="java.util.List" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="common.model.Sale" %>


<%
    // =====================================================
    // SALES DATA
    // =====================================================
    String currentPage = request.getServletPath();

    List<Sale> sales =
            (List<Sale>) request.getAttribute("sales");

    if (sales == null) {
        sales = new ArrayList<>();
    }


    String keyword =
            (String) request.getAttribute("keyword");

    String error =
            (String) request.getAttribute("error");

    String success =
            request.getParameter("success");


    // =====================================================
    // ADMIN CHECK
    // =====================================================

    boolean isAdmin =
            session != null
            && "admin".equalsIgnoreCase(
                    String.valueOf(
                            session.getAttribute("role")
                    )
            );


    // =====================================================
    // SALES STATISTICS
    // =====================================================

    int saleCount = sales.size();

    int totalItems = 0;

    double totalRevenue = 0.0;


    for (Sale sale : sales) {

        if (sale != null) {

            totalItems += sale.getQuantity();

            totalRevenue += sale.getTotalAmount();

        }
    }
%>


<!DOCTYPE html>

<html>

<head>

    <meta charset="UTF-8">

    <title>
        PharmaCare - Sales List
    </title>

    <meta
        name="viewport"
        content="width=device-width, initial-scale=1.0">


    <style>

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

    </style>

</head>


<body>


<!-- =====================================================
     SIDEBAR
===================================================== -->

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
            class="menu-item">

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
                href="<%=request.getContextPath()%>/LogoutServlet"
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


<!-- =====================================================
     MAIN CONTENT
===================================================== -->

<div class="main">

    <div class="page">


        <!-- =================================================
             HEADER
        ================================================= -->

        <div class="header">

            <div>

                <h1>
                    Sales List
                </h1>

                <p>
                    View and monitor all pharmacy transactions.
                </p>

            </div>


            <a
                href="<%=request.getContextPath()%>/AddSaleServlet"
                class="add-btn">

                + New Sale

            </a>

        </div>


        <!-- =================================================
             SUCCESS MESSAGE
        ================================================= -->

        <% if ("added".equals(success)) { %>

            <div class="success">

                ✓ Sale added successfully.

            </div>

        <% } %>


        <!-- =================================================
             ERROR MESSAGE
        ================================================= -->

        <% if (error != null && !error.trim().isEmpty()) { %>

            <div class="error">

                ✕ <%=error%>

            </div>

        <% } %>


        <!-- =================================================
             STATISTICS
        ================================================= -->

        <div class="stats">


            <!-- TOTAL SALES -->

            <div class="stat-card">

                <div class="stat-icon">
                    🧾
                </div>

                <div>

                    <div class="stat-label">
                        TOTAL SALES
                    </div>

                    <div class="stat-value">
                        <%=saleCount%>
                    </div>

                </div>

            </div>


            <!-- TOTAL REVENUE -->

            <div class="stat-card">

                <div class="stat-icon">
                    💰
                </div>

                <div>

                    <div class="stat-label">
                        TOTAL REVENUE
                    </div>

                    <div class="stat-value">

                        <%=String.format(
                            "%.2f",
                            totalRevenue
                        )%>

                    </div>

                </div>

            </div>


            <!-- ITEMS SOLD -->

            <div class="stat-card">

                <div class="stat-icon">
                    📦
                </div>

                <div>

                    <div class="stat-label">
                        ITEMS SOLD
                    </div>

                    <div class="stat-value">
                        <%=totalItems%>
                    </div>

                </div>

            </div>


        </div>


        <!-- =================================================
             SALES TABLE
        ================================================= -->

        <div class="table-card">


            <div class="table-header">

                <div class="table-title">
                    Sales Transactions
                </div>

                <div class="table-subtitle">
                    One transaction can contain multiple medicines.
                </div>

            </div>


            <div class="table-wrapper">


                <table>


                    <thead>

                        <tr>

                            <th>
                                No.
                            </th>

                            <th>
                                Medicines
                            </th>

                            <th>
                                Total Qty
                            </th>

                            <th>
                                Total Amount
                            </th>

                            <th>
                                Payment
                            </th>

                            <th>
                                Sale Date
                            </th>

                        </tr>

                    </thead>


                    <tbody>


                    <%
                        int rowNumber = 1;

                        if (sales != null &&
                            !sales.isEmpty()) {


                            for (Sale sale : sales) {


                                if (sale == null) {
                                    continue;
                                }


                                String payment =
                                        sale.getPaymentMethod();


                                String paymentClass =
                                        "other";


                                if ("Cash".equalsIgnoreCase(
                                        payment)) {

                                    paymentClass =
                                            "cash";

                                }

                                else if ("Card".equalsIgnoreCase(
                                        payment)) {

                                    paymentClass =
                                            "card";

                                }

                                else if (
                                    "Mobile Banking"
                                    .equalsIgnoreCase(
                                        payment)) {

                                    paymentClass =
                                            "mobile";

                                }

                    %>


                        <tr>


                            <!-- NO -->

                            <td class="row-number">

                                <%=rowNumber++%>

                            </td>


                            <!-- MEDICINE -->

                            <td class="medicine">

                                <%=sale.getMedicineName()%>

                            </td>


                            <!-- QUANTITY -->

                            <td class="quantity">

                                <%=sale.getQuantity()%>

                            </td>


                            <!-- TOTAL -->

                            <td class="total">

                                <%=String.format(
                                    "%.2f",
                                    sale.getTotalAmount()
                                )%>

                            </td>


                            <!-- PAYMENT -->

                            <td>

                                <span
                                    class="payment <%=paymentClass%>">

                                    <%=payment != null
                                        ? payment
                                        : "Unknown"%>

                                </span>

                            </td>


                            <!-- DATE -->

                            <td>

                                <%=sale.getSaleDate() != null
                                    ? sale.getSaleDate()
                                    : "—"%>

                            </td>


                        </tr>


                    <%

                            }

                        }

                        else {

                    %>


                        <!-- EMPTY -->

                        <tr>

                            <td colspan="6">

                                <div class="empty">

                                    <div class="empty-icon">
                                        🧾
                                    </div>

                                    <h3>
                                        No Sales Found
                                    </h3>

                                    <p>
                                        No sales have been recorded yet.
                                    </p>

                                </div>

                            </td>

                        </tr>


                    <%

                        }

                    %>


                    </tbody>


                </table>


            </div>


        </div>


    </div>

</div>


</body>

</html>

