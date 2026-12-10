<%@ page contentType="text/html;charset=UTF-8" %>

<%
    boolean isAdmin =
            session != null
            && "admin".equalsIgnoreCase(
                    String.valueOf(
                            session.getAttribute("role")
                    )
            );

    if (!isAdmin) {
        response.sendRedirect(
                request.getContextPath()
                + "/admin-login.jsp"
        );
        return;
    }
%>
<%@ page import="common.model.Medicine" %>

<%
    Medicine medicine =
        (Medicine) request.getAttribute("medicine");
%>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <title>Edit Medicine - PharmaCare</title>

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <style>

        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: "Segoe UI", Arial, sans-serif;
            background: #f4f7fb;
            color: #26384a;
        }

        /* =========================
           SIDEBAR
           ========================= */

        .sidebar {
            position: fixed;
            left: 0;
            top: 0;
            bottom: 0;

            width: 240px;

            background: #ffffff;

            border-right: 1px solid #e5ebf1;

            padding: 25px 15px;

            z-index: 1000;
        }

        .logo {
            display: flex;
            align-items: center;
            gap: 10px;

            padding: 0 12px;
            margin-bottom: 35px;
        }

        .logo-icon {
            width: 42px;
            height: 42px;

            display: flex;
            align-items: center;
            justify-content: center;

            background: #e9f8f1;

            border-radius: 12px;

            font-size: 21px;
        }

        .logo-text {
            font-size: 20px;
            font-weight: 800;
            color: #159a74;
        }

        .menu-title {
            padding: 0 13px;
            margin-bottom: 10px;

            font-size: 10px;
            font-weight: 700;

            color: #9aa7b5;

            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .menu a {
            display: flex;
            align-items: center;
            gap: 12px;

            padding: 12px 14px;
            margin-bottom: 5px;

            border-radius: 10px;

            text-decoration: none;

            color: #607080;

            font-size: 13px;
            font-weight: 600;

            transition: 0.2s;
        }

        .menu a:hover {
            background: #f0f8f5;
            color: #159a74;
        }

        .menu a.active {
            background: #e9f8f1;
            color: #159a74;
        }

        .menu-icon {
            width: 22px;
            text-align: center;
            font-size: 17px;
        }

        /* =========================
           MAIN
           ========================= */

        .main {
            margin-left: 240px;
            min-height: 100vh;
        }

        .topbar {
            height: 72px;

            display: flex;
            align-items: center;
            justify-content: space-between;

            padding: 0 35px;

            background: white;

            border-bottom: 1px solid #e7edf2;
        }

        .topbar-title {
            font-size: 15px;
            font-weight: 700;
            color: #31465a;
        }

        .page {
            max-width: 950px;
            margin: auto;

            padding: 35px;
        }

        /* =========================
           PAGE HEADER
           ========================= */

        .page-header {
            display: flex;
            justify-content: space-between;
            align-items: center;

            margin-bottom: 25px;
        }

        .page-header h1 {
            margin: 0;

            color: #173f5f;
            font-size: 28px;
        }

        .page-header p {
            margin: 6px 0 0;

            color: #8a98a8;
            font-size: 13px;
        }

        .back-btn {
            padding: 11px 16px;

            border-radius: 9px;

            text-decoration: none;

            background: white;
            border: 1px solid #dce5ed;

            color: #607080;

            font-size: 13px;
            font-weight: 600;
        }

        .back-btn:hover {
            background: #f5f8fb;
        }

        /* =========================
           CARD
           ========================= */

        .card {
            background: white;

            border: 1px solid #e5ebf1;

            border-radius: 18px;

            padding: 30px;

            box-shadow:
                0 10px 30px rgba(40,60,80,0.06);
        }

        .section-title {
            display: flex;
            align-items: center;
            gap: 10px;

            margin-bottom: 22px;

            color: #294861;

            font-size: 16px;
            font-weight: 700;
        }

        .section-icon {
            width: 34px;
            height: 34px;

            display: flex;
            align-items: center;
            justify-content: center;

            border-radius: 9px;

            background: #eef8f4;
        }

        /* =========================
           FORM
           ========================= */

        .grid {
            display: grid;

            grid-template-columns:
                repeat(2, minmax(0, 1fr));

            gap: 20px;
        }

        .field.full {
            grid-column: 1 / -1;
        }

        label {
            display: block;

            margin-bottom: 7px;

            color: #526476;

            font-size: 12px;
            font-weight: 700;
        }

        .required {
            color: #e05252;
        }

        input,
        select {
            width: 100%;

            height: 46px;

            padding: 0 14px;

            border: 1px solid #dce5ed;

            border-radius: 10px;

            background: #fbfdff;

            color: #263b50;

            font-size: 13px;

            outline: none;

            transition: 0.2s;
        }

        input:focus,
        select:focus {
            background: white;

            border-color: #4a95df;

            box-shadow:
                0 0 0 4px
                rgba(74,149,223,0.10);
        }

        /* =========================
           ACTIONS
           ========================= */

        .actions {
            display: flex;
            justify-content: flex-end;

            gap: 10px;

            margin-top: 30px;
            padding-top: 23px;

            border-top: 1px solid #edf1f5;
        }

        .btn {
            height: 45px;

            padding: 0 20px;

            display: inline-flex;
            align-items: center;
            justify-content: center;

            border-radius: 10px;

            text-decoration: none;

            font-size: 13px;
            font-weight: 700;

            cursor: pointer;
        }

        .btn-cancel {
            background: white;

            color: #657585;

            border: 1px solid #dce4ec;
        }

        .btn-save {
            border: none;

            background:
                linear-gradient(
                    135deg,
                    #258b5b,
                    #1f9b72
                );

            color: white;

            box-shadow:
                0 7px 18px
                rgba(37,139,91,0.20);
        }

        .btn-save:hover {
            transform: translateY(-1px);
        }

        .not-found {
            padding: 35px;

            text-align: center;

            color: #8a98a8;
        }

        /* =========================
           RESPONSIVE
           ========================= */

        @media (max-width: 800px) {

            .sidebar {
                width: 210px;
            }

            .main {
                margin-left: 210px;
            }

            .grid {
                grid-template-columns: 1fr;
            }

            .field.full {
                grid-column: auto;
            }

        }

        @media (max-width: 650px) {

            .sidebar {
                position: static;
                width: 100%;
                height: auto;
            }

            .main {
                margin-left: 0;
            }

            .topbar {
                padding: 0 20px;
            }

            .page {
                padding: 20px 15px;
            }

            .page-header {
                align-items: flex-start;
                flex-direction: column;
                gap: 15px;
            }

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

    
    </style>

</head>

<body>


<!-- =========================
     SIDEBAR
     ========================= -->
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


<!-- =========================
     MAIN
     ========================= -->

<div class="main">


    <div class="topbar">

        <div class="topbar-title">
            Medicine Management
        </div>

    </div>


    <div class="page">


        <div class="page-header">

            <div>

                <h1>Edit Medicine</h1>

                <p>
                    Update medicine information and inventory details.
                </p>

            </div>


            <a
                class="back-btn"
                href="<%=request.getContextPath()%>/MedicineServlet">

                ← Back to Medicines

            </a>

        </div>


        <div class="card">


            <% if (medicine == null) { %>

                <div class="not-found">

                    <h3>Medicine Not Found</h3>

                    <p>
                        The selected medicine could not be found.
                    </p>

                </div>

            <% } else { %>


            <div class="section-title">

                <div class="section-icon">
                    ✏️
                </div>

                Medicine Information

            </div>


            <form
                method="post"
                action="<%=request.getContextPath()%>/EditMedicineServlet">


                <input
                    type="hidden"
                    name="id"
                    value="<%=medicine.getId()%>">


                <div class="grid">


                    <div class="field">

                        <label>
                            Medicine Name
                            <span class="required">*</span>
                        </label>

                        <input
                            type="text"
                            name="name"
                            value="<%=medicine.getName() != null ? medicine.getName() : ""%>"
                            required>

                    </div>


                    <div class="field">

                        <label>
                            Generic Name
                            <span class="required">*</span>
                        </label>

                        <input
                            type="text"
                            name="genericName"
                            value="<%=medicine.getGenericName() != null ? medicine.getGenericName() : ""%>"
                            required>

                    </div>


                    <div class="field">

                        <label>
                            Form
                            <span class="required">*</span>
                        </label>

                        <input
                            type="text"
                            name="form"
                            value="<%=medicine.getCategory() != null ? medicine.getCategory() : ""%>"
                            placeholder="Tablet / Capsule / Syrup"
                            required>

                    </div>


                    <div class="field">

                        <label>
                            Quantity
                            <span class="required">*</span>
                        </label>

                        <input
                            type="number"
                            name="quantity"
                            min="0"
                            value="<%=medicine.getQuantity()%>"
                            required>

                    </div>


                    <div class="field">

                        <label>
                            Price
                            <span class="required">*</span>
                        </label>

                        <input
                            type="number"
                            name="price"
                            min="0"
                            step="0.01"
                            value="<%=medicine.getPrice()%>"
                            required>

                    </div>


                    <div class="field">

                        <label>
                            Expiry Date
                            <span class="required">*</span>
                        </label>

                        <input
                            type="date"
                            name="expiryDate"
                            value="<%=medicine.getExpiryDate()%>"
                            required>

                    </div>


                </div>


                <div class="actions">

                    <a
                        class="btn btn-cancel"
                        href="<%=request.getContextPath()%>/MedicineServlet">

                        Cancel

                    </a>


                    <button
                        type="submit"
                        class="btn btn-save">

                        ✓ Update Medicine

                    </button>

                </div>


            </form>

            <% } %>

        </div>

    </div>

</div>

</body>

</html>