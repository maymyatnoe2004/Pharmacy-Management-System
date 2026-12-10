<%@ page contentType="text/html;charset=UTF-8" %>

<%@ page import="java.util.List" %>
<%@ page import="common.model.Medicine" %>

<%
        String currentPage = request.getServletPath();

    List<Medicine> medicines =
            (List<Medicine>)
            request.getAttribute("medicines");

    String error =
            request.getParameter("error");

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

    <title>PharmaCare - New Sale</title>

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
            color: #263b50;
        }

        .sidebar {
            position: fixed;
            left: 0;
            top: 0;
            bottom: 0;
            width: 245px;
            background: white;
            border-right: 1px solid #e6edf3;
            padding: 25px 16px;
            box-shadow: 5px 0 25px rgba(35,55,80,0.04);
        }

        .brand {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 5px 10px 28px;
            border-bottom: 1px solid #edf1f5;
            margin-bottom: 25px;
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
.menu-icon {
            width: 30px;
            height: 30px;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 8px;
            background: #f4f7fa;
        }

        .brand-icon {
            width: 44px;
            height: 44px;
            border-radius: 13px;
            display: flex;
            align-items: center;
            justify-content: center;
            background: linear-gradient(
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
            color: #607080;
            font-size: 13px;
            font-weight: 600;
            text-decoration: none;
        }

        .menu-item:hover,
        .menu-item.active {
            background: #eaf8f1;
            color: #188153;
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

        .main {
            margin-left: 245px;
            min-height: 100vh;
            padding: 30px 35px 50px;
        }

        .page {
            max-width: 1100px;
            margin: auto;
        }

        .header {
            margin-bottom: 25px;
        }

        .header h1 {
            margin: 0;
            font-size: 30px;
            color: #173f5f;
        }

        .header p {
            margin: 7px 0 0;
            color: #8593a1;
            font-size: 13px;
        }

        .card {
            background: white;
            border: 1px solid #e5ecf2;
            border-radius: 17px;
            padding: 25px;
            margin-bottom: 20px;
            box-shadow: 0 7px 25px rgba(35,55,80,0.05);
        }

        .card-title {
            font-size: 16px;
            font-weight: 700;
            color: #294861;
            margin-bottom: 18px;
        }

        .medicine-row {
            display: grid;
            grid-template-columns: 2fr 1fr 1fr 1fr auto;
            gap: 12px;
            align-items: end;
            padding: 15px;
            margin-bottom: 12px;
            border: 1px solid #e3eaf0;
            border-radius: 12px;
            background: #fbfcfe;
        }

        label {
            display: block;
            font-size: 11px;
            font-weight: 700;
            color: #718396;
            margin-bottom: 7px;
        }

        select,
        input {
            width: 100%;
            padding: 11px 12px;
            border: 1px solid #dce5ec;
            border-radius: 9px;
            outline: none;
            background: white;
            color: #294861;
            font-size: 12px;
        }

        select:focus,
        input:focus {
            border-color: #29a675;
        }

        .price-box,
        .stock-box,
        .subtotal-box {
            padding: 11px 12px;
            border-radius: 9px;
            background: #f3f8f6;
            font-size: 12px;
            font-weight: 700;
            color: #198754;
            min-height: 40px;
            display: flex;
            align-items: center;
        }

        .stock-box {
            background: #eef5ff;
            color: #246bce;
        }

        .remove-btn {
            width: 40px;
            height: 40px;
            border: none;
            border-radius: 9px;
            background: #fff0f0;
            color: #dc3545;
            cursor: pointer;
            font-size: 16px;
        }

        .remove-btn:hover {
            background: #ffe0e0;
        }

        .add-btn {
            border: none;
            padding: 11px 17px;
            border-radius: 9px;
            background: #eaf8f1;
            color: #188153;
            font-weight: 700;
            cursor: pointer;
            font-size: 12px;
        }

        .add-btn:hover {
            background: #d9f2e6;
        }

        .payment-area {
            max-width: 350px;
        }

        .summary {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-top: 20px;
            padding: 20px;
            border-radius: 13px;
            background: #f3faf6;
            border: 1px solid #dcefe5;
        }

        .summary-label {
            font-size: 13px;
            color: #718396;
            font-weight: 700;
        }

        .summary-total {
            font-size: 24px;
            color: #198754;
            font-weight: 800;
        }

        .actions {
            display: flex;
            justify-content: flex-end;
            gap: 10px;
        }

        .cancel-btn {
            padding: 12px 20px;
            border-radius: 10px;
            background: #f1f3f5;
            color: #687785;
            text-decoration: none;
            font-size: 12px;
            font-weight: 700;
        }

        .submit-btn {
            padding: 12px 22px;
            border: none;
            border-radius: 10px;
            background: linear-gradient(
                135deg,
                #258b5b,
                #1f9b72
            );
            color: white;
            font-size: 12px;
            font-weight: 700;
            cursor: pointer;
        }

        .error {
            padding: 13px 16px;
            margin-bottom: 20px;
            border-radius: 10px;
            background: #fff0f0;
            border: 1px solid #ffd4d4;
            color: #dc3545;
            font-size: 12px;
            font-weight: 600;
        }

        @media (max-width: 900px) {

            .medicine-row {
                grid-template-columns: 1fr 1fr;
            }

            .remove-btn {
                width: 100%;
            }
        }

        @media (max-width: 600px) {

            .sidebar {
                width: 68px;
                padding: 18px 8px;
            }

            .brand-text,
            .menu-title,
            .menu-item span:not(.menu-icon) {
                display: none;
            }

            .brand {
                justify-content: center;
            }

            .menu-item {
                justify-content: center;
            }

            .main {
                margin-left: 68px;
                padding: 20px 12px;
            }

            .card {
                padding: 17px;
            }

            .medicine-row {
                grid-template-columns: 1fr;
            }

            .actions {
                flex-direction: column;
            }

            .cancel-btn,
            .submit-btn {
                text-align: center;
                width: 100%;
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


<!-- =====================================================
     MAIN
===================================================== -->

<div class="main">

    <div class="page">


        <!-- HEADER -->

        <div class="header">

            <h1>
                New Sale
            </h1>

            <p>
                Create a pharmacy transaction with one or more medicines.
            </p>

        </div>


        <!-- ERROR -->

        <% if ("required".equals(error)) { %>

            <div class="error">
                Please select at least one medicine and enter quantity.
            </div>

        <% } else if ("invalid".equals(error)) { %>

            <div class="error">
                Invalid medicine or quantity.
            </div>

        <% } else if ("quantity".equals(error)) { %>

            <div class="error">
                Quantity must be greater than zero.
            </div>

        <% } else if ("stock".equals(error)) { %>

            <div class="error">
                Not enough medicine stock.
            </div>

        <% } else if ("medicine".equals(error)) { %>

            <div class="error">
                Medicine not found.
            </div>

        <% } else if ("duplicate".equals(error)) { %>

            <div class="error">
                The same medicine cannot be added twice.
            </div>

        <% } else if ("failed".equals(error)) { %>

            <div class="error">
                Failed to create sale.
            </div>

        <% } else if ("server".equals(error)) { %>

            <div class="error">
                Server error. Please try again.
            </div>

        <% } %>


        <!-- =================================================
             MEDICINES
        ================================================= -->

        <form
            method="post"
            action="<%=request.getContextPath()%>/AddSaleServlet"
            onsubmit="return validateSale();">


            <div class="card">

                <div class="card-title">
                    🛒 Selected Medicines
                </div>


                <div id="medicineContainer">


                    <!-- FIRST ROW -->

                    <div class="medicine-row">


                        <div>

                            <label>
                                Medicine
                            </label>

                            <select
                                name="medicineId"
                                onchange="medicineChanged(this)"
                                required>

                                <option value="">
                                    Select Medicine
                                </option>

                                <%
                                    if (medicines != null) {

                                        for (Medicine medicine :
                                                medicines) {
                                %>

                                    <option
                                        value="<%=medicine.getId()%>"
                                        data-price="<%=medicine.getPrice()%>"
                                        data-stock="<%=medicine.getQuantity()%>">

                                        <%=medicine.getName()%>

                                    </option>

                                <%
                                        }
                                    }
                                %>

                            </select>

                        </div>


                        <div>

                            <label>
                                Unit Price
                            </label>

                            <div class="price-box">
                                —
                            </div>

                        </div>


                        <div>

                            <label>
                                Available Stock
                            </label>

                            <div class="stock-box">
                                —
                            </div>

                        </div>


                        <div>

                            <label>
                                Quantity
                            </label>

                            <input
                                type="number"
                                name="quantity"
                                min="1"
                                value="1"
                                onchange="calculateTotal()"
                                oninput="calculateTotal()"
                                required>

                        </div>


                        <button
                            type="button"
                            class="remove-btn"
                            onclick="removeRow(this)">

                            ×

                        </button>


                    </div>


                </div>


                <!-- ADD MEDICINE -->

                <button
                    type="button"
                    class="add-btn"
                    onclick="addMedicineRow()">

                    + Add Another Medicine

                </button>


            </div>


            <!-- =================================================
                 PAYMENT
            ================================================= -->

            <div class="card">

                <div class="card-title">
                    💳 Payment
                </div>


                <div class="payment-area">

                    <label>
                        Payment Method
                    </label>

                    <select
                        name="paymentMethod"
                        required>

                        <option value="Cash">
                            Cash
                        </option>

                        <option value="Card">
                            Card
                        </option>

                        <option value="Mobile Banking">
                            Mobile Banking
                        </option>

                    </select>

                </div>


                <!-- TOTAL -->

                <div class="summary">

                    <div class="summary-label">
                        TRANSACTION TOTAL
                    </div>

                    <div
                        class="summary-total"
                        id="grandTotal">

                        0.00

                    </div>

                </div>

            </div>


            <!-- ACTIONS -->

            <div class="actions">

                <a
                    href="<%=request.getContextPath()%>/SalesServlet"
                    class="cancel-btn">

                    Cancel

                </a>


                <button
                    type="submit"
                    class="submit-btn">

                    ✓ Complete Sale

                </button>

            </div>


        </form>


    </div>

</div>


<script>


// =====================================================
// MEDICINE CHANGE
// =====================================================

function medicineChanged(select) {

    const row =
        select.closest(".medicine-row");

    const option =
        select.options[
            select.selectedIndex
        ];


    const price =
        option.dataset.price;


    const stock =
        option.dataset.stock;


    const priceBox =
        row.querySelector(
            ".price-box"
        );


    const stockBox =
        row.querySelector(
            ".stock-box"
        );


    if (!option.value) {

        priceBox.textContent =
            "—";

        stockBox.textContent =
            "—";

        calculateTotal();

        return;
    }


    priceBox.textContent =
        formatMoney(
            parseFloat(price)
        );


    stockBox.textContent =
        stock;


    const quantity =
        row.querySelector(
            'input[name="quantity"]'
        );


    quantity.max =
        stock;


    if (parseInt(quantity.value) >
        parseInt(stock)) {

        quantity.value =
            stock > 0
            ? stock
            : 1;
    }


    calculateTotal();
}


// =====================================================
// ADD MEDICINE ROW
// =====================================================

function addMedicineRow() {

    const container =
        document.getElementById(
            "medicineContainer"
        );


    const firstRow =
        container.querySelector(
            ".medicine-row"
        );


    const newRow =
        firstRow.cloneNode(true);


    // Reset select

    const select =
        newRow.querySelector(
            "select"
        );

    select.selectedIndex = 0;


    // Reset quantity

    const quantity =
        newRow.querySelector(
            'input[name="quantity"]'
        );

    quantity.value = 1;

    quantity.removeAttribute("max");


    // Reset information

    newRow.querySelector(
        ".price-box"
    ).textContent = "—";


    newRow.querySelector(
        ".stock-box"
    ).textContent = "—";


    container.appendChild(
        newRow
    );


    calculateTotal();
}


// =====================================================
// REMOVE ROW
// =====================================================

function removeRow(button) {

    const container =
        document.getElementById(
            "medicineContainer"
        );


    const rows =
        container.querySelectorAll(
            ".medicine-row"
        );


    if (rows.length <= 1) {

        alert(
            "At least one medicine is required."
        );

        return;
    }


    button.closest(
        ".medicine-row"
    ).remove();


    calculateTotal();
}


// =====================================================
// CALCULATE TOTAL
// =====================================================

function calculateTotal() {

    const rows =
        document.querySelectorAll(
            ".medicine-row"
        );


    let total = 0;


    rows.forEach(
        function(row) {


            const select =
                row.querySelector(
                    "select"
                );


            const option =
                select.options[
                    select.selectedIndex
                ];


            if (!option ||
                !option.value) {

                return;
            }


            const price =
                parseFloat(
                    option.dataset.price
                ) || 0;


            const quantity =
                parseInt(
                    row.querySelector(
                        'input[name="quantity"]'
                    ).value
                ) || 0;


            total +=
                price * quantity;
        }
    );


    document.getElementById(
        "grandTotal"
    ).textContent =
        formatMoney(total);
}


// =====================================================
// VALIDATE
// =====================================================

function validateSale() {

    const rows =
        document.querySelectorAll(
            ".medicine-row"
        );


    if (rows.length === 0) {

        alert(
            "Please add at least one medicine."
        );

        return false;
    }


    const selectedIds =
        [];


    for (const row of rows) {

        const select =
            row.querySelector(
                "select"
            );


        const quantity =
            row.querySelector(
                'input[name="quantity"]'
            );


        if (!select.value) {

            alert(
                "Please select a medicine."
            );

            return false;
        }


        if (!quantity.value ||
            parseInt(quantity.value) <= 0) {

            alert(
                "Quantity must be greater than zero."
            );

            return false;
        }


        const option =
            select.options[
                select.selectedIndex
            ];


        const stock =
            parseInt(
                option.dataset.stock
            );


        const qty =
            parseInt(
                quantity.value
            );


        if (qty > stock) {

            alert(
                "Not enough stock for "
                + option.text.trim()
            );

            return false;
        }


        if (selectedIds.includes(
                select.value
            )) {

            alert(
                "The same medicine cannot be added twice."
            );

            return false;
        }


        selectedIds.push(
            select.value
        );
    }


    return true;
}


// =====================================================
// MONEY FORMAT
// =====================================================

function formatMoney(value) {

    return Number(value)
        .toFixed(2);
}


// =====================================================
// INITIAL TOTAL
// =====================================================

calculateTotal();

</script>


</body>

</html>