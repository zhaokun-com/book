<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<script type="text/javascript" src="${pageContext.request.contextPath}/jquery-4.0.0.js"></script>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
  <meta charset="UTF-8">
  <title>网上书城 - 购物车</title>
  <%@include file="/pages/common/stytle.jsp" %>
  <style>
    /* ===== 购物车底部汇总栏（新增） ===== */
    .cart-summary-bar {
      display: flex;
      align-items: center;
      justify-content: flex-end;
      gap: 30px;
      margin-top: 24px;
      padding: 16px 28px;
      background: linear-gradient(135deg, #fafcff 0%, #f0f4fe 100%);
      border-radius: 14px;
      border: 1px solid #e2eaf6;
      box-shadow: 0 2px 8px rgba(102, 126, 234, 0.08);
      flex-wrap: wrap;
    }

    .cart-summary-bar .info-item {
      display: flex;
      align-items: center;
      gap: 6px;
      font-size: 15px;
      color: #4a5568;
    }

    .cart-summary-bar .info-item .icon {
      font-size: 18px;
    }

    .cart-summary-bar .count-badge {
      color: #667eea;
      font-size: 18px;
      background: #eef2ff;
      padding: 0 12px;
      border-radius: 20px;
      line-height: 28px;
      font-weight: 700;
    }

    .cart-summary-bar .total-price {
      color: #e53e3e;
      font-size: 20px;
      font-weight: 700;
      letter-spacing: 0.5px;
    }

    .cart-summary-bar .btn-group {
      display: flex;
      gap: 12px;
      margin-left: 4px;
    }

    .cart-summary-bar .btn-clear {
      display: inline-block;
      padding: 8px 22px;
      border-radius: 30px;
      font-size: 14px;
      font-weight: 500;
      color: #e53e3e;
      background: #fff5f5;
      border: 1.5px solid #fed7d7;
      text-decoration: none;
      transition: all 0.25s ease;
      cursor: pointer;
    }

    .cart-summary-bar .btn-clear:hover {
      background: #fed7d7;
      border-color: #e53e3e;
    }

    .cart-summary-bar .btn-checkout {
      display: inline-block;
      padding: 8px 32px;
      border-radius: 30px;
      font-size: 14px;
      font-weight: 600;
      color: #fff;
      background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
      border: none;
      text-decoration: none;
      transition: all 0.3s ease;
      box-shadow: 0 4px 12px rgba(102, 126, 234, 0.35);
      cursor: pointer;
    }

    .cart-summary-bar .btn-checkout:hover {
      transform: translateY(-2px);
      box-shadow: 0 6px 20px rgba(102, 126, 234, 0.45);
    }
    /* ===== 原有顶部导航样式（完全保留） ===== */
    .top-nav {
      background-color: #f0f0f0;
      padding: 10px;
      overflow: hidden;
    }

    .left-title {
      float: left;
      margin: 0;
      font-size: 1.5rem;
      color: #000;
    }

    .top-nav a {
      float: right;
      margin-left: 15px;
      text-decoration: none;
      color: blue;
      font-size: 16px;
      line-height: 2rem;
    }

    .top-nav a:hover {
      text-decoration: underline;
    }

    /* ===== 原有分页/底部样式（完全保留） ===== */
    .pagination-bar {
      text-align: center;
      margin: 30px 0 20px;
      padding: 15px 0;
    }

    .pagination {
      display: inline-flex;
      gap: 8px;
      align-items: center;
      flex-wrap: wrap;
      justify-content: center;
    }

    .pagination a,
    .pagination span {
      display: inline-block;
      padding: 6px 14px;
      border-radius: 6px;
      background-color: #f5f5f5;
      color: #333;
      text-decoration: none;
      font-size: 14px;
      transition: all 0.2s ease;
    }

    .pagination a:hover {
      background-color: #667eea;
      color: white;
    }

    .pagination .current-page {
      background-color: #667eea;
      color: white;
      cursor: default;
    }

    .pagination .disabled {
      background-color: #e9ecef;
      color: #adb5bd;
      cursor: not-allowed;
    }

    .page-info {
      margin-top: 12px;
      font-size: 13px;
      color: #6c757d;
    }

    /* ============================================= */
    /* ===== 全新购物车表格样式（仅此部分新增） ===== */
    /* ============================================= */
    .cart-container {
      padding: 20px 0;
    }

    /* 表格外层卡片 */
    .cart-table-wrap {
      background: #ffffff;
      border-radius: 16px;
      box-shadow: 0 4px 20px rgba(0, 0, 0, 0.06);
      overflow: hidden;
      border: 1px solid #f0f2f5;
    }

    .cart-table {
      width: 100%;
      border-collapse: collapse;
      font-size: 15px;
      font-family: 'Segoe UI', 'PingFang SC', Roboto, sans-serif;
    }

    /* 表头 - 渐变精致 */
    .cart-table thead {
      background: linear-gradient(135deg, #f6f9fc 0%, #e9edf4 100%);
      border-bottom: 2px solid #dce2ec;
    }

    .cart-table th {
      padding: 18px 20px;
      text-align: left;
      font-weight: 600;
      color: #2d3748;
      letter-spacing: 0.5px;
      font-size: 14px;
      text-transform: uppercase;
    }

    .cart-table th:last-child {
      text-align: center;
    }

    /* 表格行 */
    .cart-table td {
      padding: 18px 20px;
      border-bottom: 1px solid #edf2f7;
      vertical-align: middle;
      color: #2d3748;
    }

    .cart-table tbody tr {
      transition: background 0.2s ease;
    }

    .cart-table tbody tr:hover {
      background-color: #f8faff;
    }

    .cart-table tbody tr:last-child td {
      border-bottom: none;
    }

    /* 各列样式 */
    .cart-table .col-name {
      font-weight: 500;
      color: #1a202c;
      font-size: 16px;
    }

    .cart-table .col-count {
      text-align: center;
      font-weight: 600;
      color: #2d3748;
      font-size: 16px;
    }

    .cart-table .col-price {
      font-weight: 600;
      color: #e53e3e;
      font-size: 16px;
    }

    .cart-table .col-subtotal {
      font-weight: 700;
      color: #7c3aed;
      font-size: 17px;
    }

    .cart-table .col-actions {
      text-align: center;
    }

    /* 删除按钮 - 圆润图标 */
    .btn-remove {
      background: transparent;
      border: none;
      color: #a0aec0;
      font-size: 20px;
      cursor: pointer;
      padding: 4px 12px;
      border-radius: 30px;
      transition: all 0.25s ease;
      line-height: 1;
    }

    .btn-remove:hover {
      color: #e53e3e;
      background: #fff5f5;
      transform: scale(1.1);
    }

    .btn-remove:active {
      transform: scale(0.92);
    }

    /* 数量显示 - 增加圆角背景 */
    .count-badge {
      display: inline-block;
      min-width: 36px;
      padding: 2px 10px;
      background: #f1f4f9;
      border-radius: 30px;
      font-weight: 600;
      font-size: 15px;
      color: #2d3748;
    }

    /* 空购物车提示（美化） */
    .empty-cart-box {
      text-align: center;
      padding: 70px 20px;
      background: #fff;
      border-radius: 16px;
      box-shadow: 0 2px 12px rgba(0, 0, 0, 0.04);
    }

    .empty-cart-box .big-emoji {
      font-size: 64px;
      display: block;
      margin-bottom: 18px;
    }

    .empty-cart-box h3 {
      font-size: 22px;
      color: #2d3748;
      margin-bottom: 6px;
    }

    .empty-cart-box p {
      color: #a0aec0;
      font-size: 16px;
    }

    /* 响应式 */
    @media (max-width: 768px) {
      .cart-table th,
      .cart-table td {
        padding: 12px 12px;
        font-size: 14px;
      }

      .cart-table .col-name {
        font-size: 14px;
      }

      .cart-table .col-price,
      .cart-table .col-subtotal {
        font-size: 14px;
      }
    }
  </style>
  <script type="text/javascript">
    $(function(){
      $("button.btn-remove").click(function () {
        var id= $(this).attr("data-id");
        if( confirm("你确定要删除【"+$(this).parent().parent().find("td:first").text()+"]吗?")){
          location.href="${pageContext.request.contextPath}/cartServlet?action=deleteItem&id="+id;
        }
      })
      $("input.updateCount").change(function () {
        var count = this.value;
        var id = $(this).attr("bookid");
        if(confirm("你要修改【"+$(this).parent().parent().parent().find("td:first").text()+"】的值为："+count)){
            location.href="${pageContext.request.contextPath}/cartServlet?action=updateCount&id="+id+"&count="+count;
        }else{
          this.value=this.defaultValue;
        }
      })
    })
  </script>

</head>
<body>

<!-- ===== 顶部导航（原样不动） ===== -->
<div class="top-nav">
  <h1 class="left-title">海量图书平台</h1>
  <c:if test="${empty sessionScope.user}">
    <a href="${pageContext.request.contextPath}/pages/user/register.jsp">注册</a>
    <a href="/book/pages/user/login.jsp">登录</a>
  </c:if>
  <c:if test="${not empty sessionScope.user}">
    <a>欢迎 ${sessionScope.user.username} 光临本网站</a>
  </c:if>
  <a href="${pageContext.request.contextPath}">返回</a>
  <a href="${pageContext.request.contextPath}/pages/manager/manager.jsp">后台管理</a>
</div>

<!-- ===== 购物车表格区域（仅此部分重写） ===== -->
<div class="cart-container">
  <c:choose>
    <c:when test="${empty sessionScope.cart or empty sessionScope.cart.items}">
      <div class="empty-cart-box">
        <span class="big-emoji">🛒</span>
        <h3>购物车是空的</h3>
        <p>快去挑选几本喜欢的图书吧！</p>
      </div>
    </c:when>
    <c:otherwise>
      <div class="cart-table-wrap">
        <table class="cart-table">
          <thead>
          <tr>
            <th>商品名称</th>
            <th style="text-align:center;">数量</th>
            <th style="text-align:right;">单价</th>
            <th style="text-align:right;">小计</th>
            <th style="text-align:center;">操作</th>
          </tr>
          </thead>
          <tbody>
          <c:forEach items="${sessionScope.page.items}" var="item">
            <tr>
              <td class="col-name">${item.name}</td>
              <td class="col-count">
                <span class="count-badge">
                  <input bookid="${item.id}" type="text" class="updateCount" value="${item.count}" style="width: 50px">
                </span>
              </td>
              <td class="col-price" style="text-align:right;">
                ¥ <fmt:formatNumber value="${item.price}" pattern="#0.00"/>
              </td>
              <td class="col-subtotal" style="text-align:right;">
                ¥ <fmt:formatNumber value="${item.totalPrice}" pattern="#0.00"/>
              </td>
              <td class="col-actions">
                <button class="btn-remove" data-id="${item.id}" title="移除商品">删除</button>
              </td>
            </tr>
          </c:forEach>
          </tbody>
        </table>
      </div>
      <!-- 可在此处添加购物车总价等信息，但您未要求，故省略 -->
    </c:otherwise>
  </c:choose>
</div>
<c:if test="${not empty sessionScope.cart.items}">
  <div class="cart-summary-bar">
    <!-- 总件数 -->
    <span class="info-item">
      <span class="icon">📦</span>
      购物车共有
      <strong class="count-badge">${sessionScope.cart.totalCount}</strong>
      件商品
    </span>

    <!-- 总金额 -->
    <span class="info-item">
      <span class="icon">💰</span>
      总金额
      <strong class="total-price">
        ¥ <fmt:formatNumber value="${sessionScope.cart.totalPrice}" pattern="#0.00"/>
      </strong>
    </span>

    <!-- 操作按钮组 -->
    <div class="btn-group">
      <a class="btn-clear"
         href="${pageContext.request.contextPath}/cartServlet?action=clear"
         onclick="return confirm('确定要清空购物车吗？')">🗑 清空</a>
      <a class="btn-checkout"
         href="${pageContext.request.contextPath}/orderServlet?action=createOrder">去结账 →</a>
    </div>
  </div>
</c:if>
<!-- ===== 底部：分页和页脚（原样不动） ===== -->
<%@include file="/pages/common/page_cart.jsp" %>
<script type="text/javascript">
  $(function () {
    $("#cartPage_btn").click(function () {
      var val = $("#cartPn_input").val();
      if (val<1){
        val=1;
      }
      if(val>${sessionScope.page.pageTotal}){
        val=${sessionScope.page.pageTotal};
      }
      location.href="${pageContext.request.contextPath}/cartServlet?action=page&pageNo="+val;
    })
  })
</script>
<%@include file="/pages/common/foot.jsp" %>

</body>
</html>
