<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="common.model.Medicine" %>

<%
/* =========================================================
   GET DATA FROM SERVLET
   ========================================================= */
    String currentPage = request.getServletPath();

List<Medicine> medicines =
        (List<Medicine>) request.getAttribute("medicines");

String keyword =
        (String) request.getAttribute("keyword");

if (keyword == null) {
    keyword = "";
}

String notFound =
        (String) request.getAttribute("notFound");

String servletError =
        (String) request.getAttribute("error");

String success =
        request.getParameter("success");

String urlError =
        request.getParameter("error");

Boolean adminAttribute =
        (Boolean) request.getAttribute("isAdmin");

boolean isAdmin =
        Boolean.TRUE.equals(adminAttribute);


/* =========================================================
   SUMMARY
   ========================================================= */

int medicineCount = 0;
int totalStock = 0;
int lowStock = 0;

if (medicines != null) {

    medicineCount = medicines.size();

    for (Medicine m : medicines) {

        if (m != null) {

            totalStock += m.getQuantity();

            if (m.getQuantity() > 0 &&
                m.getQuantity() <= 100) {

                lowStock++;
            }
        }
    }
}
%>


<!DOCTYPE html>

<html>

<head>

<meta charset="UTF-8">

<title>PharmaCare - Medicines</title>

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


    /* =====================================================
       SIDEBAR
       ===================================================== */

    .sidebar {
        position: fixed;
        left: 0;
        top: 0;
        bottom: 0;
        width: 245px;
        background: white;
        border-right: 1px solid #e6edf3;
        padding: 25px 16px;
        z-index: 1000;
        box-shadow: 5px 0 25px rgba(35,55,80,0.04);
        display: flex;
        flex-direction: column;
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
        background: linear-gradient(135deg,#238b62,#22a579);
        color: white;
        font-size: 22px;
        box-shadow: 0 8px 20px rgba(35,139,98,0.22);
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
        background: linear-gradient(135deg,#e8f7f0,#eefaf5);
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
        box-shadow: 0 3px 10px rgba(35,80,60,0.07);
    }

    .sidebar-bottom {
        margin-top: auto;
        padding-top: 18px;
        border-top: 1px solid #edf1f5;
    }

    .system-card {
        padding: 14px;
        border-radius: 12px;
        background: linear-gradient(135deg,#f0f8ff,#f1faf6);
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


    /* =====================================================
       MAIN
       ===================================================== */

    .main {
        margin-left: 245px;
        min-height: 100vh;
        padding: 30px 35px 45px;
    }

    .content {
        max-width: 1450px;
        margin: auto;
    }

    .topbar {
        display: flex;
        justify-content: space-between;
        align-items: center;
        gap: 20px;
        margin-bottom: 25px;
    }

    .title-area h1 {
        margin: 0;
        font-size: 30px;
        color: #173f5f;
        letter-spacing: -0.6px;
    }

    .title-area p {
        margin: 7px 0 0;
        color: #8593a1;
        font-size: 13px;
    }

    .add-btn {
        display: inline-flex;
        align-items: center;
        justify-content: center;
        gap: 8px;
        padding: 12px 18px;
        border-radius: 10px;
        text-decoration: none;
        background: linear-gradient(135deg,#258b5b,#1f9b72);
        color: white;
        font-size: 13px;
        font-weight: 700;
        box-shadow: 0 8px 20px rgba(37,139,91,0.20);
        transition: 0.2s;
    }

    .add-btn:hover {
        transform: translateY(-1px);
        box-shadow: 0 11px 25px rgba(37,139,91,0.28);
    }


    /* =====================================================
       NOTICE
       ===================================================== */

    .notice {
        display: flex;
        align-items: center;
        gap: 13px;
        padding: 15px 18px;
        margin-bottom: 20px;
        border-radius: 12px;
        font-size: 13px;
        font-weight: 600;
        box-shadow: 0 5px 18px rgba(35,55,80,0.05);
    }

    .notice-icon {
        width: 34px;
        height: 34px;
        border-radius: 9px;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 17px;
        flex-shrink: 0;
    }

    .notice-notfound {
        background: #fff8e8;
        border: 1px solid #f3dfaa;
        color: #9a6a00;
    }

    .notice-notfound .notice-icon {
        background: #fff0c7;
    }

    .notice-success {
        background: #edf9f3;
        border: 1px solid #ccebdc;
        color: #18764e;
    }

    .notice-success .notice-icon {
        background: #d9f3e6;
    }

    .notice-error {
        background: #fff0f0;
        border: 1px solid #f0cccc;
        color: #b63c3c;
    }

    .notice-error .notice-icon {
        background: #ffe0e0;
    }


    /* =====================================================
       SUMMARY
       ===================================================== */

    .summary {
        display: grid;
        grid-template-columns: repeat(3,minmax(0,1fr));
        gap: 17px;
        margin-bottom: 22px;
    }

    .summary-card {
        background: white;
        border: 1px solid #e5ecf2;
        border-radius: 16px;
        padding: 18px 20px;
        display: flex;
        align-items: center;
        gap: 14px;
        box-shadow: 0 6px 22px rgba(35,55,80,0.04);
    }

    .summary-icon {
        width: 46px;
        height: 46px;
        border-radius: 12px;
        display: flex;
        align-items: center;
        justify-content: center;
        background: #edf8f3;
        font-size: 20px;
    }

    .summary-card:nth-child(2) .summary-icon {
        background: #eef5ff;
    }

    .summary-card:nth-child(3) .summary-icon {
        background: #fff5e5;
    }

    .summary-label {
        font-size: 10px;
        color: #8b99a7;
        font-weight: 700;
        letter-spacing: 0.5px;
        margin-bottom: 4px;
    }

    .summary-value {
        font-size: 22px;
        font-weight: 800;
        color: #294861;
    }


    /* =====================================================
       CARD
       ===================================================== */

    .card {
        background: white;
        border: 1px solid #e5ecf2;
        border-radius: 17px;
        box-shadow: 0 7px 25px rgba(35,55,80,0.05);
        overflow: hidden;
    }


    /* =====================================================
       SEARCH
       ===================================================== */

    .toolbar {
        padding: 18px 20px;
        border-bottom: 1px solid #edf1f5;
        display: flex;
        align-items: center;
        justify-content: space-between;
        gap: 15px;
    }

    .toolbar-left {
        flex: 1;
    }

    .search-form {
        display: flex;
        gap: 9px;
        width: 100%;
    }

    .search-wrapper {
        position: relative;
        flex: 1;
    }

    .search-icon {
        position: absolute;
        left: 14px;
        top: 50%;
        transform: translateY(-50%);
        color: #93a0ad;
        font-size: 16px;
        pointer-events: none;
    }

    .search-input {
        width: 100%;
        height: 45px;
        padding: 0 14px 0 42px;
        border: 1px solid #dce5ed;
        border-radius: 10px;
        background: #fbfdff;
        outline: none;
        color: #314a61;
        font-size: 13px;
        transition: 0.2s;
    }

    .search-input:focus {
        background: white;
        border-color: #4a95df;
        box-shadow: 0 0 0 3px rgba(74,149,223,0.10);
    }

    .search-btn {
        height: 45px;
        padding: 0 21px;
        border: none;
        border-radius: 10px;
        background: #246bce;
        color: white;
        font-size: 13px;
        font-weight: 700;
        cursor: pointer;
    }

    .search-btn:hover {
        background: #195bb6;
    }

    .clear-btn {
        height: 45px;
        padding: 0 18px;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        border: 1px solid #dce5ed;
        border-radius: 10px;
        background: white;
        color: #607080;
        font-size: 13px;
        font-weight: 700;
        text-decoration: none;
    }

    .clear-btn:hover {
        background: #f3f6f9;
    }


    /* =====================================================
       TABLE HEADER
       ===================================================== */

    .table-header {
        padding: 18px 20px;
        display: flex;
        justify-content: space-between;
        align-items: center;
        border-bottom: 1px solid #edf1f5;
    }

    .table-title {
        color: #294861;
        font-size: 15px;
        font-weight: 700;
    }

    .table-subtitle {
        margin-top: 4px;
        color: #8a98a7;
        font-size: 10px;
    }

    .result-count {
        padding: 6px 10px;
        border-radius: 20px;
        background: #eef8f4;
        color: #21865d;
        font-size: 10px;
        font-weight: 700;
    }


    /* =====================================================
       TABLE
       ===================================================== */

    .table-wrapper {
        width: 100%;
        overflow-x: auto;
    }

    table {
        width: 100%;
        min-width: 1050px;
        border-collapse: collapse;
    }

    thead th {
        padding: 13px 15px;
        background: #f8fafc;
        color: #748494;
        text-align: left;
        font-size: 10px;
        font-weight: 700;
        text-transform: uppercase;
        letter-spacing: 0.45px;
        border-bottom: 1px solid #e8edf2;
        white-space: nowrap;
    }

    tbody td {
        padding: 14px 15px;
        color: #506274;
        font-size: 12px;
        border-bottom: 1px solid #edf1f5;
        white-space: nowrap;
    }

    tbody tr:hover {
        background: #f9fcff;
    }

    tbody tr:last-child td {
        border-bottom: none;
    }


    /* =====================================================
       NO. COLUMN
       ===================================================== */

    .row-number {
        color: #607080;
        font-weight: 700;
        width: 55px;
    }


    /* =====================================================
       MEDICINE
       ===================================================== */

    .medicine-name {
        color: #294861;
        font-weight: 700;
        font-size: 13px;
    }

    .generic {
        color: #82909e;
        font-size: 11px;
    }

    .price {
        color: #198754;
        font-weight: 700;
    }


    /* =====================================================
       STOCK
       ===================================================== */

    .stock-badge {
        display: inline-flex;
        align-items: center;
        padding: 6px 10px;
        border-radius: 20px;
        font-size: 10px;
        font-weight: 700;
    }

    .stock-good {
        background: #eaf8f0;
        color: #198754;
    }

    .stock-low {
        background: #fff4dc;
        color: #a36a00;
    }

    .stock-out {
        background: #ffe9e9;
        color: #c43c3c;
    }


    /* =====================================================
       ACTION BUTTONS
       ===================================================== */

    .actions {
        display: flex;
        align-items: center;
        gap: 7px;
    }

    .action-btn {
        display: inline-flex;
        align-items: center;
        justify-content: center;
        gap: 5px;
        padding: 7px 10px;
        border-radius: 8px;
        text-decoration: none;
        font-size: 10px;
        font-weight: 700;
    }

    .edit-btn {
        background: #edf5ff;
        color: #246bce;
    }

    .edit-btn:hover {
        background: #dcecff;
    }

    .delete-btn {
        display: inline-flex;
        align-items: center;
        justify-content: center;
        gap: 5px;
        padding: 7px 10px;
        border-radius: 8px;
        background: #fff0f0;
        color: #d04444;
        font-size: 10px;
        font-weight: 700;
        text-decoration: none;
    }

    .delete-btn:hover {
        background: #ffe0e0;
    }


    /* =====================================================
       EMPTY
       ===================================================== */

    .empty {
        padding: 65px 20px;
        text-align: center;
    }

    .empty-icon {
        width: 65px;
        height: 65px;
        margin: auto;
        border-radius: 19px;
        display: flex;
        align-items: center;
        justify-content: center;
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


    /* =====================================================
       RESPONSIVE
       ===================================================== */

    @media (max-width: 1000px) {

        .summary {
            grid-template-columns: repeat(2,minmax(0,1fr));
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

        .menu-title {
            display: none;
        }

        .menu-item {
            justify-content: center;
            padding: 11px;
        }

        .menu-item.active::before {
            left: -8px;
        }

        .sidebar-bottom {
            display: none;
        }

        .topbar {
            align-items: flex-start;
            flex-direction: column;
        }

        .title-area h1 {
            font-size: 25px;
        }

        .add-btn {
            width: 100%;
        }

        .summary {
            grid-template-columns: 1fr;
        }

        .toolbar {
            align-items: stretch;
            flex-direction: column;
        }

        .search-form {
            flex-direction: column;
        }

        .search-btn,
        .clear-btn {
            width: 100%;
        }
    }

</style>

</head>


<body>


<!-- =========================================================
     SIDEBAR
     ========================================================= -->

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


<!-- =========================================================
     MAIN
     ========================================================= -->

<main class="main">

<div class="content">


    <!-- =====================================================
         HEADER
         ===================================================== -->

    <div class="topbar">

        <div class="title-area">

            <h1>
                Medicines
            </h1>

            <p>
                Search, manage and update your
                pharmacy medicine inventory.
            </p>

        </div>


        <% if (isAdmin) { %>

            <a
                class="add-btn"
                href="<%=request.getContextPath()%>/AddMedicineServlet">

                ＋ Add Medicine

            </a>

        <% } %>

    </div>



    <!-- =====================================================
         NOT FOUND
         ===================================================== -->

    <% if (notFound != null &&
           !notFound.trim().isEmpty()) { %>

        <div class="notice notice-notfound">

            <div class="notice-icon">
                ⚠️
            </div>

            <div>
                <%=notFound%>
            </div>

        </div>

    <% } %>



    <!-- =====================================================
         SUCCESS MESSAGE
         ===================================================== -->

    <% if ("added".equals(success)) { %>

        <div class="notice notice-success">

            <div class="notice-icon">
                ✓
            </div>

            <div>
                Medicine added successfully.
            </div>

        </div>

    <% } else if ("updated".equals(success)) { %>

        <div class="notice notice-success">

            <div class="notice-icon">
                ✓
            </div>

            <div>
                Medicine updated successfully.
            </div>

        </div>

    <% } else if ("deleted".equals(success)) { %>

        <div class="notice notice-success">

            <div class="notice-icon">
                ✓
            </div>

            <div>
                Medicine deleted successfully.
            </div>

        </div>

    <% } %>



    <!-- =====================================================
         ERROR MESSAGE
         ===================================================== -->

    <% if (servletError != null &&
           !servletError.trim().isEmpty()) { %>

        <div class="notice notice-error">

            <div class="notice-icon">
                ✕
            </div>

            <div>
                <%=servletError%>
            </div>

        </div>

    <% } %>


    <% if ("medicine_used".equals(urlError)) { %>

        <div class="notice notice-error">

            <div class="notice-icon">
                🔒
            </div>

            <div>
                Cannot delete this medicine because
                it is already used in sales.
            </div>

        </div>

    <% } else if ("delete".equals(urlError)) { %>

        <div class="notice notice-error">

            <div class="notice-icon">
                ✕
            </div>

            <div>
                Failed to delete medicine.
            </div>

        </div>

    <% } else if ("invalid_id".equals(urlError)) { %>

        <div class="notice notice-error">

            <div class="notice-icon">
                ⚠️
            </div>

            <div>
                Invalid medicine ID.
            </div>

        </div>

    <% } else if ("admin_only".equals(urlError)) { %>

        <div class="notice notice-error">

            <div class="notice-icon">
                🔒
            </div>

            <div>
                Only admin users can perform this action.
            </div>

        </div>

    <% } %>



    <!-- =====================================================
         SUMMARY
         ===================================================== -->

    <div class="summary">


        <div class="summary-card">

            <div class="summary-icon">
                💊
            </div>

            <div>

                <div class="summary-label">
                    TOTAL MEDICINES
                </div>

                <div class="summary-value">
                    <%=medicineCount%>
                </div>

            </div>

        </div>



        <div class="summary-card">

            <div class="summary-icon">
                📦
            </div>

            <div>

                <div class="summary-label">
                    TOTAL STOCK
                </div>

                <div class="summary-value">
                    <%=totalStock%>
                </div>

            </div>

        </div>



        <div class="summary-card">

            <div class="summary-icon">
                ⚠️
            </div>

            <div>

                <div class="summary-label">
                    LOW STOCK
                </div>

                <div class="summary-value">
                    <%=lowStock%>
                </div>

            </div>

        </div>

    </div>



    <!-- =====================================================
         MEDICINE CARD
         ===================================================== -->

    <div class="card">


        <!-- SEARCH -->

        <div class="toolbar">

            <div class="toolbar-left">

                <form
                    class="search-form"
                    method="get"
                    action="<%=request.getContextPath()%>/MedicineServlet">


                    <div class="search-wrapper">

                        <span class="search-icon">
                            🔎
                        </span>


                        <input
                            class="search-input"
                            type="text"
                            name="keyword"
                            value="<%=keyword%>"
                            placeholder="Search medicine, generic name or form..."
                            autocomplete="off">

                    </div>


                    <button
                        class="search-btn"
                        type="submit">

                        Search

                    </button>


                    <a
                        class="clear-btn"
                        href="<%=request.getContextPath()%>/MedicineServlet">

                        Clear

                    </a>

                </form>

            </div>

        </div>



        <!-- TABLE HEADER -->

        <div class="table-header">

            <div>

                <div class="table-title">
                    Medicine Inventory
                </div>

                <div class="table-subtitle">
                    Manage all medicines in your pharmacy
                </div>

            </div>


            <div class="result-count">

                <%=medicineCount%>
                Medicines

            </div>

        </div>



        <!-- TABLE -->

        <div class="table-wrapper">

            <table>

                <thead>

                    <tr>

                        <!-- DISPLAY NUMBER ONLY -->
                        <th>
                            No.
                        </th>

                        <th>
                            Medicine
                        </th>

                        <th>
                            Generic Name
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
                            Expiry Date
                        </th>

                        <th>
                            Status
                        </th>

                        <% if (isAdmin) { %>

                            <th>
                                Actions
                            </th>

                        <% } %>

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

                        for (Medicine m : medicines) {

                            if (m == null) {
                                continue;
                            }

                            int stock =
                                    m.getQuantity();

                            String stockClass =
                                    "stock-good";

                            String statusText =
                                    "In Stock";


                            if (stock <= 0) {

                                stockClass =
                                        "stock-out";

                                statusText =
                                        "Out of Stock";

                            } else if (stock <= 100) {

                                stockClass =
                                        "stock-low";

                                statusText =
                                        "Low Stock";
                            }


                            String medicineName =
                                    m.getName() == null
                                    ? ""
                                    : m.getName();
                %>


                    <tr>


                        <!-- =================================================
                             NO.
                             ================================================= -->

                        <td class="row-number">

                            <%=rowNumber++%>

                        </td>



                        <!-- =================================================
                             MEDICINE NAME
                             ================================================= -->

                        <td>

                            <div class="medicine-name">

                                <%=medicineName%>

                            </div>

                        </td>



                        <!-- =================================================
                             GENERIC NAME
                             ================================================= -->

                        <td>

                            <span class="generic">

                                <%=m.getGenericName() != null &&
                                   !m.getGenericName()
                                      .trim()
                                      .isEmpty()
                                   ? m.getGenericName()
                                   : "—"%>

                            </span>

                        </td>



                        <!-- =================================================
                             FORM / CATEGORY
                             ================================================= -->

                        <td>

                            <%=m.getCategory() != null &&
                               !m.getCategory()
                                  .trim()
                                  .isEmpty()
                               ? m.getCategory()
                               : "—"%>

                        </td>



                        <!-- =================================================
                             STOCK
                             ================================================= -->

                        <td>

                            <span
                                class="stock-badge <%=stockClass%>">

                                <%=stock%> units

                            </span>

                        </td>



                        <!-- =================================================
                             PRICE
                             ================================================= -->

                        <td>

                            <span class="price">

                                <%=String.format(
                                    "%.2f",
                                    m.getPrice()
                                )%>

                            </span>

                        </td>



                        <!-- =================================================
                             EXPIRY DATE
                             ================================================= -->

                        <td>

                            <%=m.getExpiryDate() != null
                                ? m.getExpiryDate()
                                : "—"%>

                        </td>



                        <!-- =================================================
                             STATUS
                             ================================================= -->

                        <td>

                            <span
                                class="stock-badge <%=stockClass%>">

                                <%=statusText%>

                            </span>

                        </td>



                        <!-- =================================================
                             ACTIONS
                             ================================================= -->

                        <% if (isAdmin) { %>

                        <td>

                            <div class="actions">


                                <!-- =========================================
                                     EDIT
                                     IMPORTANT:
                                     Use DATABASE ID here.
                                     ========================================= -->

                                <a
                                    class="action-btn edit-btn"
                                    href="<%=request.getContextPath()%>/EditMedicineServlet?id=<%=m.getId()%>">

                                    ✏ Edit

                                </a>



                                <!-- =========================================
                                     DELETE
                                     IMPORTANT:
                                     Use DATABASE ID here.
                                     ========================================= -->

                                <a
                                    href="<%=request.getContextPath()%>/DeleteMedicineServlet?id=<%=m.getId()%>"
                                    class="delete-btn"
                                    onclick="return confirm('Are you sure you want to delete this medicine?');">

                                    🗑 Delete

                                </a>


                            </div>

                        </td>

                        <% } %>


                    </tr>


                <%

                        }

                    } else {

                %>


                    <!-- =================================================
                         NO MEDICINES
                         ================================================= -->

                    <tr>

                        <td
                            colspan="<%=isAdmin ? 9 : 8%>">

                            <div class="empty">


                                <div class="empty-icon">
                                    🔎
                                </div>


                                <h3>
                                    No Medicines Found
                                </h3>


                                <p>

                                    <% if (keyword != null &&
                                           !keyword.trim().isEmpty()) {
                                    %>

                                        No medicines match
                                        your search for
                                        "<strong><%=keyword%></strong>".

                                    <% } else { %>

                                        No medicines have
                                        been added yet.

                                    <% } %>

                                </p>


                            </div>

                        </td>

                    </tr>


                <% } %>


                </tbody>

            </table>

        </div>

    </div>

</div>

</main>


</body>

</html>