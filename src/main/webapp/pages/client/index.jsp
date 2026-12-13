<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<script type="text/javascript" src="${pageContext.request.contextPath}/jquery-4.0.0.js"></script>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
  <meta charset="UTF-8">
  <title>网上书城 - 首页</title>
  <%@include file="/pages/common/stytle.jsp" %>
  <!-- 新增图书卡片样式（不影响原有布局） -->
  <style>
    /* ===== 购物车提示区域样式 ===== */
    .cart-tip-area {
      background: linear-gradient(135deg, #f8f9ff 0%, #f0f4ff 100%);
      padding: 14px 25px;
      margin: 16px 0 20px;
      border-radius: 12px;
      border: 1px solid #e2eaf6;
      box-shadow: 0 2px 8px rgba(102, 126, 234, 0.08);
      display: flex;
      align-items: center;
      justify-content: space-between;
      flex-wrap: wrap;
      gap: 12px;
    }

    .cart-tip-info {
      display: flex;
      align-items: center;
      gap: 16px;
      flex-wrap: wrap;
    }

    .cart-tip-empty {
      display: flex;
      align-items: center;
      gap: 16px;
      flex-wrap: wrap;
      width: 100%;
    }

    .cart-tip-icon {
      font-size: 22px;
      line-height: 1;
    }

    .cart-tip-text {
      font-size: 15px;
      color: #4a5568;
    }

    .cart-tip-text strong {
      color: #2d3748;
    }

    .cart-tip-count {
      color: #667eea;
      font-size: 18px;
      background: #eef2ff;
      padding: 0 14px;
      border-radius: 20px;
      line-height: 28px;
      font-weight: 700;
    }

    .cart-tip-price {
      color: #e53e3e;
      font-size: 18px;
      font-weight: 700;
    }

    .cart-tip-divider {
      color: #dce2ec;
      font-size: 18px;
      font-weight: 300;
    }

    .cart-tip-link {
      display: inline-block;
      padding: 6px 20px;
      background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
      color: #fff;
      border-radius: 25px;
      text-decoration: none;
      font-size: 14px;
      font-weight: 500;
      transition: all 0.3s ease;
      box-shadow: 0 2px 8px rgba(102, 126, 234, 0.25);
    }

    .cart-tip-link:hover {
      transform: translateY(-2px);
      box-shadow: 0 4px 16px rgba(102, 126, 234, 0.35);
      color: #fff;
      text-decoration: none;
    }

    /* 加入成功提示 */
    .cart-tip-success {
      background: linear-gradient(135deg, #f0fdf4 0%, #dcfce7 100%);
      padding: 12px 20px;
      margin: 16px 0 20px;
      border-radius: 12px;
      border: 1px solid #bbf7d0;
      display: flex;
      align-items: center;
      gap: 12px;
      box-shadow: 0 2px 8px rgba(34, 197, 94, 0.12);
      position: relative;
      animation: slideDown 0.5s ease;
    }

    .cart-tip-success .cart-tip-text {
      color: #166534;
    }

    .cart-tip-success .cart-tip-text strong {
      color: #14532d;
    }

    .cart-tip-close {
      position: absolute;
      right: 12px;
      top: 50%;
      transform: translateY(-50%);
      background: transparent;
      border: none;
      font-size: 18px;
      cursor: pointer;
      color: #86b392;
      padding: 4px 8px;
      border-radius: 50%;
      transition: all 0.2s ease;
    }

    .cart-tip-close:hover {
      background: rgba(0,0,0,0.05);
      color: #166534;
    }

    @keyframes slideDown {
      from {
        opacity: 0;
        transform: translateY(-15px);
      }
      to {
        opacity: 1;
        transform: translateY(0);
      }
    }

    /* 响应式 */
    @media (max-width: 768px) {
      .cart-tip-area {
        padding: 12px 16px;
      }
      .cart-tip-info {
        gap: 10px;
      }
      .cart-tip-text {
        font-size: 14px;
      }
      .cart-tip-link {
        padding: 5px 16px;
        font-size: 13px;
      }
    }
    /* 导航栏容器：必须使用 Flex 布局 */
    .book-actions {
      margin-top: 12px;          /* 与 meta 信息保持间距 */
      display: flex;
      justify-content: center;   /* 按钮居中 */
    }

    .add-cart-btn {
      width: 100%;               /* 与卡片宽度一致 */
      padding: 10px 0;
      background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
      color: #fff;
      border: none;
      border-radius: 25px;       /* 圆角 */
      font-size: 16px;
      font-weight: 500;
      cursor: pointer;
      transition: all 0.3s ease;
      box-shadow: 0 2px 6px rgba(102, 126, 234, 0.3);
      letter-spacing: 1px;
    }

    .add-cart-btn:hover {
      transform: translateY(-2px);
      box-shadow: 0 6px 16px rgba(102, 126, 234, 0.4);
      background: linear-gradient(135deg, #5a67d8 0%, #6b3fa0 100%);
    }

    .add-cart-btn:active {
      transform: scale(0.96);
      box-shadow: 0 2px 4px rgba(102, 126, 234, 0.2);
    }
    .top-nav {
      background-color: #f0f0f0;    /* 浅灰背景，确保能看到所有内容 */
      padding: 10px;
      overflow: hidden;             /* 清除浮动的另一种方式 */
    }

    .left-title {
      float: left;                  /* 标题浮动到左边 */
      margin: 0;
      font-size: 1.5rem;
      color: #000;                  /* 黑色，确保可见 */
    }

    .top-nav a {
      float: right;                 /* 所有链接浮动到右边 */
      margin-left: 15px;            /* 链接之间的右间距（因为浮动顺序反转） */
      text-decoration: none;
      color: blue;                  /* 蓝色链接，非常显眼 */
      font-size: 16px;
      line-height: 2rem;            /* 与标题垂直对齐 */
    }

    .top-nav a:hover {
      text-decoration: underline;
    }

    .book-container {
      display: grid;
      grid-template-columns: repeat(auto-fill, minmax(260px, 1fr));
      gap: 25px;
      padding: 20px 0;
    }

    .book-card {
      background: #fff;
      border-radius: 12px;
      overflow: hidden;
      box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
      transition: all 0.3s ease;
    }

    .book-card:hover {
      transform: translateY(-5px);
      box-shadow: 0 8px 20px rgba(0, 0, 0, 0.15);
    }

    .book-img {
      width: 100%;
      height: 200px;
      background: #f5f5f5;
      display: flex;
      align-items: center;
      justify-content: center;
      overflow: hidden;
    }

    .book-img img {
      width: 100%;
      height: 100%;
      object-fit: cover;
    }


    .img-placeholder {
      width: 100%;
      height: 100%;
      background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
      display: flex;
      align-items: center;
      justify-content: center;
      color: white;
      font-size: 48px;
    }

    .book-info-detail {
      padding: 15px;
    }

    .book-name {
      font-size: 18px;
      font-weight: bold;
      margin-bottom: 8px;
      white-space: nowrap;
      overflow: hidden;
      text-overflow: ellipsis;
    }

    .book-author {
      font-size: 14px;
      color: #666;
      margin-bottom: 12px;
    }

    .book-price {
      font-size: 22px;
      font-weight: bold;
      color: #e4393c;
      margin-bottom: 10px;
    }

    .book-meta {
      display: flex;
      justify-content: space-between;
      font-size: 13px;
      color: #555;
      border-top: 1px solid #eee;
      padding-top: 10px;
    }

    .hot-badge {
      position: absolute;
      top: 10px;
      right: 10px;
      background: #ff6b6b;
      color: white;
      font-size: 12px;
      padding: 4px 8px;
      border-radius: 20px;
      z-index: 2;
    }

    .book-card {
      position: relative;
    }

    /* 分页容器 */
    .pagination-bar {
      text-align: center;
      margin: 30px 0 20px;
      padding: 15px 0;
    }

    /* 分页按钮组 */
    .pagination {
      display: inline-flex;
      gap: 8px;
      align-items: center;
      flex-wrap: wrap;
      justify-content: center;
    }

    /* 普通链接样式 */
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

    /* 可点击链接 hover 效果 */
    .pagination a:hover {
      background-color: #667eea;
      color: white;
    }

    /* 当前页码样式（高亮） */
    .pagination .current-page {
      background-color: #667eea;
      color: white;
      cursor: default;
    }

    /* 禁用状态（首页/上一页/下一页/末页不可用时） */
    .pagination .disabled {
      background-color: #e9ecef;
      color: #adb5bd;
      cursor: not-allowed;
    }

    /* 统计信息样式 */
    .page-info {
      margin-top: 12px;
      font-size: 13px;
      color: #6c757d;
    }
    /* ========= 新增价格筛选模块样式 ========= */
    .price-filter {
      background: #f8f9fa;
      padding: 15px 20px;
      margin: 20px 0;
      border-radius: 12px;
      display: flex;
      align-items: center;
      gap: 15px;
      flex-wrap: wrap;
      box-shadow: 0 1px 4px rgba(0,0,0,0.05);
    }
    .price-filter label {
      font-weight: 500;
      color: #333;
    }
    .price-filter input {
      padding: 8px 12px;
      border: 1px solid #ddd;
      border-radius: 20px;
      width: 120px;
      font-size: 14px;
      transition: all 0.2s;
    }
    .price-filter input:focus {
      outline: none;
      border-color: #667eea;
      box-shadow: 0 0 0 2px rgba(102,126,234,0.2);
    }
    .price-filter .price-btn {
      background: #667eea;
      color: white;
      border: none;
      padding: 8px 20px;
      border-radius: 25px;
      cursor: pointer;
      font-weight: 500;
      transition: all 0.2s;
    }
    .price-filter .price-btn:hover {
      background: #5a67d8;
      transform: translateY(-1px);
    }
    .price-filter .clear-price {
      background: #e9ecef;
      color: #495057;
      border: none;
      padding: 8px 20px;
      border-radius: 25px;
      cursor: pointer;
      font-weight: 500;
      transition: all 0.2s;
      text-decoration: none;
      display: inline-block;
    }
    .price-filter .clear-price:hover {
      background: #dee2e6;
    }
    .price-filter .price-tip {
      font-size: 13px;
      color: #6c757d;
      margin-left: 10px;
    }


  </style>
<%--  按照价格筛选--%>
  <script type="text/javascript">
    $(function () {
      $("#btn").click(function () {
        var val = $("#pn_input").val();
        if (val < 1) val = 1;
        if (val > ${page.pageTotal}) val = ${page.pageTotal};
        var action = "${not empty param.minPrice or not empty param.maxPrice ? 'pageSearch' : 'page'}";
        var url = "${pageContext.request.contextPath}/client/clientServlet?action=" + action + "&pageNo=" + val;
        var minPrice = "${param.minPrice}";
        var maxPrice = "${param.maxPrice}";
        if (minPrice) url += "&minPrice=" + minPrice;
        if (maxPrice) url += "&maxPrice=" + maxPrice;
        location.href = url;
      });
    });
  </script>
  <script type="text/javascript">
    $(function () {
      $("#searchPriceBtn").click(function () {
        var minPrice = $("#priceMin").val();
        var maxPrice = $("#priceMax").val();
        if (minPrice < 0) {
          minPrice = 0;
        }
        location.href="${pageContext.request.contextPath}/client/clientServlet?action=pageSearch&minPrice="+minPrice+"&maxPrice="+maxPrice+"&pageNo="+1;
      })
    })
  </script>

<%--  加入购物车--%>
  <script type="text/javascript">
    $(function () {
      $("button.add-cart-btn").click(function () {
        var bookId=$(this).attr("bookId");
        <%--location.href="${pageContext.request.contextPath}/cartServlet?action=addItem&id="+bookId ;--%>
        <%--location.href="${pageContext.request.contextPath}/cartServlet?action=page";--%>

        $.getJSON("${pageContext.request.contextPath}/cartServlet","action=ajaxAddItem&id="+bookId,function (data) {
          $("#lastName").text(data.lastName+"已成功添加到购物车！");
          $("#totalCount").text("购物车有"+data.totalCount+"件商品");
          $("#totalPrice").text("共"+data.totalPrice+"元");
        })

      })
    })
  </script>
</head>
<body>
<!-- 顶部导航 -->
<%
  String basePath = request.getScheme() + "://" + request.getServerName() + ":" + request.getServerPort() + request.getContextPath();
%>

<div class="top-nav">
  <h1 class="logo">海量图书平台</h1>
  <c:if test="${empty sessionScope.user}">
    <a href="${pageContext.request.contextPath}/pages/user/register.jsp">注册</a>
    <a href="${pageContext.request.contextPath}/pages/user/login.jsp">登录</a>
  </c:if>
 <c:if test="${not empty sessionScope.user}">
   <a>欢迎 ${sessionScope.user.username} 光临本网站</a>
<%--   <a href="/userServlet?action=logOut">注销</a>--%>
   <a href="#">我的订单</a>
   <a href="${pageContext.request.contextPath}/userServlet?action=logOut">注销</a>
 </c:if>
<%--  <a href="${pageContext.request.contextPath}/pages/cart/cart.jsp">购物车</a>--%>
  <a href="${pageContext.request.contextPath}/cartServlet?action=page">购物车</a>
  <a href="${pageContext.request.contextPath}/pages/manager/manager.jsp">后台管理</a>
</div>
<div class="price-filter">
  <label>💰 价格区间：</label>
  <input type="number" id="priceMin" placeholder="最低价" step="1" value="${param.priceMin}">
  <span>—</span>
  <input type="number" id="priceMax" placeholder="最高价" step="1" value="${param.priceMax}">
  <button id="searchPriceBtn" class="price-btn">🔍 查找</button>
  <button id="clearPriceBtn" class="clear-price">✖ 清除筛选</button>
</div>


<%--显示购物车的基本信息--%>
<!-- ==================== 购物车提示区域（美化版） ==================== -->
<div class="cart-tip-area">
  <c:if test="${not empty sessionScope.cart.items}">
    <div class="cart-tip-info">
      <div class="cart-tip-success" id="addSuccessTip">
        <span class="cart-tip-icon">✅</span>
        <span class="cart-tip-text" id="lastName">${sessionScope.lastName}添加到书城</span>
      </div>
      <span class="cart-tip-divider">|</span>
      <span class="cart-tip-icon">🛒</span>
      <span class="cart-tip-text" id="totalCount">购物车共有 <strong class="cart-tip-count">${sessionScope.cart.totalCount}</strong> 件商品</span>
      <span class="cart-tip-divider">|</span>
      <span class="cart-tip-text" id="totalPrice">总金额 ${sessionScope.cart.totalPrice}</span>
    </div>
  </c:if>
  <c:if test="${empty sessionScope.cart.items}">
    <span class="cart-tip-icon">🛒</span>
    <span class="cart-tip-text" id="lastName">购物车没有商品</span>
    <span class="cart-tip-text" id="totalCount"></span>>
    <span class="cart-tip-text" id="totalPrice"></span>
  </c:if>
</div>

<!-- ==================== 修改后的图书卡片列表区域 ==================== -->
<div class="book-container">
<%--  如果items不是null，表示非筛选--%>

    <c:forEach items="${not empty requestScope.page.itemPrice ? requestScope.page.itemPrice : requestScope.page.items}" var="book">
      <div class="book-card">
        <!-- 热卖标识：销量大于1000 -->
        <c:if test="${book.sales > 1000}">
          <div class="hot-badge">🔥 热卖</div>
        </c:if>

        <!-- 图书图片 -->
        <div class="book-img">
          <c:choose>
            <c:when test="${not empty book.imPath}">
              <img src="${pageContext.request.contextPath}${book.imPath}"
                   alt="${book.name}"
                   onerror="this.onerror=null;this.parentElement.innerHTML='<div class=\'img-placeholder\'>📖</div>';">
            </c:when>
            <c:otherwise>
              <div class="img-placeholder">📖</div>
            </c:otherwise>
          </c:choose>
        </div>

        <!-- 图书信息 -->
        <div class="book-info-detail">
          <div class="book-name" title="${book.name}">${book.name}</div>
          <div class="book-author">作者：${book.author}</div>
          <div class="book-price">￥${book.prices}</div>
          <div class="book-meta">
            <span>📦 库存：${book.stock}</span>
            <span>📈 销量：${book.sales}</span>
          </div>
          <div class="book-actions">
            <button bookId="${book.id}" class="add-cart-btn" value="addItem" name="addItem" >
              🛒 添加到购物车
            </button>
          </div>
        </div>
      </div>
    </c:forEach>

    <c:if test="${empty requestScope.page}">
      <div style="grid-column:1/-1;text-align:center;color:#999;padding:40px;">暂无图书，请上传新书</div>
    </c:if>


</div>
<%@include file="/pages/common/page_nav.jsp"%>

  <div class="page-info"></div>
</div>
<%@include file="/pages/common/foot.jsp" %>
</body>
</html>
