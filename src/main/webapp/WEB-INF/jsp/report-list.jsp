<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>举报处理 - 校园二手交易平台</title>
    <style>
        body { font-family: "Microsoft YaHei", sans-serif; background: #f2f4f7; margin: 0; }
        .top { background: #2f5597; color: #fff; padding: 14px 30px; }
        .top a { color: #fff; margin-left: 18px; }
        .wrap { max-width: 1000px; margin: 20px auto; }
        table { width: 100%; background: #fff; border-collapse: collapse; }
        th, td { padding: 10px; border-bottom: 1px solid #eee; }
        th { background: #2f5597; color: #fff; }
    </style>
</head>
<body>
<div class="top">
    <strong>举报处理</strong>
    <a href="${pageContext.request.contextPath}/product/index">首页</a>
</div>
<div class="wrap">
    <table>
        <tr><th>被举报类型</th><th>目标ID</th><th>原因类型</th><th>举报说明</th><th>状态</th><th>举报时间</th></tr>
        <c:forEach var="r" items="${reports}">
            <tr>
                <td>${r.targetType == 1 ? '商品' : '用户'}</td>
                <td>${r.targetId}</td>
                <td>${r.reasonType}</td>
                <td>${r.reason}</td>
                <td>${r.status == 0 ? '待处理' : (r.status == 1 ? '已驳回' : '成立')}</td>
                <td>${r.handleTime}</td>
            </tr>
        </c:forEach>
    </table>
</div>
</body>
</html>
