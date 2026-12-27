<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>用户管理 - 校园二手交易平台</title>
    <style>
        body { font-family: "Microsoft YaHei", sans-serif; background: #f2f4f7; margin: 0; }
        .top { background: #2f5597; color: #fff; padding: 14px 30px; }
        .top a { color: #fff; margin-left: 18px; }
        .wrap { max-width: 1000px; margin: 20px auto; }
        table { width: 100%; background: #fff; border-collapse: collapse; }
        th, td { padding: 10px; border-bottom: 1px solid #eee; }
        th { background: #2f5597; color: #fff; }
        a { color: #2f5597; margin-right: 10px; }
        .role0 { color: #2f5597; } .role1 { color: #8e44ad; }
        .ok { color: #27ae60; } .ban { color: #c0392b; }
    </style>
</head>
<body>
<div class="top">
    <strong>用户管理</strong>
    <a href="${pageContext.request.contextPath}/product/index">首页</a>
    <a href="${pageContext.request.contextPath}/product/adminList">商品管理</a>
</div>
<div class="wrap">
    <table>
        <tr><th>用户名</th><th>昵称</th><th>学号</th><th>联系方式</th><th>学院</th><th>角色</th><th>状态</th><th>操作</th></tr>
        <c:forEach var="u" items="${users}">
            <tr>
                <td>${u.username}</td>
                <td>${u.nickname}</td>
                <td>${u.studentNo}</td>
                <td>${u.phone}</td>
                <td>${u.college}</td>
                <td class="role${u.role}">${u.role == 1 ? '管理员' : '学生'}</td>
                <td class="${u.status == 1 ? 'ban' : 'ok'}">${u.status == 1 ? '已禁用' : '正常'}</td>
                <td>
                    <c:choose>
                        <c:when test="${u.status == 1}">
                            <a href="javascript:setStatus(${u.userId},0)">启用</a>
                        </c:when>
                        <c:otherwise>
                            <a href="javascript:setStatus(${u.userId},1)">禁用</a>
                        </c:otherwise>
                    </c:choose>
                </td>
            </tr>
        </c:forEach>
    </table>
</div>
<script>
    function setStatus(id, status) {
        var url = status === 1 ? '${pageContext.request.contextPath}/user/disable/' : '${pageContext.request.contextPath}/user/enable/';
        fetch(url + id, { method: 'POST' }).then(r => r.json()).then(() => location.reload());
    }
</script>
</body>
</html>
