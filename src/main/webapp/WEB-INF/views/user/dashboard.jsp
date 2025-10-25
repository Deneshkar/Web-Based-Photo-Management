<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Dashboard</title>
    <style> body { font-family: Arial, sans-serif; padding: 24px; } a { color: #0073e6; } .card { border:1px solid #eee; padding:16px; border-radius:8px;} </style>
</head>
<body>
    <h2>Welcome, <c:out value="${user.name}"/></h2>
    <div class="card">
        <p>Email: <c:out value="${user.email}"/></p>
        <p>Role: <c:out value="${user.role}"/></p>
        <p>Status: <c:out value="${user.status}"/></p>
    </div>
    <p><a href="<c:url value='/auth/logout'/>">Logout</a></p>
    <p><a href="<c:url value='/'/>">Home</a></p>
</body>
</html>


