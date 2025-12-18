<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<html>
<head>
    <title>Employee Dashboard</title>

    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">

    <style>
        body {
            background-color: #f1f8f4;
        }
        .card {
            margin-top: 50px;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }
        h3 {
            color: #2e7d32;
            text-align: center;
            margin-bottom: 20px;
        }
        .table thead {
            background-color: #4caf50;
            color: white;
        }
        .table tbody tr:nth-child(odd) {
            background-color: #e8f5e9;
        }
        .btn-green {
            background-color: #4caf50;
            color: white;
        }
        .btn-green:hover {
            background-color: #388e3c;
            color: white;
        }
    </style>
</head>

<body>
<div class="container">
    <div class="card">

        <h3>Employee Dashboard</h3>

        <!-- Export PDF -->
        <div class="mb-3 text-right">
            <a href="${pageContext.request.contextPath}/dashboard/export"
               class="btn btn-green">
                Export PDF
            </a>
        </div>

        <!-- Employee Table -->
        <table class="table table-bordered">
            <thead>
            <tr>
                <th>ID</th>
                <th>First Name</th>
                <th>Last Name</th>
                <th>Email</th>
                <th>Employee ID</th>
                <th>Department</th>
                <th>Phone Number</th>
            </tr>
            </thead>

            <tbody>
            <c:forEach items="${employees}" var="emp">
                <tr>
                    <td>${emp.id}</td>
                    <td>${emp.firstName}</td>
                    <td>${emp.lastName}</td>
                    <td>${emp.email}</td>
                    <td>${emp.employeeId}</td>
                    <td>${emp.department}</td>
                    <td>${emp.phoneNumber}</td>
                </tr>
            </c:forEach>
            </tbody>
        </table>

        <!-- Logout -->
        <div class="text-right">
            <a href="${pageContext.request.contextPath}/logout"
               class="btn btn-green">
                Logout
            </a>
        </div>

    </div>
</div>
</body>
</html>

