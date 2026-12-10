<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <title>Admin Login - PharmaCare</title>

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <style>

        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            min-height: 100vh;

            display: flex;
            align-items: center;
            justify-content: center;

            font-family: "Segoe UI", Arial, sans-serif;

            background:
                linear-gradient(
                    135deg,
                    #f3f8f6,
                    #f4f7fb
                );

            color: #173f5f;
        }


        /* =========================================
           LOGIN CARD
           ========================================= */

        .login-card {

            width: 390px;

            background: #ffffff;

            padding: 38px 35px 32px;

            border-radius: 20px;

            border: 1px solid #e3ebf2;

            box-shadow:
                0 18px 45px
                rgba(35, 55, 80, 0.10);
        }


        /* =========================================
           ICON
           ========================================= */

        .icon {

            width: 72px;
            height: 72px;

            margin: 0 auto 20px;

            display: flex;

            align-items: center;
            justify-content: center;

            border-radius: 20px;

            background: #e8f7f0;

            font-size: 32px;

            box-shadow:
                0 8px 20px
                rgba(43, 138, 104, 0.08);
        }


        /* =========================================
           TITLE
           ========================================= */

        h2 {

            margin: 0;

            text-align: center;

            color: #173f5f;

            font-size: 25px;

            font-weight: 700;
        }


        .subtitle {

            margin: 9px 0 28px;

            text-align: center;

            color: #8a98a7;

            font-size: 13px;

            line-height: 1.5;
        }


        /* =========================================
           FORM
           ========================================= */

        .form-group {

            margin-bottom: 18px;
        }


        label {

            display: block;

            margin-bottom: 8px;

            color: #40566b;

            font-size: 12px;

            font-weight: 700;
        }


        input {

            width: 100%;

            height: 46px;

            padding: 0 14px;

            border: 1px solid #dce5ed;

            border-radius: 9px;

            outline: none;

            background: #ffffff;

            color: #273f52;

            font-family: inherit;

            font-size: 13px;

            transition:
                border-color 0.2s ease,
                box-shadow 0.2s ease;
        }


        input::placeholder {

            color: #a2adb7;
        }


        input:focus {

            border-color: #2b8a68;

            box-shadow:
                0 0 0 3px
                rgba(43, 138, 104, 0.10);
        }


        /* =========================================
           LOGIN BUTTON
           ========================================= */

        button {

            width: 100%;

            height: 46px;

            margin-top: 5px;

            border: none;

            border-radius: 9px;

            background:
                linear-gradient(
                    135deg,
                    #238b62,
                    #22a579
                );

            color: #ffffff;

            font-family: inherit;

            font-size: 13px;

            font-weight: 700;

            cursor: pointer;

            transition:
                transform 0.15s ease,
                opacity 0.15s ease,
                box-shadow 0.15s ease;

            box-shadow:
                0 7px 18px
                rgba(35, 139, 98, 0.18);
        }


        button:hover {

            opacity: 0.94;

            transform: translateY(-1px);

            box-shadow:
                0 9px 22px
                rgba(35, 139, 98, 0.22);
        }


        button:active {

            transform: translateY(0);
        }


        /* =========================================
           ERROR MESSAGE
           ========================================= */

        .error {

            margin-bottom: 20px;

            padding: 11px 12px;

            border-radius: 9px;

            background: #fff0f0;

            border: 1px solid #ffd6d6;

            color: #c43c3c;

            font-size: 12px;

            text-align: center;

            line-height: 1.4;
        }


        /* =========================================
           BACK LINK
           ========================================= */

        .back {

            display: block;

            margin-top: 20px;

            text-align: center;

            text-decoration: none;

            color: #718293;

            font-size: 12px;

            transition: color 0.2s ease;
        }


        .back:hover {

            color: #238b62;
        }


        /* =========================================
           FOOTER
           ========================================= */

        .footer-text {

            margin-top: 25px;

            padding-top: 18px;

            border-top: 1px solid #edf1f4;

            text-align: center;

            color: #a0aab3;

            font-size: 11px;
        }


        /* =========================================
           MOBILE
           ========================================= */

        @media (max-width: 480px) {

            body {

                padding: 20px;
            }

            .login-card {

                width: 100%;

                max-width: 390px;

                padding: 32px 25px 28px;

                border-radius: 17px;
            }

            h2 {

                font-size: 23px;
            }
        }

    </style>

</head>


<body>


<div class="login-card">


    <!-- =========================================
         ADMIN ICON
         ========================================= -->

    <div class="icon">
        🔐
    </div>


    <!-- =========================================
         TITLE
         ========================================= -->

    <h2>
        Admin Login
    </h2>


    <div class="subtitle">
        Login to manage your pharmacy system
    </div>


    <!-- =========================================
         ERROR
         ========================================= -->

    <%
        String error =
                request.getParameter("error");

        if (error != null) {
    %>

        <div class="error">
            Invalid admin username or password.
        </div>

    <%
        }
    %>


    <!-- =========================================
         LOGIN FORM
         ========================================= -->

    <form
        method="post"
        action="<%=request.getContextPath()%>/AdminLoginServlet">


        <div class="form-group">

            <label>
                Username
            </label>

            <input
                type="text"
                name="username"
                placeholder="Enter admin username"
                autocomplete="username"
                required>

        </div>


        <div class="form-group">

            <label>
                Password
            </label>

            <input
                type="password"
                name="password"
                placeholder="Enter admin password"
                autocomplete="current-password"
                required>

        </div>


        <button type="submit">
            Login
        </button>


    </form>


    <!-- =========================================
         BACK TO DASHBOARD
         ========================================= -->

    <a
        href="<%=request.getContextPath()%>/DashboardServlet"
        class="back">

        ← Back to Dashboard

    </a>


    <!-- =========================================
         FOOTER
         ========================================= -->

    <div class="footer-text">

        PharmaCare · Pharmacy Management System

    </div>


</div>


</body>

</html>