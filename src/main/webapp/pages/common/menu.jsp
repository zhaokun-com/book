<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
  <style>
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
      font-family: "Microsoft Yahei", sans-serif;
    }
    body {
      background-color: #f5f5f5;
    }
    /* 顶部导航 淘宝橙风格 */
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
  </style>
<!-- 顶部导航 -->
<div class="top-nav">
  <span>欢迎 ${sessionScope.user.username} 光临本书城</span>
  <a href="/book/pages/user/register.jsp">我的订单</a>
  <a href="${pageContext.request.contextPath}/userServlet?action=logOut">注销</a>
  <a href="${pageContext.request.contextPath}">返回</a>
</div>


