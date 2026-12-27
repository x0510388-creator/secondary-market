<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>校园二手交易平台</title>
    <style>
        body { font-family: "Microsoft YaHei", sans-serif; background: #f2f4f7; margin: 0; }
        .top { background: #2f5597; color: #fff; padding: 14px 30px; }
        .top a { color: #fff; margin-left: 18px; }
        .wrap { max-width: 1100px; margin: 20px auto; }
        h3 { color: #2f5597; border-left: 4px solid #2f5597; padding-left: 10px; }
        .grid { display: flex; flex-wrap: wrap; gap: 16px; }
        .card { width: 200px; background: #fff; border-radius: 8px; overflow: hidden; box-shadow: 0 1px 6px rgba(0,0,0,.1); }
        .card img { width: 100%; height: 120px; object-fit: cover; background: #ddd; }
        .card .info { padding: 10px; }
        .price { color: #c0392b; font-weight: bold; }
        .cat a { margin-right: 12px; color: #2f5597; }
    </style>
</head>
<body>
<div class="top">
    <strong>校园二手交易平台</strong>
    <a href="${pageContext.request.contextPath}/product/index">首页</a>
    <a href="${pageContext.request.contextPath}/product/publish">发布商品</a>
    <a href="${pageContext.request.contextPath}/product/adminList">商品管理</a>
    <a href="${pageContext.request.contextPath}/user/list">用户管理</a>
    <a href="${pageContext.request.contextPath}/user/toLogin">登录</a>
</div>
<div class="wrap">
    <div class="cat">
        <h3>商品分类</h3>
        <c:forEach var="c" items="${categories}">
            <a href="${pageContext.request.contextPath}/product/list?categoryId=${c.categoryId}">${c.name}</a>
        </c:forEach>
    </div>

    <h3>热门商品</h3>
    <div class="grid">
        <c:forEach var="p" items="${hotList}">
            <div class="card">
                <img src="${p.coverImage}" alt="">
                <div class="info">
                    <div>${p.title}</div>
                    <div class="price">¥${p.price}</div>
                    <div>成色：${p.conditionLevel}</div>
                    <div><a href="${pageContext.request.contextPath}/product/detail/${p.productId}">查看详情</a></div>
                </div>
            </div>
        </c:forEach>
    </div>

    <h3>最新商品</h3>
    <div class="grid">
        <c:forEach var="p" items="${latestList}">
            <div class="card">
                <img src="${p.coverImage}" alt="">
                <div class="info">
                    <div>${p.title}</div>
                    <div class="price">¥${p.price}</div>
                    <div>成色：${p.conditionLevel}</div>
                    <div><a href="${pageContext.request.contextPath}/product/detail/${p.productId}">查看详情</a></div>
                </div>
            </div>
        </c:forEach>
    </div>
</div>
</body>
</html>
