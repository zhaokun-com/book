<%--
  Created by IntelliJ IDEA.
  User: zhaokun
  Date: 2026/5/27
  Time: 20:12
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<style>
  .top-nav {
    height: 44px;
    background-color: #ff4400;
    display: flex;
    justify-content: flex-end;
    align-items: center;
    padding-right: 80px;
  }
  .top-nav a {
    color: white;
    text-decoration: none;
    margin: 0 14px;
    font-size: 14px;
  }
  .top-nav a:hover {
    color: #fff5e8;
  }
  /* 左侧文字样式 */
  .nav-left {
    font-size: 18px;
    font-weight: bold;
    color: white;
    letter-spacing: 1px;
  }
  /* 右侧链接容器，保持原有样式 */
  .nav-right a {
    color: white;
    text-decoration: none;
    margin: 0 14px;
    font-size: 14px;
  }
  .nav-right a:hover {
    color: #fff5e8;
  }
</style>
<div class="top-nav">
  <div class="nav-left">后台管理系统</div>
  <a href="${pageContext.request.contextPath}/manager/bookServlet?action=page" >图书管理</a>
  <a href="#">订单管理</a>
  <a href="${pageContext.request.contextPath}/index.jsp">返回书城</a>
</div>
