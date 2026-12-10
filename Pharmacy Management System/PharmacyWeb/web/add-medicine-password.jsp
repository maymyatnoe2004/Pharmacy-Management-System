<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <title>Add Medicine Password</title>

    <style>

        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            min-height: 100vh;

            font-family: Arial, sans-serif;

            background: #eef7f5;

            display: flex;
            justify-content: center;
            align-items: center;
        }

        .password-card {

            width: 400px;

            background: white;

            padding: 35px;

            border-radius: 16px;

            box-shadow:
                0 10px 30px rgba(0,0,0,0.10);

            text-align: center;
        }

        .icon {

            width: 70px;
            height: 70px;

            margin: 0 auto 20px;

            border-radius: 50%;

            background: #e7f5ef;

            display: flex;

            align-items: center;
            justify-content: center;

            font-size: 32px;
        }

        h2 {

            margin-bottom: 10px;

            color: #243b36;
        }

        .description {

            color: #777;

            font-size: 14px;

            margin-bottom: 25px;
        }

        .input-box {

            width: 100%;

            padding: 13px;

            border: 1px solid #d6dedb;

            border-radius: 8px;

            font-size: 15px;

            outline: none;
        }

        .input-box:focus {

            border-color: #36a477;
        }

        .btn {

            width: 100%;

            margin-top: 18px;

            padding: 13px;

            border: none;

            border-radius: 8px;

            background: #36a477;

            color: white;

            font-size: 15px;

            font-weight: bold;

            cursor: pointer;
        }

        .btn:hover {

            background: #2c8c66;
        }

        .back-btn {

            display: block;

            margin-top: 15px;

            text-decoration: none;

            color: #666;

            font-size: 14px;
        }

        .error {

            background: #fdeaea;

            color: #c0392b;

            padding: 10px;

            border-radius: 7px;

            margin-bottom: 15px;

            font-size: 14px;
        }

    </style>

</head>

<body>

<div class="password-card">

    <div class="icon">
        🔐
    </div>

    <h2>Add Medicine</h2>

    <div class="description">
        Enter the authorized password to add a new medicine.
    </div>

    <%
        String error =
                (String) request.getAttribute("error");

        if (error != null) {
    %>

        <div class="error">
            <%= error %>
        </div>

    <%
        }
    %>

    <form
        action="<%= request.getContextPath() %>/AddMedicinePasswordServlet"
        method="post">

        <input
            type="password"
            name="password"
            class="input-box"
            placeholder="Enter password"
            required
            autofocus
        >

        <button
            type="submit"
            class="btn">

            Continue

        </button>

    </form>

    <a
        href="<%= request.getContextPath() %>/DashboardServlet"
        class="back-btn">

        ← Back to Dashboard

    </a>

</div>

</body>

</html>