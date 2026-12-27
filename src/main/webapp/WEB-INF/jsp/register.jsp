<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>注册 - 校园二手交易平台</title>
    <style>
        body { font-family: "Microsoft YaHei", sans-serif; background: #f2f4f7; margin: 0; }
        .box { width: 360px; margin: 80px auto; background: #fff; padding: 30px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,.1); }
        h2 { text-align: center; color: #2f5597; }
        .item { margin: 14px 0; }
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
    <h2>用户注册</h2>
    <p class="err" id="err"></p>
    <form id="regForm">
        <div class="item"><label>用户名</label><input name="username" required></div>
        <div class="item"><label>密码</label><input type="password" name="password" required></div>
        <div class="item"><label>昵称</label><input name="nickname" required></div>
        <div class="item"><label>学号</label><input name="studentNo"></div>
        <div class="item"><label>联系方式(手机/邮箱)</label><input name="phone"></div>
        <div class="item"><label>学院</label><input name="college"></div>
        <button type="submit">注册</button>
    </form>
    <div class="link">已有账号？<a href="${pageContext.request.contextPath}/user/toLogin">返回登录</a></div>
</div>
<script>
    document.getElementById('regForm').onsubmit = function (e) {
        e.preventDefault();
        var form = new FormData(this);
        fetch('${pageContext.request.contextPath}/user/register', { method: 'POST', body: form })
            .then(r => r.json())
            .then(res => {
                if (res.code === 200) {
                    location.href = '${pageContext.request.contextPath}/user/toLogin';
                } else {
                    document.getElementById('err').innerText = res.msg;
                }
            });
    };
</script>
</body>
</html>
