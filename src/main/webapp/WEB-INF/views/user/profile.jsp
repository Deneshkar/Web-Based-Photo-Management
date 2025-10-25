<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Profile</title>
    <style>
        body { font-family: Georgia, serif; background: #f5f3f0; color:#333; }
        .container{ max-width:900px; margin:40px auto; background:#fff; padding:24px; border-radius:12px; box-shadow:0 8px 24px rgba(0,0,0,.08);}
        h1{ font-weight:300; color:#8b7355; }
        .row{ display:flex; gap:20px; }
        .card{ flex:1; padding:16px; border:1px solid #eee; border-radius:10px; }
        .label{ color:#666; font-size:12px; text-transform:uppercase; letter-spacing:1px; }
        .value{ font-size:16px; margin:6px 0 12px; }
        .actions{ margin-top:16px; }
        a.btn{ display:inline-block; padding:10px 18px; border-radius:8px; text-decoration:none; margin-right:8px; }
        .primary{ background:#8b7355; color:#fff; }
        .danger{ background:#dc3545; color:#fff; }
        .link{ color:#8b7355; }
    </style>
</head>
<body>
<div class="container">
    <h1>My Profile</h1>
    <div class="row">
        <div class="card">
            <div class="label">Name</div>
            <div class="value"><c:out value="${user.name}"/></div>
            <div class="label">Email</div>
            <div class="value"><c:out value="${user.email}"/></div>
            <div class="label">Role</div>
            <div class="value"><c:out value="${user.role}"/></div>
            <div class="label">Status</div>
            <div class="value"><c:out value="${user.status}"/></div>
            <div class="actions">
                <a href="<c:url value='/user/profile/edit'/>" class="btn primary">Edit Profile</a>
                <form action="<c:url value='/user/profile/delete'/>" method="post" style="display:inline">
                    <button type="submit" class="btn danger" onclick="return confirm('Delete your account?');">Delete Account</button>
                </form>
                <a href="<c:url value='/'/>" class="btn link">Home</a>
            </div>
        </div>
    </div>
</div>
</body>
</html>