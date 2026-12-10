<%
    String currentPage = request.getRequestURI();
    String contextPath = request.getContextPath();

    boolean medicinePage =
            currentPage.contains("MedicineServlet") ||
            currentPage.contains("add-medicine.jsp") ||
            currentPage.contains("edit-medicine.jsp");

    boolean salesPage =
            currentPage.contains("SalesServlet") ||
            currentPage.contains("AddSaleServlet") ||
            currentPage.contains("add-sale.jsp");
%>

<style>

    /* =========================
       FIXED MAIN MENU
       ========================= */

    .main-menu {
        position: fixed;
        left: 0;
        top: 0;
        width: 245px;
        height: 100vh;

        background: linear-gradient(
            180deg,
            #173f5f 0%,
            #12344f 100%
        );

        color: white;

        z-index: 9999;

        display: flex;
        flex-direction: column;

        box-shadow:
            5px 0 25px rgba(20,45,70,0.12);

        overflow-y: auto;
    }


    /* =========================
       LOGO
       ========================= */

    .menu-logo {
        height: 85px;

        display: flex;
        align-items: center;

        padding: 0 25px;

        border-bottom:
            1px solid rgba(255,255,255,0.10);
    }

    .logo-icon {
        width: 42px;
        height: 42px;

        border-radius: 12px;

        display: flex;
        align-items: center;
        justify-content: center;

        background: #159a74;

        font-size: 21px;

        margin-right: 12px;
    }

    .logo-text {
        font-size: 19px;
        font-weight: 800;
        letter-spacing: 0.2px;
    }

    .logo-sub {
        font-size: 10px;
        color: #a9c0d0;
        margin-top: 3px;
    }


    /* =========================
       MENU TITLE
       ========================= */

    .menu-title {
        padding: 22px 22px 9px;

        font-size: 10px;
        font-weight: 700;

        color: #8faabd;

        text-transform: uppercase;

        letter-spacing: 1px;
    }


    /* =========================
       MENU ITEM
       ========================= */

    .menu-item {
        margin: 4px 12px;

        border-radius: 11px;

        overflow: hidden;
    }


    .menu-link {
        height: 48px;

        display: flex;
        align-items: center;

        padding: 0 14px;

        color: #d9e5ed;

        text-decoration: none;

        font-size: 13px;
        font-weight: 600;

        transition: 0.2s;

        cursor: pointer;
    }


    .menu-link:hover {
        background: rgba(255,255,255,0.08);
        color: white;
    }


    .menu-link.active {
        background: #159a74;
        color: white;

        box-shadow:
            0 5px 15px rgba(21,154,116,0.25);
    }


    .menu-icon {
        width: 30px;

        font-size: 17px;

        display: flex;
        align-items: center;
        justify-content: center;

        margin-right: 8px;
    }


    .menu-arrow {
        margin-left: auto;

        font-size: 12px;

        transition: 0.2s;
    }


    .menu-item.open .menu-arrow {
        transform: rotate(90deg);
    }


    /* =========================
       SUB MENU
       ========================= */

    .submenu {
        display: none;

        padding: 3px 0 7px;

        background:
            rgba(0,0,0,0.12);
    }


    .menu-item.open .submenu {
        display: block;
    }


    .submenu a {
        display: flex;
        align-items: center;

        height: 40px;

        padding-left: 53px;
        padding-right: 12px;

        color: #aebfcb;

        text-decoration: none;

        font-size: 12px;

        transition: 0.2s;
    }


    .submenu a:hover {
        color: white;
        background: rgba(255,255,255,0.06);
    }


    .submenu a.active-sub {
        color: #63d9b1;
        font-weight: 700;
    }


    /* =========================
       BOTTOM
       ========================= */

    .menu-bottom {
        margin-top: auto;

        padding: 15px 12px 20px;

        border-top:
            1px solid rgba(255,255,255,0.08);
    }


    .logout {
        display: flex;
        align-items: center;

        height: 45px;

        padding: 0 14px;

        border-radius: 10px;

        color: #ffb2b2;

        text-decoration: none;

        font-size: 13px;
        font-weight: 600;

        transition: 0.2s;
    }


    .logout:hover {
        background: rgba(255,80,80,0.10);
        color: #ffcccc;
    }


    /* =========================
       PAGE CONTENT
       ========================= */

    .main-content {
        margin-left: 245px;

        min-height: 100vh;
    }


    /* =========================
       MOBILE
       ========================= */

    @media (max-width: 800px) {

        .main-menu {
            width: 70px;
        }

        .menu-logo {
            justify-content: center;
            padding: 0;
        }

        .logo-text,
        .logo-sub,
        .menu-title,
        .menu-link span:not(.menu-icon),
        .menu-arrow,
        .submenu {
            display: none;
        }

        .logo-icon {
            margin-right: 0;
        }

        .menu-link {
            justify-content: center;
            padding: 0;
        }

        .menu-icon {
            margin-right: 0;
        }

        .logout {
            justify-content: center;
            padding: 0;
        }

        .main-content {
            margin-left: 70px;
        }

    }

</style>


<!-- =========================
     MAIN MENU
     ========================= -->

<aside class="main-menu">


    <!-- LOGO -->

    <div class="menu-logo">

        <div class="logo-icon">
            ?
        </div>

        <div>

            <div class="logo-text">
                PharmaCare
            </div>

            <div class="logo-sub">
                Pharmacy Management
            </div>

        </div>

    </div>


    <!-- MENU -->

    <div class="menu-title">
        Main Menu
    </div>


    <!-- DASHBOARD -->

    <div class="menu-item">

        <a
            href="<%=contextPath%>/DashboardServlet"
            class="menu-link
            <%= currentPage.contains("Dashboard")
                ? "active"
                : "" %>">

            <span class="menu-icon">?</span>

            <span>Dashboard</span>

        </a>

    </div>


    <!-- MEDICINES -->

    <div
        class="menu-item <%=medicinePage ? "open" : "" %>"
        id="medicineMenu">

        <div
            class="menu-link <%=medicinePage ? "active" : "" %>"
            onclick="toggleMenu('medicineMenu')">

            <span class="menu-icon">?</span>

            <span>Medicines</span>

            <span class="menu-arrow">?</span>

        </div>


        <div class="submenu">

            <a
                href="<%=contextPath%>/MedicineServlet"
                class="<%=currentPage.contains("MedicineServlet")
                    ? "active-sub"
                    : ""%>">

                ? Medicine List

            </a>


            <a
                href="<%=contextPath%>/add-medicine.jsp"
                class="<%=currentPage.contains("add-medicine.jsp")
                    ? "active-sub"
                    : ""%>">

                ? Add Medicine

            </a>

        </div>

    </div>


    <!-- SALES -->

    <div
        class="menu-item <%=salesPage ? "open" : "" %>"
        id="salesMenu">

        <div
            class="menu-link <%=salesPage ? "active" : "" %>"
            onclick="toggleMenu('salesMenu')">

            <span class="menu-icon">?</span>

            <span>Sales</span>

            <span class="menu-arrow">?</span>

        </div>


        <div class="submenu">

            <a
                href="<%=contextPath%>/SalesServlet"
                class="<%=currentPage.contains("SalesServlet")
                    ? "active-sub"
                    : ""%>">

                ? Sale Management

            </a>


            <a
                href="<%=contextPath%>/AddSaleServlet"
                class="<%=currentPage.contains("AddSaleServlet")
                    ? "active-sub"
                    : ""%>">

                ? Add Sale

            </a>

        </div>

    </div>


    <!-- USERS -->

    <div class="menu-item">

        <a
            href="<%=contextPath%>/UserServlet"
            class="menu-link">

            <span class="menu-icon">?</span>

            <span>Users</span>

        </a>

    </div>


    <!-- REPORTS -->

    <div class="menu-item">

        <a
            href="<%=contextPath%>/ReportServlet"
            class="menu-link">

            <span class="menu-icon">?</span>

            <span>Reports</span>

        </a>

    </div>


    <!-- BOTTOM -->

    <div class="menu-bottom">

        <a
            href="<%=contextPath%>/LogoutServlet"
            class="logout"
            onclick="return confirm('Are you sure you want to logout?');">

            <span class="menu-icon">?</span>

            <span>Logout</span>

        </a>

    </div>


</aside>


<script>

    function toggleMenu(id) {

        const menu =
            document.getElementById(id);

        const allMenus =
            document.querySelectorAll(
                ".menu-item"
            );


        allMenus.forEach(function(item) {

            if (item.id !== id) {

                item.classList.remove(
                    "open"
                );

            }

        });


        menu.classList.toggle("open");

    }

</script>