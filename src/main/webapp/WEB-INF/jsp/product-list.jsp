<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>商品查询 - 校园二手交易平台</title>
    <style>
        body { font-family: "Microsoft YaHei", sans-serif; background: #f2f4f7; margin: 0; }
        .top { background: #2f5597; color: #fff; padding: 14px 30px; }
        .top a { color: #fff; margin-left: 18px; }
        .wrap { max-width: 1000px; margin: 20px auto; }
        table { width: 100%; background: #fff; border-collapse: collapse; }
        th, td { padding: 10px; border-bottom: 1px solid #eee; }
        th { background: #2f5597; color: #fff; }
        .search { margin: 16px 0; }
        input, select { padding: 8px; }
        button { padding: 8px 16px; background: #2f5597; color: #fff; border: none; border-radius: 4px; }
        .price { color: #c0392b; font-weight: bold; }
    </style>
</head>
<body>
<div class="top">
    <strong>校园二手交易平台</strong>
    <a href="${pageContext.request.contextPath}/product/index">首页</a>
    <a href="${pageContext.request.contextPath}/product/publish">发布商品</a>
</div>
<div class="wrap">
    <div class="search">
        <form action="${pageContext.request.contextPath}/product/list" method="get">
            <input type="text" name="keyword" value="${keyword}" placeholder="输入标题/描述关键词">
            <select name="categoryId">
                <option value="">全部分类</option>
                <c:forEach var="c" items="${categories}">
                    <option value="${c.categoryId}">${c.name}</option>
                </c:forEach>
            </select>
            <button type="submit">查询</button>
        </form>
    </div>
    <table>
        <tr><th>标题</th><th>分类</th><th>价格</th><th>成色</th><th>地点</th><th>发布时间</th><th>操作</th></tr>
        <c:forEach var="p" items="${products}">
            <tr>
                <td>${p.title}</td>
                <td>${p.categoryId}</td>
                <td class="price">¥${p.price}</td>
                <td>${p.conditionLevel}</td>
                <td>${p.location}</td>
                <td>${p.publishTime}</td>
                <td><a href="${pageContext.request.contextPath}/product/detail/${p.productId}">详情</a></td>
            </tr>
        </c:forEach>
    </table>
</div>
</body>
</html>
