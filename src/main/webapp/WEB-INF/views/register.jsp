<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Employee Registration</title>

    <style>
        * {
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        body {
            margin: 0;
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            background-color: #f1fff3;
        }

        .register-card {
            width: 400px;
            background: #ffffff;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.1);
        }

        .register-card h2 {
            text-align: center;
            color: #2e7d32;
            margin-bottom: 5px;
        }

        .register-card p {
            text-align: center;
            color: #666;
            margin-bottom: 20px;
        }

        .form-group {
            margin-bottom: 12px;
        }

        .form-group input {
            width: 100%;
            padding: 12px;
            border: 1px solid #a5d6a7;
            border-radius: 8px;
            font-size: 14px;
        }

        .form-group input:focus {
            border-color: #2e7d32;
            outline: none;
        }

        .btn-register {
            width: 100%;
            padding: 12px;
            margin-top: 15px;
            border: none;
            border-radius: 8px;
            background-color: #2ea043;
            color: #fff;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
        }

        .btn-register:hover {
            background-color: #1b8a35;
        }
    </style>
</head>

<body>

<div class="register-card">
    <h2>Employee Register</h2>
    <p>Create your account</p>

    <form action="${pageContext.request.contextPath}/register" method="post">

        <div class="form-group">
            <input type="text" name="firstName" placeholder="First Name" required>
        </div>

        <div class="form-group">
            <input type="text" name="lastName" placeholder="Last Name" required>
        </div>

        <div class="form-group">
            <input type="text" name="employeeId" placeholder="Employee ID" required>
        </div>

        <div class="form-group">
            <input type="text" name="department" placeholder="Department" required>
        </div>

        <div class="form-group">
            <input type="tel" name="phoneNumber" placeholder="Phone Number" required>
        </div>

        <div class="form-group">
            <input type="email" name="email" placeholder="Email" required>
        </div>

        <div class="form-group">
            <input type="password" name="password" placeholder="Password" required>
        </div>

        <div class="form-group">
            <input type="password" name="confirmPassword" placeholder="Confirm Password" required>
        </div>

        <button type="submit" class="btn-register">REGISTER</button>
    </form>
</div>

</body>
</html>
