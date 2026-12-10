<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page contentType="text/html;charset=UTF-8" %>

<%
        String currentPage = request.getServletPath();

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
<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <title>Add Medicine - PharmaCare</title>

    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <style>

        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: "Segoe UI", Arial, sans-serif;
            background: #f4f8fb;
            color: #263b50;
        }

        /* =================================
           FIXED SIDEBAR
           ================================= */

        .sidebar {

            position: fixed;

            left: 0;
            top: 0;

            width: 240px;
            height: 100vh;

            background: #ffffff;

            border-right: 1px solid #e4ebf1;

            padding: 25px 15px;

            box-shadow:
                4px 0 20px rgba(30,60,90,0.05);

            z-index: 1000;
        }

        .logo {

            display: flex;

            align-items: center;

            gap: 11px;

            padding: 5px 12px 28px;

            font-size: 21px;

            font-weight: 800;

            color: #159a74;
        }

        .logo-icon {

            width: 40px;
            height: 40px;

            border-radius: 12px;

            display: flex;

            align-items: center;
            justify-content: center;

            background: #eaf8f2;

            font-size: 21px;
        }

        .menu-title {

            padding: 0 12px;

            margin: 10px 0 12px;

            font-size: 10px;

            font-weight: 800;

            color: #9aa8b5;

            text-transform: uppercase;

            letter-spacing: 1px;
        }

        .menu {

            display: flex;

            flex-direction: column;

            gap: 6px;
        }

        .menu a {

            display: flex;

            align-items: center;

            gap: 12px;

            padding: 13px 14px;

            border-radius: 11px;

            text-decoration: none;

            color: #607080;

            font-size: 14px;

            font-weight: 600;

            transition: 0.2s;
        }

        .menu a:hover {

            background: #eef8f4;

            color: #159a74;
        }

        /*
         * Medicines is active because
         * Add Medicine belongs to Medicines
         */

        .menu a.active {

            background: #e7f7f0;

            color: #159a74;
        }

        .menu-icon {

            width: 23px;

            text-align: center;

            font-size: 17px;
        }


        /* =================================
           MAIN CONTENT
           ================================= */

        .main {

            margin-left: 240px;

            min-height: 100vh;

            padding: 35px 40px 50px;
        }


        /* =================================
           PAGE HEADER
           ================================= */

        .page-header {

            display: flex;

            justify-content: space-between;

            align-items: center;

            margin-bottom: 25px;
        }

        .title-area {

            display: flex;

            align-items: center;

            gap: 14px;
        }

        .title-icon {

            width: 54px;
            height: 54px;

            display: flex;

            align-items: center;
            justify-content: center;

            border-radius: 16px;

            background: #eaf8f2;

            font-size: 25px;
        }

        .title-area h1 {

            margin: 0;

            font-size: 29px;

            color: #173f5f;
        }

        .title-area p {

            margin: 5px 0 0;

            color: #8997a5;

            font-size: 13px;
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



        /* =================================
           BACK BUTTON
           ================================= */

        .back-btn {

            display: inline-flex;

            align-items: center;

            gap: 7px;

            padding: 11px 16px;

            border-radius: 10px;

            border: 1px solid #dfe7ef;

            background: white;

            color: #52616b;

            text-decoration: none;

            font-size: 13px;

            font-weight: 600;

            transition: 0.2s;
        }

        .back-btn:hover {

            background: #f4f8fb;

            transform: translateY(-1px);
        }


        /* =================================
           FORM CARD
           ================================= */

        .card {

            max-width: 900px;

            background: white;

            border: 1px solid #e4ebf2;

            border-radius: 20px;

            padding: 32px;

            box-shadow:
                0 12px 35px rgba(35,55,80,0.07);
        }


        /* =================================
           SECTION
           ================================= */

        .section {

            margin-bottom: 28px;
        }

        .section-title {

            display: flex;

            align-items: center;

            gap: 9px;

            margin-bottom: 18px;

            padding-bottom: 12px;

            border-bottom: 1px solid #edf1f5;

            color: #294861;

            font-size: 16px;

            font-weight: 800;
        }

        .section-title span {

            width: 30px;
            height: 30px;

            display: flex;

            align-items: center;
            justify-content: center;

            border-radius: 9px;

            background: #eef8f4;

            font-size: 15px;
        }


        /* =================================
           GRID
           ================================= */

        .grid {

            display: grid;

            grid-template-columns:
                repeat(2, minmax(0, 1fr));

            gap: 19px;
        }

        .field {

            min-width: 0;
        }

        .field.full {

            grid-column: 1 / -1;
        }


        /* =================================
           LABEL
           ================================= */

        label {

            display: block;

            margin-bottom: 7px;

            color: #44576b;

            font-size: 12px;

            font-weight: 700;
        }

        .required {

            color: #e05252;
        }


        /* =================================
           INPUT
           ================================= */

        input,
        select {

            width: 100%;

            height: 47px;

            padding: 0 14px;

            border: 1px solid #dce5ed;

            border-radius: 11px;

            background: #fbfdff;

            color: #263b50;

            font-size: 13px;

            outline: none;

            transition:
                border-color 0.2s,
                box-shadow 0.2s,
                background 0.2s;
        }

        input:hover,
        select:hover {

            border-color: #c6d5e2;
        }

        input:focus,
        select:focus {

            background: white;

            border-color: #159a74;

            box-shadow:
                0 0 0 4px
                rgba(21,154,116,0.10);
        }


        /* =================================
           INPUT HELP
           ================================= */

        .help {

            margin-top: 6px;

            color: #8b99a7;

            font-size: 11px;
        }


        /* =================================
           ACTIONS
           ================================= */

        .actions {

            display: flex;

            justify-content: flex-end;

            gap: 11px;

            margin-top: 28px;

            padding-top: 23px;

            border-top: 1px solid #edf1f5;
        }

        .btn {

            height: 46px;

            padding: 0 21px;

            border-radius: 11px;

            display: inline-flex;

            align-items: center;

            justify-content: center;

            gap: 8px;

            font-size: 13px;

            font-weight: 700;

            text-decoration: none;

            cursor: pointer;

            transition: 0.2s;
        }

        .btn-cancel {

            border: 1px solid #dce4ec;

            background: white;

            color: #607080;
        }

        .btn-cancel:hover {

            background: #f5f7f9;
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

            box-shadow:
                0 10px 24px
                rgba(37,139,91,0.28);
        }


        /* =================================
           RESPONSIVE
           ================================= */

        @media (max-width: 900px) {

            .sidebar {

                width: 210px;
            }

            .main {

                margin-left: 210px;

                padding: 25px;
            }

        }

        @media (max-width: 700px) {

            .sidebar {

                position: relative;

                width: 100%;

                height: auto;

                padding: 18px;
            }

            .logo {

                padding-bottom: 18px;
            }

            .menu {

                flex-direction: row;

                flex-wrap: wrap;
            }

            .menu a {

                flex: 1;

                min-width: 120px;
            }

            .main {

                margin-left: 0;

                padding: 25px 15px;
            }

            .page-header {

                align-items: flex-start;

                flex-direction: column;

                gap: 15px;
            }

            .back-btn {

                width: 100%;

                justify-content: center;
            }

            .grid {

                grid-template-columns: 1fr;
            }

            .field.full {

                grid-column: auto;
            }

            .card {

                padding: 22px 18px;
            }

            .actions {

                flex-direction: column-reverse;
            }

            .actions .btn {

                width: 100%;
            }

        }

    </style>

</head>


<body>


<!-- =========================================
     FIXED SIDEBAR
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

<div class="main">


    <!-- HEADER -->

    <div class="page-header">

        <div class="title-area">

            <div class="title-icon">
                💊
            </div>

            <div>

                <h1>
                    Add Medicine
                </h1>

                <p>
                    Add a new medicine to your pharmacy inventory.
                </p>

            </div>

        </div>


        <a
            class="back-btn"
            href="<%=request.getContextPath()%>/MedicineServlet">

            ← Back to Medicines

        </a>

    </div>


    <!-- FORM CARD -->

    <div class="card">


        <form
            method="post"
            action="<%=request.getContextPath()%>/AddMedicineServlet">


            <!-- =================================
                 BASIC INFORMATION
                 ================================= -->

            <div class="section">

                <div class="section-title">

                    <span>
                        💊
                    </span>

                    Medicine Information

                </div>


                <div class="grid">


                    <!-- Medicine Name -->

                    <div class="field">

                        <label>

                            Medicine Name

                            <span class="required">
                                *
                            </span>

                        </label>

                        <input
                            type="text"
                            name="name"
                            placeholder="Enter medicine name"
                            maxlength="100"
                            required>

                    </div>


                    <!-- Generic Name -->

                    <div class="field">

                        <label>

                            Generic Name

                            <span class="required">
                                *
                            </span>

                        </label>

                        <input
                            type="text"
                            name="genericName"
                            placeholder="Enter generic name"
                            maxlength="100"
                            required>

                    </div>


                    <!-- Form -->

                    <div class="field">

                        <label>

                            Form

                            <span class="required">
                                *
                            </span>

                        </label>

                        <select
                            name="form"
                            required>

                            <option value="">
                                -- Select Form --
                            </option>

                            <option value="Tablet">
                                Tablet
                            </option>

                            <option value="Capsule">
                                Capsule
                            </option>

                            <option value="Syrup">
                                Syrup
                            </option>

                            <option value="Injection">
                                Injection
                            </option>

                            <option value="Cream">
                                Cream
                            </option>

                            <option value="Ointment">
                                Ointment
                            </option>

                            <option value="Drops">
                                Drops
                            </option>

                            <option value="Other">
                                Other
                            </option>

                        </select>

                        <div class="help">
                            Select the medicine dosage form.
                        </div>

                    </div>


                    <!-- Quantity -->

                    <div class="field">

                        <label>

                            Quantity

                            <span class="required">
                                *
                            </span>

                        </label>

                        <input
                            type="number"
                            name="quantity"
                            min="0"
                            placeholder="Enter stock quantity"
                            required>

                        <div class="help">
                            Current available stock.
                        </div>

                    </div>


                    <!-- Price -->

                    <div class="field">

                        <label>

                            Price

                            <span class="required">
                                *
                            </span>

                        </label>

                        <input
                            type="number"
                            name="price"
                            step="0.01"
                            min="0"
                            placeholder="0.00"
                            required>

                        <div class="help">
                            Price per unit.
                        </div>

                    </div>


                    <!-- Expiry Date -->

                    <div class="field">

                        <label>

                            Expiry Date

                            <span class="required">
                                *
                            </span>

                        </label>

                        <input
                            type="date"
                            name="expiryDate"
                            required>

                        <div class="help">
                            Medicine expiration date.
                        </div>

                    </div>


                </div>

            </div>


            <!-- =================================
                 BUTTONS
                 ================================= -->

            <div class="actions">


                <a
                    class="btn btn-cancel"
                    href="<%=request.getContextPath()%>/MedicineServlet">

                    Cancel

                </a>


                <button
                    type="submit"
                    class="btn btn-save">

                    ✓ Add Medicine

                </button>


            </div>


        </form>

    </div>


</div>


</body>

</html>