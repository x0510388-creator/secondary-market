<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>商品详情 - 校园二手交易平台</title>
    <style>
        body { font-family: "Microsoft YaHei", sans-serif; background: #f2f4f7; margin: 0; }
        .top { background: #2f5597; color: #fff; padding: 14px 30px; }
        .top a { color: #fff; margin-left: 18px; }
        .wrap { max-width: 900px; margin: 20px auto; background: #fff; padding: 24px; border-radius: 8px; }
        .price { color: #c0392b; font-size: 22px; font-weight: bold; }
        .row { margin: 12px 0; }
        img.cover { width: 260px; height: 180px; object-fit: cover; background: #ddd; }
        textarea { width: 100%; height: 70px; }
        button { padding: 8px 16px; background: #2f5597; color: #fff; border: none; border-radius: 4px; }
        ul.msg { list-style: none; padding: 0; }
        ul.msg li { border-bottom: 1px solid #eee; padding: 8px 0; }
    </style>
</head>
<body>
<div class="top">
    <strong>校园二手交易平台</strong>
    <a href="${pageContext.request.contextPath}/product/index">首页</a>
    <a href="${pageContext.request.contextPath}/product/list">返回列表</a>
</div>
<div class="wrap">
    <h2>${product.title}</h2>
    <img class="cover" src="${product.coverImage}" alt="商品图">
    <div class="row price">¥${product.price}　原价 ¥${product.originalPrice}</div>
    <div class="row">成色：${product.conditionLevel}</div>
    <div class="row">交易地点：${product.location}</div>
    <div class="row">发布时间：${product.publishTime}</div>
    <div class="row">商品描述：${product.description}</div>

    <h3>留言咨询</h3>
    <ul class="msg" id="msgList"></ul>
    <form id="msgForm">
        <input type="hidden" name="productId" value="${product.productId}">
        <textarea name="content" placeholder="写下你的咨询留言"></textarea>
        <button type="submit">发布留言</button>
    </form>
</div>
<script>
    var pid = ${product.productId};
    function loadMsg() {
        fetch('${pageContext.request.contextPath}/extend/message/list/' + pid)
            .then(r => r.json())
            .then(res => {
                var box = document.getElementById('msgList');
                box.innerHTML = '';
                (res.data || []).forEach(function (m) {
                    var li = document.createElement('li');
                    li.innerText = m.content + '（' + m.createTime + '）';
                    box.appendChild(li);
                });
            });
    }
    loadMsg();
    document.getElementById('msgForm').onsubmit = function (e) {
        e.preventDefault();
        var form = new FormData(this);
        fetch('${pageContext.request.contextPath}/extend/message/post', { method: 'POST', body: form })
            .then(r => r.json())
            .then(res => { if (res.code === 200) loadMsg(); });
    };
</script>
</body>
</html>
