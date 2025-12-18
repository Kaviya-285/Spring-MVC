<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Employee Portal</title>
    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: "Arial", sans-serif;
            background: #f3fff3;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        .login-container {
            background: #ffffff;
            width: 380px;
            padding: 30px 35px;
            border-radius: 12px;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            text-align: center;
        }

        .login-title {
            font-size: 26px;
            font-weight: bold;
            margin-bottom: 25px;
            color: #2c7a2c;
        }

        .input-box {
            width: 80%;
            padding: 14px;
            margin: 8px 0;
            border: 1px solid #b6d8b6;
            border-radius: 8px;
            font-size: 15px;
            text-align: center;
        }

        .checkbox-row {
            margin: 10px 0;
            font-size: 14px;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 5px;
        }

        .login-btn {
            width: 80%;
            padding: 14px;
            background: #2c9e2c;
            color: white;
            font-size: 16px;
            font-weight: bold;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            margin-top: 15px;
            transition: 0.2s;
        }

        .login-btn:hover {
            background: #258c25;
        }

        .error-msg {
            color: red;
            font-size: 14px;
            margin-top: 10px;
        }
    </style>
</head>
<body>

<div class="login-container">
    <div class="login-title">Employee Login</div>

    <form action="${pageContext.request.contextPath}/login" method="post" 
          style="display: flex; flex-direction: column; align-items: center; width: 100%;">
        <input type="text" name="email" placeholder="Email or Username" class="input-box" required>
        <input type="password" name="password" placeholder="Password" class="input-box" required>

        <div class="checkbox-row">
            <input type="checkbox" id="showPass" onclick="togglePass()">
            <label for="showPass">Show Password</label>
        </div>

        <button type="submit" class="login-btn">LOGIN</button>
    </form>

    <c:if test="${not empty error}">
        <div class="error-msg">${error}</div>
    </c:if>

    <!-- Register link -->
    <div class="register-text" style="margin-top: 15px; font-size: 14px;">
        Don't have an account? 
        <a href="${pageContext.request.contextPath}/register" class="signup-link">Register</a>
    </div>
</div>


<script>
    function togglePass() {
        const pwd = document.querySelector('input[name="password"]');
        pwd.type = pwd.type === "password" ? "text" : "password";
    }
</script>

</body>
</html>
