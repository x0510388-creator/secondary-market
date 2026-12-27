<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>登录 - 校园二手交易平台</title>
    <style>
        body { font-family: "Microsoft YaHei", sans-serif; background: #f2f4f7; margin: 0; }
        .box { width: 340px; margin: 120px auto; background: #fff; padding: 30px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,.1); }
        h2 { text-align: center; color: #2f5597; }
        .item { margin: 16px 0; }
        label { display: block; margin-bottom: 6px; }
        input { width: 100%; padding: 8px; box-sizing: border-box; border: 1px solid #ccc; border-radius: 4px; }
        button { width: 100%; padding: 10px; background: #2f5597; color: #fff; border: none; border-radius: 4px; cursor: pointer; }
        .err { color: #c0392b; text-align: center; }
        .link { text-align: center; margin-top: 12px; }
        a { color: #2f5597; }
    </style>
</head>
<body>
<div class="box">
    <h2>校园二手交易平台</h2>
    <c:if test="${not empty error}"><p class="err">${error}</p></c:if>
    <form action="${pageContext.request.contextPath}/user/login" method="post">
        <div class="item">
            <label>用户名</label>
            <input type="text" name="username" required>
        </div>
        <div class="item">
            <label>密码</label>
            <input type="password" name="password" required>
        </div>
        <button type="submit">登录</button>
    </form>
    <div class="link">还没有账号？<a href="${pageContext.request.contextPath}/user/toRegister">立即注册</a></div>
</div>
</body>
</html>
