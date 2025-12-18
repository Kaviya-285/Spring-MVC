<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Employee Portal</title>
    <style>
        html, body {
            height: 100%;
            margin: 0;
        }
        body {
            display: flex;
            justify-content: center;  /* horizontal center */
            align-items: center;      /* vertical center */
            font-family: Arial, sans-serif;
            background-color: #f2f2f2;
        }
        .container {
            text-align: center;
            padding: 30px;
            background-color: #fff;
            border-radius: 10px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }
        .btn {
            display: inline-block;
            padding: 12px 25px;
            font-size: 16px;
            text-decoration: none;
            color: #fff;
            background-color: #28a745; /* green */
            border-radius: 5px;
            margin-top: 20px;
        }
        .btn:hover {
            background-color: #218838; /* darker green on hover */
        }
    </style>
</head>
<body>

    <div class="container">
        <h1>Welcome to our Employee Portal</h1>
        <a href="login" class="btn">Login</a>
    </div>

</body>
</html>


