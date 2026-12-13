<%--
  Created by IntelliJ IDEA.
  User: zhaokun
  Date: 2026/6/5
  Time: 6:18
  To change this template use File | Settings | File Templates.
--%>
<style>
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
</style>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<div class="cart-pagination">
  <div class="pagination-bar">
    <div class="pagination">
      <c:if test="${sessionScope.page.pageNo > 1}">
        <a href="${pageContext.request.contextPath}/cartServlet?action=page&pageNo=1">首页</a>
        <a href="${pageContext.request.contextPath}/cartServlet?action=page&pageNo=${sessionScope.page.pageNo - 1}">上一页</a>
      </c:if>

      <c:forEach begin="1" end="${sessionScope.page.pageTotal}" var="i">
        <c:choose>
          <c:when test="${i == sessionScope.page.pageNo}">
            <span class="current-page">${i}</span>
          </c:when>
          <c:otherwise>
            <a href="${pageContext.request.contextPath}/cartServlet?action=page&pageNo=${i}">${i}</a>
          </c:otherwise>
        </c:choose>
      </c:forEach>

      <c:if test="${sessionScope.page.pageNo < sessionScope.page.pageTotal}">
        <a href="${pageContext.request.contextPath}/cartServlet?action=page&pageNo=${sessionScope.page.pageNo + 1}">下一页</a>
        <a href="${pageContext.request.contextPath}/cartServlet?action=page&pageNo=${sessionScope.page.pageTotal}">末页</a>
      </c:if>
    </div>
    <div class="page-info">
      共 ${sessionScope.page.pageTotal} 页，${sessionScope.page.pageTotalCount} 条记录
      <span style="margin-left: 20px;">
                            跳转到
                            <input name="pn" value="${sessionScope.page.pageNo}" id="cartPn_input" style="width: 40px;"> 页
                            <input type="button" value="确定" id="cartPage_btn">
                        </span>
    </div>
  </div>
</div>

