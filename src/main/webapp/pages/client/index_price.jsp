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
    /* 导航栏容器：必须使用 Flex 布局 */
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
  <script type="text/javascript">
    $(function () {
      $("#btn").click(function () {
        var val = $("#pn_input").val();
        if (val < 1) val = 1;
        if (val > ${requestScope.page.pageTotal}) val = ${requestScope.page.pageTotal};
        var url = "${pageContext.request.contextPath}/client/clientServlet?action=pageSearch&pageNo=" + val;
        // 获取当前 URL 中的价格参数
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
</head>
<body>
<!-- 顶部导航 -->
<%--<%--%>
<%--  String basePath = request.getScheme() + "://" + request.getServerName() + ":" + request.getServerPort() + request.getContextPath();--%>
<%--%>--%>
<%--<h1><%=basePath%>--%>

<%--</h1>--%>

<div class="top-nav">
  <h1 class="logo">海量图书平台</h1>
  <a href="${pageContext.request.contextPath}/pages/user/register.jsp">注册</a>
  <a href="/book/pages/user/login.jsp">登录</a>
  <a href="#">购物车</a>
  <a href="${pageContext.request.contextPath}/pages/manager/manager.jsp">后台管理</a>
</div>
<div class="price-filter">
  <label>💰 价格区间：</label>
  <input type="number" id="priceMin" placeholder="最低价" step="1" value="${param.priceMin}">
  <span>—</span>
  <input type="number" id="priceMax" placeholder="最高价" step="1" value="${param.priceMax}">
  <button id="searchPriceBtn" class="price-btn">🔍 查找</button>

<!-- ==================== 按照价格筛选后的图书卡片列表区域 ==================== -->
<div class="book-container">
  <c:forEach items="${requestScope.page.itemPrice}" var="book">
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
      </div>
    </div>
  </c:forEach>

  <c:if test="${empty requestScope.page}">
    <div style="grid-column:1/-1;text-align:center;color:#999;padding:40px;">暂无图书，请上传新书</div>
  </c:if>
</div>
<%--<%@include file="/pages/common/page_nav.jsp"%>--%>



  <div class="pagination-bar">
    <div class="pagination">
      <!-- 首页 & 上一页 -->
      <c:if test="${requestScope.page.pageNo>1}">
        <a href="${pageContext.request.contextPath}/client/clientServlet?action=pageSearch&pageNo=1&minPrice=${param.minPrice}&maxPrice=${param.maxPrice}">首页</a>
        <a href="${pageContext.request.contextPath}/client/clientServlet?action=pageSearch&pageNo=${requestScope.page.pageNo-1}&minPrice=${param.minPrice}&maxPrice=${param.maxPrice}">上一页</a>
      </c:if>
      <c:choose>
        <%--      总页面数小于等于5--%>
        <c:when test="${requestScope.page.pageTotal<=5}">
          <c:forEach begin="1" end="${requestScope.page.pageTotal}" var="i">
            <c:if test="${requestScope.page.pageNo==i}">
              【${i}】
            </c:if>
            <c:if test="${requestScope.page.pageNo!=i}">
              <a href="${pageContext.request.contextPath}/client/clientServlet?action=pageSearch&pageNo=${i}&minPrice=${param.minPrice}&maxPrice=${param.maxPrice}">${i}</a>
            </c:if>
          </c:forEach>
        </c:when>
        <%--总页面数大于5--%>

        <c:when test="${requestScope.page.pageTotal>5}">
          <%-- 当页码数为1,2,3的情况，页面范围是1-5--%>
          <c:choose>
            <c:when test="${requestScope.page.pageNo<=3}">
              <c:forEach begin="1" end="5" var="i">
                <c:if test="${requestScope.page.pageNo==i}">
                  【${i}】
                </c:if>
                <c:if test="${requestScope.page.pageNo!=i}">
                  <a href="${pageContext.request.contextPath}/client/clientServlet?action=pageSearch&pageNo=${i}&minPrice=${param.minPrice}&maxPrice=${param.maxPrice}">${i}</a>
                </c:if>
              </c:forEach>
            </c:when>

            <%-- 当页码为最后3个，8,9,10，页码范围为总页码-4--%>
            <c:when test="${requestScope.page.pageNo>requestScope.page.pageTotal-3}">
              <c:forEach begin="${requestScope.page.pageTotal-4}" end="${requestScope.page.pageTotal}" var="i">
                <c:if test="${requestScope.page.pageNo==i}">
                  【${i}】
                </c:if>
                <c:if test="${requestScope.page.pageNo!=i}">
                  <a href="${pageContext.request.contextPath}${requestScope.page.url}&pageNo=${i}&minPrice=${param.minPrice}&maxPrice=${param.maxPrice}">${i}</a>
                </c:if>
              </c:forEach>
            </c:when>

            <c:otherwise>
              <c:forEach begin="${requestScope.page.pageNo-2}" end="${requestScope.page.pageNo+2}" var="i">
                <c:if test="${requestScope.page.pageNo==i}">
                  【${i}】
                </c:if>
                <c:if test="${requestScope.page.pageNo!=i}">
                  <a href="${pageContext.request.contextPath}/client/clientServlet?action=pageSearch&pageNo=${i}&minPrice=${param.minPrice}&maxPrice=${param.maxPrice}">${i}</a>
                </c:if>
              </c:forEach>
            </c:otherwise>
          </c:choose>
        </c:when>
      </c:choose>

      <c:if test="${requestScope.page.pageNo lt requestScope.page.pageTotal}">
        <a href="${pageContext.request.contextPath}/client/clientServlet?action=pageSearch&pageNo=${requestScope.page.pageNo+1}&minPrice=${param.minPrice}&maxPrice=${param.maxPrice}">下一页</a>
        <a
          href="${pageContext.request.contextPath}/client/clientServlet?action=pageSearch&pageNo=${requestScope.page.pageTotal}&minPrice=${param.minPrice}&maxPrice=${param.maxPrice}">末页</a>
      </c:if>
      共 ${requestScope.page.pageTotal}页 ,${requestScope.page.priceCount} 条记录
      跳转到<input name="pn" value="${param.pageNo}"
                   id="pn_input" style="width: 40px;">页
      <input type="button" value="确定" id="btn">
    </div>
    <!-- 统计信息（可选） -->
    <div class="page-info"></div>
  </div>

<%@include file="/pages/common/foot.jsp" %>

</body>
</html>
