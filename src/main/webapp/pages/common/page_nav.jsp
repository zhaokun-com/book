<%--
  Created by IntelliJ IDEA.
  User: zhaokun
  Date: 2026/6/5
  Time: 6:18
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<div class="pagination">
  <c:set var="action" value="${not empty param.minPrice or not empty param.maxPrice ? 'pageSearch' : 'page'}" />
  <c:if test="${page.pageNo > 1}">
    <a href="?action=${action}&pageNo=1&minPrice=${param.minPrice}&maxPrice=${param.maxPrice}">首页</a>
    <a href="?action=${action}&pageNo=${page.pageNo-1}&minPrice=${param.minPrice}&maxPrice=${param.maxPrice}">上一页</a>
  </c:if>
  <%-- 数字页码循环 --%>
  <c:forEach begin="1" end="${page.pageTotal}" var="i">
    <c:choose>
      <c:when test="${i == page.pageNo}">【${i}】</c:when>
      <c:otherwise><a href="?action=${action}&pageNo=${i}&minPrice=${param.minPrice}&maxPrice=${param.maxPrice}">${i}</a></c:otherwise>
    </c:choose>
  </c:forEach>
  <c:if test="${page.pageNo < page.pageTotal}">
    <a href="?action=${action}&pageNo=${page.pageNo+1}&minPrice=${param.minPrice}&maxPrice=${param.maxPrice}">下一页</a>
    <a href="?action=${action}&pageNo=${page.pageTotal}&minPrice=${param.minPrice}&maxPrice=${param.maxPrice}">末页</a>
  </c:if>
  共 ${requestScope.page.pageTotal}页
  ,共${not empty requestScope.page.pageTotalCount?requestScope.page.pageTotalCount:requestScope.page.priceCount} 条记录
  跳转到<input name="pn" value="${param.pageNo}"
               id="pn_input" style="width: 40px;">页
  <input type="button" value="确定" id="btn">
</div>
</div>
