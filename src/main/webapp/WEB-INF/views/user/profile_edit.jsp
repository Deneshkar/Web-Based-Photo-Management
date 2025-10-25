<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Profile</title>
    <style>
        body { font-family: Georgia, serif; background: #f5f3f0; color:#333; }
        .container{ max-width:600px; margin:40px auto; background:#fff; padding:24px; border-radius:12px; box-shadow:0 8px 24px rgba(0,0,0,.08);}
        h1{ font-weight:300; color:#8b7355; margin-bottom:20px; }
        .form-group{ margin-bottom:16px; }
        label{ display:block; margin-bottom:6px; color:#666; font-weight:500; }
        input{ width:100%; padding:12px; border:1px solid #ddd; border-radius:8px; font-size:16px; }
        input:focus{ outline:none; border-color:#8b7355; }
        .btn{ display:inline-block; padding:12px 20px; border-radius:8px; text-decoration:none; margin-right:8px; cursor:pointer; border:none; font-size:16px; }
        .primary{ background:#8b7355; color:#fff; }
        .secondary{ background:#6c757d; color:#fff; }
        .actions{ margin-top:20px; }
    </style>
</head>
<body>
<div class="container">
    <h1>Edit Profile</h1>
    <form action="<c:url value='/user/profile/update'/>" method="post">
        <div class="form-group">
            <label for="name">Name</label>
            <input type="text" id="name" name="name" value="<c:out value='${user.name}'/>" required />
        </div>
        <div class="form-group">
            <label for="email">Email</label>
            <input type="email" id="email" name="email" value="<c:out value='${user.email}'/>" required />
        </div>
        <div class="actions">
            <button type="submit" class="btn primary">Update Profile</button>
            <a href="<c:url value='/user/profile'/>" class="btn secondary">Cancel</a>
        </div>
    </form>
</div>
</body>
</html>
