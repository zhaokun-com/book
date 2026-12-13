<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
  <title>订单</title>
  <style>
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
    }

    html, body {
      height: 100%;
    }

    body {
      display: flex;
      flex-direction: column;
      text-align: center;
      font-family: "Microsoft YaHei", sans-serif;
    }

    /* 主内容区：自动撑开，把页脚推到最下面 */
    .main-content {
      flex: 1;
      display: flex;
      flex-direction: column;
      justify-content: center;
      align-items: center;
      padding-bottom: 60px; /* 与页脚保持距离 */
    }

    .order-number {
      font-size: 42px;
      font-weight: bold;
      color: #2c3e50;
      letter-spacing: 3px;
    }

    h1 {
      font-weight: 400;
      color: #555;
      font-size: 20px;
      margin-bottom: 10px;
    }

    /* 页脚固定在底部 */
    .footer {
      margin-top: auto;
    }
  </style>
</head>
<body>
<%@include file="/pages/common/menu.jsp"%>
<!-- 主内容 -->
<div class="main-content">
  <h1>你的订单号</h1>
  <div class="order-number">${sessionScope.orderId}</div>
</div>

<!-- 页脚 -->
<div class="footer">
  <%@include file="/pages/common/foot.jsp"%>
</div>

</body>
</html>
