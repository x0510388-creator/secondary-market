<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>发布商品 - 校园二手交易平台</title>
    <style>
        body { font-family: "Microsoft YaHei", sans-serif; background: #f2f4f7; margin: 0; }
        .box { max-width: 560px; margin: 40px auto; background: #fff; padding: 28px; border-radius: 8px; }
        h2 { color: #2f5597; }
        .item { margin: 14px 0; }
        label { display: block; margin-bottom: 6px; }
        input, select, textarea { width: 100%; padding: 8px; box-sizing: border-box; border: 1px solid #ccc; border-radius: 4px; }
        button { padding: 10px 20px; background: #2f5597; color: #fff; border: none; border-radius: 4px; }
        .err { color: #c0392b; }
    </style>
</head>
<body>
<div class="box">
    <h2>发布二手商品</h2>
    <p class="err" id="err"></p>
    <form id="pubForm">
        <div class="item"><label>标题</label><input name="title" required></div>
        <div class="item">
            <label>分类</label>
            <select name="categoryId" required>
                <c:forEach var="c" items="${categories}">
                    <option value="${c.categoryId}">${c.name}</option>
                </c:forEach>
            </select>
        </div>
        <div class="item"><label>价格(元)</label><input name="price" type="number" step="0.01" required></div>
        <div class="item"><label>原价(元)</label><input name="originalPrice" type="number" step="0.01"></div>
        <div class="item">
            <label>成色</label>
            <select name="conditionLevel">
                <option>全新</option><option>九成新</option><option>八成新</option><option>有使用痕迹</option>
            </select>
        </div>
        <div class="item"><label>封面图片地址</label><input name="coverImage"></div>
        <div class="item"><label>交易地点</label><input name="location"></div>
        <div class="item"><label>商品描述</label><textarea name="description"></textarea></div>
        <button type="submit">提交发布</button>
    </form>
</div>
<script>
    document.getElementById('pubForm').onsubmit = function (e) {
        e.preventDefault();
        var form = new FormData(this);
        fetch('${pageContext.request.contextPath}/product/publish', { method: 'POST', body: form })
            .then(r => r.json())
            .then(res => {
                if (res.code === 200) {
                    location.href = '${pageContext.request.contextPath}/product/index';
                } else {
                    document.getElementById('err').innerText = res.msg;
                }
            });
    };
</script>
</body>
</html>
