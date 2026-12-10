<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="common.model.Medicine" %>
<%@ page import="common.model.Sale" %>

<%
    /*
     * =====================================================
     * DASHBOARD DATA
     * =====================================================
     */
    String currentPage = request.getServletPath();

    List<Medicine> medicines =
            (List<Medicine>) request.getAttribute("medicines");

    List<Sale> sales =
            (List<Sale>) request.getAttribute("sales");

    int totalMedicines = 0;
    int totalStock = 0;
    int totalSales = 0;
    double totalRevenue = 0.0;

    /*
     * Medicine statistics
     */
    if (medicines != null) {

        totalMedicines = medicines.size();

        for (Medicine m : medicines) {

            if (m != null) {
                totalStock += m.getQuantity();
            }
        }
    }

    /*
     * Sales statistics
     */
    if (sales != null) {

        totalSales = sales.size();

        for (Sale s : sales) {

            if (s != null) {
                totalRevenue += s.getTotalAmount();
            }
        }
    }

    boolean isAdmin =
            session != null
            && "admin".equalsIgnoreCase(
                    String.valueOf(
                            session.getAttribute("role")
                    )
            );
%>

<!DOCTYPE html>

<html>

<head>

    <meta charset="UTF-8">

    <title>PharmaCare - Dashboard</title>

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

<style>

* {
    box-sizing: border-box;
}

html,
body {
    margin: 0;
    padding: 0;
    min-height: 100%;
    font-family: "Segoe UI", Arial, sans-serif;
    background: #f4f7fb;
    color: #263b50;
}

.app {
    min-height: 100vh;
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

    background: #ffffff;

    border-right: 1px solid #e6edf3;

    padding: 25px 16px;

    z-index: 1000;

    box-shadow:
        5px 0 25px rgba(35,55,80,0.04);

    display: flex;
    flex-direction: column;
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

    box-shadow:
        0 8px 20px rgba(35,139,98,0.22);
}

.brand-text h2 {

    margin: 0;

    font-size: 18px;

    color: #173f5f;

    letter-spacing: -0.3px;
}

.brand-text span {

    display: block;

    margin-top: 3px;

    font-size: 10px;

    color: #91a0ae;

    letter-spacing: 0.4px;
}

.menu-title {

    padding: 0 12px;

    margin-bottom: 10px;

    font-size: 10px;

    font-weight: 700;

    color: #9aa7b4;

    letter-spacing: 1px;

    text-transform: uppercase;
}

.menu {

    display: flex;

    flex-direction: column;

    gap: 6px;
}

.menu-item {

    position: relative;

    display: flex;
    align-items: center;

    gap: 12px;

    width: 100%;

    padding: 13px 14px;

    border-radius: 11px;

    text-decoration: none;

    color: #607080;

    font-size: 13px;

    font-weight: 600;

    transition: 0.2s;
}

.menu-item:hover {

    background: #f1f8f5;

    color: #20845c;

    transform: translateX(2px);
}

.menu-item.active {

    background:
        linear-gradient(
            135deg,
            #e8f7f0,
            #eefaf5
        );

    color: #188153;

    font-weight: 700;
}

.menu-item.active::before {

    content: "";

    position: absolute;

    left: -16px;

    top: 8px;
    bottom: 8px;

    width: 4px;

    border-radius: 0 5px 5px 0;

    background: #209568;
}

.menu-icon {

    width: 30px;
    height: 30px;

    display: flex;
    align-items: center;
    justify-content: center;

    border-radius: 8px;

    background: #f4f7fa;

    font-size: 15px;
}

.menu-item.active .menu-icon {

    background: white;

    box-shadow:
        0 3px 10px rgba(35,80,60,0.07);
}


/* =========================================
   SIDEBAR BOTTOM
   ========================================= */

.sidebar-bottom {

    margin-top: auto;

    padding-top: 18px;

    border-top: 1px solid #edf1f5;
}

.system-card {

    padding: 14px;

    border-radius: 12px;

    background:
        linear-gradient(
            135deg,
            #f0f8ff,
            #f1faf6
        );

    border: 1px solid #e3edf3;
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


/* =========================================
   MAIN
   ========================================= */

.main {

    margin-left: 245px;

    min-height: 100vh;

    padding: 30px 35px 45px;
}

.content {

    max-width: 1450px;

    margin: auto;
}


/* =========================================
   HEADER
   ========================================= */

.topbar {

    display: flex;

    justify-content: space-between;

    align-items: center;

    gap: 20px;

    margin-bottom: 28px;
}

.welcome h1 {

    margin: 0;

    color: #173f5f;

    font-size: 30px;

    letter-spacing: -0.7px;
}

.welcome p {

    margin: 7px 0 0;

    color: #8593a1;

    font-size: 13px;
}

.date-box {

    display: flex;

    align-items: center;

    gap: 9px;

    padding: 11px 15px;

    border-radius: 11px;

    background: white;

    border: 1px solid #e3eaf0;

    color: #66788a;

    font-size: 12px;

    box-shadow:
        0 5px 18px rgba(35,55,80,0.04);
}


/* =========================================
   STATS
   ========================================= */

.stats {

    display: grid;

    grid-template-columns:
        repeat(4, minmax(0, 1fr));

    gap: 18px;

    margin-bottom: 25px;
}

.stat-card {

    position: relative;

    overflow: hidden;

    background: white;

    border: 1px solid #e5ecf2;

    border-radius: 17px;

    padding: 20px;

    display: flex;

    align-items: center;

    gap: 15px;

    box-shadow:
        0 7px 25px rgba(35,55,80,0.05);

    transition: 0.2s;
}

.stat-card:hover {

    transform: translateY(-2px);

    box-shadow:
        0 12px 30px rgba(35,55,80,0.08);
}

.stat-icon {

    width: 53px;
    height: 53px;

    flex-shrink: 0;

    border-radius: 14px;

    display: flex;

    align-items: center;
    justify-content: center;

    font-size: 23px;

    background: #eef5ff;
}

.stat-card:nth-child(2)
.stat-icon {

    background: #edf9f2;
}

.stat-card:nth-child(3)
.stat-icon {

    background: #fff5e5;
}

.stat-card:nth-child(4)
.stat-icon {

    background: #f2efff;
}

.stat-label {

    color: #8b99a7;

    font-size: 10px;

    font-weight: 700;

    letter-spacing: 0.5px;

    margin-bottom: 5px;
}

.stat-value {

    color: #263f55;

    font-size: 24px;

    font-weight: 800;

    letter-spacing: -0.5px;
}


/* =========================================
   SECTION
   ========================================= */

.section-header {

    display: flex;

    justify-content: space-between;

    align-items: center;

    margin-bottom: 14px;
}

.section-heading h2 {

    margin: 0;

    font-size: 18px;

    color: #294861;
}

.section-heading p {

    margin: 4px 0 0;

    color: #8a98a7;

    font-size: 11px;
}

.view-link {

    color: #21865d;

    text-decoration: none;

    font-size: 12px;

    font-weight: 700;
}

.view-link:hover {

    text-decoration: underline;
}


/* =========================================
   GRID
   ========================================= */

.dashboard-grid {

    display: grid;

    grid-template-columns:
        minmax(0, 1.45fr)
        minmax(330px, 0.85fr);

    gap: 22px;

    margin-bottom: 25px;
}

.card {

    background: white;

    border: 1px solid #e5ecf2;

    border-radius: 17px;

    overflow: hidden;

    box-shadow:
        0 7px 25px rgba(35,55,80,0.05);
}

.card-header {

    padding: 18px 20px;

    display: flex;

    justify-content: space-between;

    align-items: center;

    border-bottom: 1px solid #edf1f5;
}

.card-title {

    color: #294861;

    font-size: 15px;

    font-weight: 700;
}

.card-subtitle {

    color: #8a98a7;

    font-size: 10px;

    margin-top: 4px;
}


/* =========================================
   TABLE
   ========================================= */

.table-wrapper {

    width: 100%;

    overflow-x: auto;
}

table {

    width: 100%;

    border-collapse: collapse;

    min-width: 650px;
}

th {

    padding: 12px 15px;

    background: #f8fafc;

    color: #7b8997;

    text-align: left;

    font-size: 10px;

    font-weight: 700;

    text-transform: uppercase;

    letter-spacing: 0.4px;

    border-bottom: 1px solid #e8edf2;
}

td {

    padding: 13px 15px;

    color: #4d6072;

    font-size: 12px;

    border-bottom: 1px solid #edf1f5;

    white-space: nowrap;
}

tbody tr:last-child td {

    border-bottom: none;
}

tbody tr:hover {

    background: #f9fcff;
}

.medicine-name {

    color: #294861;

    font-weight: 700;
}

.generic {

    color: #82909e;

    font-size: 11px;
}


/* =========================================
   STOCK
   ========================================= */

.stock {

    font-weight: 700;
}

.stock-good {

    color: #218653;
}

.stock-low {

    color: #c43c3c;
}

.stock-out {

    color: #d04444;
}

.status {

    display: inline-flex;

    padding: 5px 9px;

    border-radius: 20px;

    font-size: 9px;

    font-weight: 700;
}

.status-good {

    background: #eaf8f0;

    color: #198754;
}

.status-low {

    background: #ffe9e9;

    color: #c43c3c;
}

.status-out {

    background: #ffe9e9;

    color: #c43c3c;
}


/* =========================================
   QUICK ACTIONS
   ========================================= */

.quick-actions {

    padding: 20px;
}

.action {

    display: flex;

    align-items: center;

    gap: 12px;

    padding: 13px;

    border: 1px solid #e8edf2;

    border-radius: 12px;

    text-decoration: none;

    margin-bottom: 10px;

    transition: 0.2s;

    background: #fbfdff;
}

.action:last-child {

    margin-bottom: 0;
}

.action:hover {

    background: #f2faf6;

    border-color: #cfe8dc;

    transform: translateX(2px);
}

.action-icon {

    width: 39px;
    height: 39px;

    border-radius: 10px;

    display: flex;

    align-items: center;
    justify-content: center;

    background: #edf8f3;

    font-size: 17px;
}

.action-text {

    flex: 1;
}

.action-text strong {

    display: block;

    color: #35536b;

    font-size: 12px;
}

.action-text span {

    display: block;

    margin-top: 3px;

    color: #8c99a6;

    font-size: 10px;
}

.action-arrow {

    color: #a3afb9;

    font-size: 16px;
}


/* =========================================
   SALES
   ========================================= */

.sales-table table {

    min-width: 700px;
}

.sale-id {

    color: #246bce;

    font-weight: 700;
}

.patient {

    color: #294861;

    font-weight: 600;
}

.total {

    color: #198754;

    font-weight: 700;
}

.payment {

    display: inline-flex;

    padding: 5px 9px;

    border-radius: 20px;

    font-size: 9px;

    font-weight: 700;
}

.cash {

    background: #eaf8f0;

    color: #198754;
}

.card-payment {

    background: #eef5ff;

    color: #2864b7;
}

.mobile {

    background: #fff4df;

    color: #b56b00;
}

.other {

    background: #f1f3f5;

    color: #667085;
}


/* =========================================
   EMPTY
   ========================================= */

.empty {

    padding: 45px 20px;

    text-align: center;

    color: #8997a5;

    font-size: 12px;
}

.empty-icon {

    font-size: 28px;

    margin-bottom: 10px;
}


/* =========================================
   RESPONSIVE
   ========================================= */

@media (max-width: 1200px) {

    .stats {

        grid-template-columns:
            repeat(2, minmax(0, 1fr));
    }

    .dashboard-grid {

        grid-template-columns: 1fr;
    }
}

@media (max-width: 800px) {

    .sidebar {

        width: 210px;
    }

    .main {

        margin-left: 210px;

        padding: 25px 20px;
    }

    .brand-text {

        display: none;
    }

    .brand {

        justify-content: center;
    }

    .menu-item {

        justify-content: center;
    }

    .menu-item span:not(.menu-icon) {

        display: none;
    }

    .menu-title {

        text-align: center;
    }
}

@media (max-width: 600px) {

    .sidebar {

        position: fixed;

        width: 68px;

        padding: 18px 8px;
    }

    .main {

        margin-left: 68px;

        padding: 20px 12px;
    }

    .brand {

        padding: 0 0 20px;

        margin-bottom: 20px;
    }

    .brand-icon {

        width: 40px;
        height: 40px;
    }

    .menu-item {

        padding: 11px;

        justify-content: center;
    }

    .menu-item.active::before {

        left: -8px;
    }

    .menu-title {

        display: none;
    }

    .sidebar-bottom {

        display: none;
    }

    .topbar {

        align-items: flex-start;

        flex-direction: column;
    }

    .welcome h1 {

        font-size: 25px;
    }

    .stats {

        grid-template-columns: 1fr;
    }

    .date-box {

        width: 100%;

        justify-content: center;
    }
}

</style>

</head>


<body>

<div class="app">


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
     MAIN CONTENT
     ========================================= -->

<main class="main">

<div class="content">


<!-- =========================================
     HEADER
     ========================================= -->

<div class="topbar">

    <div class="welcome">

        <h1>
            Dashboard
        </h1>

        <p>
            Welcome back. Here's what's
            happening in your pharmacy today.
        </p>

    </div>


    <div class="date-box">

        📅

        <%= new java.text.SimpleDateFormat(
                "dd MMMM yyyy"
           ).format(new java.util.Date()) %>

    </div>

</div>


<!-- =========================================
     STAT CARDS
     ========================================= -->

<div class="stats">


    <!-- TOTAL MEDICINES -->

    <div class="stat-card">

        <div class="stat-icon">
            💊
        </div>

        <div>

            <div class="stat-label">
                TOTAL MEDICINES
            </div>

            <div class="stat-value">
                <%= totalMedicines %>
            </div>

        </div>

    </div>


    <!-- TOTAL STOCK -->

    <div class="stat-card">

        <div class="stat-icon">
            📦
        </div>

        <div>

            <div class="stat-label">
                TOTAL STOCK
            </div>

            <div class="stat-value">
                <%= totalStock %>
            </div>

        </div>

    </div>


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
                <%= totalSales %>
            </div>

        </div>

    </div>


    <!-- REVENUE -->

    <div class="stat-card">

        <div class="stat-icon">
            💰
        </div>

        <div>

            <div class="stat-label">
                TOTAL REVENUE
            </div>

            <div class="stat-value">

                <%= String.format(
                        "%.2f",
                        totalRevenue
                    ) %>

            </div>

        </div>

    </div>

</div>


<!-- =========================================
     MEDICINE + QUICK ACTIONS
     ========================================= -->

<div class="dashboard-grid">


<!-- =========================================
     MEDICINE STOCK
     ========================================= -->

<div>

    <div class="section-header">

        <div class="section-heading">

            <h2>
                Medicine Stock
            </h2>

            <p>
                Current pharmacy inventory
            </p>

        </div>


        <a
            class="view-link"
            href="<%=request.getContextPath()%>/MedicineServlet">

            View All →

        </a>

    </div>


    <div class="card">

        <div class="table-wrapper">

            <table>

                <thead>

                <tr>
                    <th>
                        No.
                    </th>

                    <th>
                        Medicine
                    </th>

                    <th>
                        Form
                    </th>

                    <th>
                        Stock
                    </th>

                    <th>
                        Price
                    </th>

                    <th>
                        Status
                    </th>

                </tr>

                </thead>


                <tbody>
                <%
                    /*
                     * IMPORTANT:
                     * rowNumber is ONLY for displaying No.
                     * It is NOT the database ID.
                     */
                    int rowNumber = 1;
                    if (medicines != null &&
                        !medicines.isEmpty()) {

                        int count = 0;

                        for (Medicine m : medicines) {

                            if (m == null) {
                                continue;
                            }

                            if (count >= 6) {
                                break;
                            }

                            count++;

                            int stock =
                                m.getQuantity();

                            String stockClass =
                                "stock-good";

                            String statusClass =
                                "status-good";

                            String statusText =
                                "In Stock";


                            /*
                             * LOW STOCK = BELOW 100
                             */

                            if (stock <= 0) {

                                stockClass =
                                    "stock-out";

                                statusClass =
                                    "status-out";

                                statusText =
                                    "Out of Stock";

                            } else if (stock < 100) {

                                stockClass =
                                    "stock-low";

                                statusClass =
                                    "status-low";

                                statusText =
                                    "Low Stock";
                            }

                %>

                <tr>
                    <td class="row-number">

                            <%=rowNumber++%>

                    </td>
                    <td>

                        <div class="medicine-name">

                            <%= m.getName() != null
                                ? m.getName()
                                : "—" %>

                        </div>

                        <div class="generic">

                            <%= m.getGenericName() != null
                                ? m.getGenericName()
                                : "—" %>

                        </div>

                    </td>


                    <td>

                        <%= m.getCategory() != null
                            ? m.getCategory()
                            : "—" %>

                    </td>


                    <td>

                        <span
                            class="stock <%=stockClass%>">

                            <%=stock%>

                        </span>

                    </td>


                    <td>

                        <%= String.format(
                                "%.2f",
                                m.getPrice()
                            ) %>

                    </td>


                    <td>

                        <span
                            class="status <%=statusClass%>">

                            <%=statusText%>

                        </span>

                    </td>

                </tr>


                <%

                        }

                %>


                <% if (count == 0) { %>

                <tr>

                    <td colspan="5">

                        <div class="empty">

                            <div class="empty-icon">
                                💊
                            </div>

                            No medicines
                            available.

                        </div>

                    </td>

                </tr>

                <% } %>


                <%

                    } else {

                %>

                <tr>

                    <td colspan="5">

                        <div class="empty">

                            <div class="empty-icon">
                                💊
                            </div>

                            No medicines
                            available.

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


<!-- =========================================
     QUICK ACTIONS
     ========================================= -->

<div>

    <div class="section-header">

        <div class="section-heading">

            <h2>
                Quick Actions
            </h2>

            <p>
                Frequently used actions
            </p>

        </div>

    </div>


    <div class="card">

        <div class="quick-actions">


            <!-- ADD MEDICINE -->

            <% if (isAdmin) { %>

            <a
                class="action"
                href="<%=request.getContextPath()%>/AddMedicineServlet">

                <div class="action-icon">
                    💊
                </div>

                <div class="action-text">

                    <strong>
                        Add Medicine
                    </strong>

                    <span>
                        Add a new medicine
                        to inventory
                    </span>

                </div>

                <div class="action-arrow">
                    →
                </div>

            </a>

            <% } else { %>

            <a
                class="action"
                href="<%=request.getContextPath()%>/admin-login.jsp">

                <div class="action-icon">
                    🔐
                </div>

                <div class="action-text">

                    <strong>
                        Admin Login
                    </strong>

                    <span>
                        Login as administrator
                    </span>

                </div>

                <div class="action-arrow">
                    →
                </div>

            </a>

            <% } %>


            <!-- ADD SALE -->

            <a
                class="action"
                href="<%=request.getContextPath()%>/AddSaleServlet">

                <div class="action-icon">
                    🛒
                </div>

                <div class="action-text">

                    <strong>
                        Add New Sale
                    </strong>

                    <span>
                        Create a new sales
                        transaction
                    </span>

                </div>

                <div class="action-arrow">
                    →
                </div>

            </a>


            <!-- MEDICINES -->

            <a
                class="action"
                href="<%=request.getContextPath()%>/MedicineServlet">

                <div class="action-icon">
                    📦
                </div>

                <div class="action-text">

                    <strong>
                        View Inventory
                    </strong>

                    <span>
                        Search and manage
                        medicines
                    </span>

                </div>

                <div class="action-arrow">
                    →
                </div>

            </a>


            <!-- SALES -->

            <a
                class="action"
                href="<%=request.getContextPath()%>/SalesServlet">

                <div class="action-icon">
                    📋
                </div>

                <div class="action-text">

                    <strong>
                        Sales List
                    </strong>

                    <span>
                        View all pharmacy
                        transactions
                    </span>

                </div>

                <div class="action-arrow">
                    →
                </div>

            </a>


        </div>

    </div>

</div>


</div>


<!-- =========================================
     RECENT SALES
     ========================================= -->

<div class="section-header">

    <div class="section-heading">

        <h2>
            Recent Sales
        </h2>

        <p>
            Latest pharmacy transactions
        </p>

    </div>


    <a
        class="view-link"
        href="<%=request.getContextPath()%>/SalesServlet">

        View All →

    </a>

</div>


<div class="card sales-table">


<div class="table-wrapper">

<table>

<thead>

<tr>

    <th>
        No.
    </th>

    <th>
        Medicine
    </th>

    <th>
        Qty
    </th>

    <th>
        Total
    </th>

    <th>
        Payment
    </th>

    <th>
        Date
    </th>

</tr>

</thead>


<tbody>


<%
                    int salerowNumber = 1;

    if (sales != null &&
        !sales.isEmpty()) {

        int count = 0;

        for (Sale sale : sales) {

            if (sale == null) {
                continue;
            }

            if (count >= 6) {
                break;
            }

            count++;


            String payment =
                sale.getPaymentMethod();

            String paymentClass =
                "other";


            if ("Cash".equalsIgnoreCase(payment)) {

                paymentClass =
                    "cash";

            } else if ("Card".equalsIgnoreCase(payment)) {

                paymentClass =
                    "card-payment";

            } else if (
                "Mobile Banking"
                    .equalsIgnoreCase(payment)
            ) {

                paymentClass =
                    "mobile";
            }

%>


<tr>
    <td class="row-number">

                            <%=salerowNumber++%>

                    </td>
    <td>

        <%= sale.getMedicineName() != null
            ? sale.getMedicineName()
            : "—" %>

    </td>


    <td>

        <%=sale.getQuantity()%>

    </td>


    <td class="total">

        <%= String.format(
                "%.2f",
                sale.getTotalAmount()
            ) %>

    </td>


    <td>

        <span
            class="payment <%=paymentClass%>">

            <%= payment != null
                ? payment
                : "Unknown" %>

        </span>

    </td>


    <td>

        <%= sale.getSaleDate() != null
            ? sale.getSaleDate()
            : "—" %>

    </td>


</tr>


<%

        }

%>


<% if (count == 0) { %>

<tr>

    <td colspan="7">

        <div class="empty">

            <div class="empty-icon">
                🧾
            </div>

            No sales recorded yet.

        </div>

    </td>

</tr>

<% } %>


<%

    } else {

%>


<tr>

    <td colspan="7">

        <div class="empty">

            <div class="empty-icon">
                🧾
            </div>

            No sales recorded yet.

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

</main>

</div>

</body>

</html>
