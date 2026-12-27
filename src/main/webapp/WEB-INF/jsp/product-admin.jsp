<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>商品管理 - 校园二手交易平台</title>
    <style>
        body { font-family: "Microsoft YaHei", sans-serif; background: #f2f4f7; margin: 0; }
        .top { background: #2f5597; color: #fff; padding: 14px 30px; }
        .top a { color: #fff; margin-left: 18px; }
        .wrap { max-width: 1100px; margin: 20px auto; }
        table { width: 100%; background: #fff; border-collapse: collapse; }
        th, td { padding: 10px; border-bottom: 1px solid #eee; }
        th { background: #2f5597; color: #fff; }
        a { color: #2f5597; margin-right: 10px; }
        .st0 { color: #e67e22; } .st1 { color: #27ae60; } .st2 { color: #c0392b; }
    </style>
</head>
<body>
<div class="top">
    <strong>商品管理</strong>
    <a href="${pageContext.request.contextPath}/product/index">首页</a>
    <a href="${pageContext.request.contextPath}/user/list">用户管理</a>
</div>
<div class="wrap">
    <table>
        <tr><th>标题</th><th>卖家</th><th>价格</th><th>成色</th><th>状态</th><th>发布时间</th><th>操作</th></tr>
        <c:forEach var="p" items="${products}">
            <tr>
                <td>${p.title}</td>
                <td>${p.sellerId}</td>
                <td>¥${p.price}</td>
                <td>${p.conditionLevel}</td>
                <td class="st${p.status}">
                    <c:choose>
                        <c:when test="${p.status==0}">待审核</c:when>
                        <c:when test="${p.status==1}">在售</c:when>
                        <c:when test="${p.status==2}">已驳回</c:when>
                        <c:when test="${p.status==3}">已下架</c:when>
                        <c:otherwise>违规下架</c:otherwise>
                    </c:choose>
                </td>
                <td>${p.publishTime}</td>
                <td>
                    <a href="${pageContext.request.contextPath}/product/edit/${p.productId}">修改</a>
                    <a href="javascript:audit(${p.productId},1)">审核通过</a>
                    <a href="javascript:audit(${p.productId},2)">驳回</a>
                    <a href="javascript:del(${p.productId})">删除</a>
                </td>
            </tr>
        </c:forEach>
    </table>
</div>
<script>
    function audit(id, status) {
        fetch('${pageContext.request.contextPath}/product/audit/' + id + '?status=' + status, { method: 'POST' })
            .then(r => r.json()).then(() => location.reload());
    }
    function del(id) {
        if (confirm('确认删除该商品？')) {
            fetch('${pageContext.request.contextPath}/product/delete/' + id, { method: 'POST' })
                .then(r => r.json()).then(() => location.reload());
        }
    }
</script>
</body>
</html>
