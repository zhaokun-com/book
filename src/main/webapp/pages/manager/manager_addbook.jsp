<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
  <meta charset="UTF-8">
  <title>后台管理 - 图书管理</title>
  <style>
    body { font-family: Arial, sans-serif; margin: 20px; }
    table { border-collapse: collapse; width: 100%; margin-bottom: 30px; }
    th, td { border: 1px solid #ddd; padding: 8px; text-align: left; }
    th { background-color: #f2f2f2; }
    .btn { padding: 4px 8px; margin: 0 2px; cursor: pointer; text-decoration: none; }
    .edit-btn { background-color: #4CAF50; color: white; border: none; }
    .delete-btn { background-color: #f44336; color: white; border: none; }
    .add-form { margin-top: 20px; border-top: 2px solid #ccc; padding-top: 20px; }
    .form-group { margin-bottom: 10px; }
    .form-group label { display: inline-block; width: 80px; }
    input[type="text"], input[type="number"] { width: 200px; padding: 4px; }
    .submit-btn { background-color: #008CBA; color: white; padding: 6px 12px; border: none; cursor: pointer; }
  </style>
</head>
<body>
<h1>图书管理后台</h1>
<p><a href="${pageContext.request.contextPath}/index.jsp">返回首页</a></p>


<div class="add-form">
  <h2>添加新书</h2>
  <form action="${pageContext.request.contextPath}/manager/bookServlet?action=add" method="post">
    <input type="hidden" name="pageNo" value="${param.pageNo}">
<%--    加入属性为hidden的输入框，前提是BaseServlet中的dopost方法已经设置了getParameter("action")获取了方法名，并进入了对应的方法。--%>
<%--    <input type="hidden" name="action" value="add">--%>
    <div class="form-group"><label>书名：</label><input type="text" name="name" required></div>
    <div class="form-group"><label>作者：</label><input type="text" name="author" required></div>
    <div class="form-group"><label>价格：</label><input type="number" name="prices" step="0.01" required></div>
    <div class="form-group"><label>销量：</label><input type="number" name="sales" step="0.01" required></div>
    <div class="form-group"><label>库存：</label><input type="number" name="stock" required></div>
    <div class="form-group"><input type="submit" value="提交上传" class="submit-btn"></div>
  </form>
</div>
<%@include file="/pages/common/foot.jsp"%>
</body>
</html>


