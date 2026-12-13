
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %><!DOCTYPE html>
<html lang="zh-CN">
<head>

  <title>后台管理系统</title>
  <style>
    /* ==== 用户提供的基础样式（完整保留）==== */
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
      font-family: "Microsoft Yahei", sans-serif;
    }
    body {
      background-color: #f5f5f5;
      display: flex;
      flex-direction: column;
      min-height: 100vh;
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

    /* 主体：一个大表格，占满剩余高度，居中显示欢迎语 */
    /*.main-content {*/
    /*  !*position: absolute;*!*/
    /*  top: 44px;          !* 导航栏高度 *!*/
    /*  left: 0;*/
    /*  right: 0;*/
    /*  bottom: 0;*/
    /*  padding: 30px;*/
    /*  background-color: #f5f5f5;*/
    /*}*/
    .main-content {
      padding: 30px;
      background-color: #f5f5f5;
      min-height: calc(100vh - 44px - 80px); /* 视口高度减去导航栏和大概的footer高度，避免表格过小 */
      display: flex;
      align-items: center;
      justify-content: center;
    }
    /* 大表格占满整个容器 */
    .big-table {
      width: 100%;
      height: 100%;
      border-collapse: collapse;
      background-color: #ffffff;
      border: 1px solid #ddd;
      box-shadow: 0 2px 8px rgba(0,0,0,0.05);
    }
    .big-table td {
      text-align: center;
      vertical-align: middle;
      font-size: 32px;
      font-weight: 500;
      color: #333;
    }
    /* 响应式微调 */
    @media (max-width: 640px) {
      .top-nav {
        padding: 0 16px 0 16px;
      }
      .nav-left {
        font-size: 16px;
      }
      .nav-right a {
        margin: 0 8px;
        font-size: 12px;
      }
      .big-table td {
        font-size: 22px;
      }
    }
  </style>
</head>
<body>

<!-- 顶部导航栏：左侧“后台管理系统”，右侧保留原链接 -->
<%--<div class="top-nav">--%>
<%--  <div class="nav-left">后台管理系统</div>--%>
<%--  <a href="${pageContext.request.contextPath}/pages/manager/book_manager.jsp">图书管理</a>--%>
<%--  <a href="#">订单管理</a>--%>
<%--  <a href="${pageContext.request.contextPath}/index.jsp">返回书城</a>--%>
<%--</div>--%>
<%@include file="/pages/common/manager_menu.jsp"%>

<!-- 主体：一个大表格，居中显示欢迎语 -->
<div class="main-content">
  <table class="big-table">
    <tr>
      <td>欢迎进入后台管理系统</td>
    </tr>
  </table>
</div>
<%@include file="/pages/common/foot.jsp" %>
</body>
</html>
