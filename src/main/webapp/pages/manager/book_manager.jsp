<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
  <meta charset="UTF-8">
  <title>后台管理 - 图书管理</title>
  <style>

    body {
      font-family: Arial, sans-serif;
      margin: 20px;
    }

    table {
      border-collapse: collapse;
      width: 100%;
      margin-bottom: 30px;
    }

    th, td {
      border: 1px solid #ddd;
      padding: 8px;
      text-align: left;
    }

    th {
      background-color: #f2f2f2;
    }

    .btn {
      padding: 4px 8px;
      margin: 0 2px;
      cursor: pointer;
      text-decoration: none;
    }

    .edit-btn {
      background-color: #4CAF50;
      color: white;
      border: none;
    }

    .delete-btn {
      background-color: #f44336;
      color: white;
      border: none;
    }

    .add-form {
      margin-top: 20px;
      border-top: 2px solid #ccc;
      padding-top: 20px;
    }

    .form-group {
      margin-bottom: 10px;
    }

    .form-group label {
      display: inline-block;
      width: 80px;
    }

    input[type="text"], input[type="number"] {
      width: 200px;
      padding: 4px;
    }

    .submit-btn {
      background-color: #008CBA;
      color: white;
      padding: 6px 12px;
      border: none;
      cursor: pointer;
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
  </style>
  <script type="text/javascript" src="${pageContext.request.contextPath}/jquery-4.0.0.js"></script>
  <script>
    $(function () {
      $("a.deleteClass").click(function () {
        <%--return confirm("确认删除：${book.name}吗");--%>
        return confirm("确认删除【" + $(this).parent().parent().find("td:first").text() + "】");
      })
    })
  </script>

</head>
<body>
<h1>图书管理后台</h1>
<p><a href="${pageContext.request.contextPath}/index.jsp">返回首页</a></p>

<table>
  <thead>
  <tr>
    <th>书名</th>
    <th>作者</th>
    <th>价格</th>
    <th>库存</th>
    <th>销量</th>
    <th>操作</th>
  </tr>
  </thead>
  <tbody>
  <c:forEach items="${requestScope.page.items}" var="book">
    <tr>
      <td>${book.name}</td>
      <td>${book.author}</td>
      <td>￥${book.prices}</td>
      <td>${book.stock}</td>
      <td>${book.sales}</td>
      <td>
        <!-- 修改按钮：弹出修改表单（使用 JavaScript 或跳转） -->
        <button class="btn edit-btn"
                onclick="showEditForm( '${book.id}','${book.name}', '${book.author}', ${book.prices},${book.sales},${book.stock})">修改
        </button>
        <!-- 删除按钮：直接删除，需要确认 -->
        <a href="${pageContext.request.contextPath}/manager/bookServlet?action=delete&id=${book.id}&pageNo=${requestScope.page.pageNo}"
           class="deleteClass">删除</a>
      </td>
    </tr>

  </c:forEach>
  <td><a href="${pageContext.request.contextPath}/pages/manager/manager_addbook.jsp?pageNo=${requestScope.page.pageTotal}">添加新书</a></td>
  <%--  <c:if test="${empty books}">--%>
  <%--    <tr><td colspan="7">暂无图书数据</td></tr>--%>
  <%--  </c:if>--%>
  </tbody>
</table>


<!-- 修改图书的模态框（简单实现） -->
<div id="editModal"
     style="display:none; position:fixed; top:20%; left:30%; background:white; border:1px solid #ccc; padding:20px; width:300px; box-shadow:0 0 10px rgba(0,0,0,0.5);">
  <h3>修改图书</h3>
  <form action="${pageContext.request.contextPath}/manager/bookServlet?action=update&pageNo=${requestScope.page.pageNo}" method="post">
<%--    <input type="hidden" name="action" value="update">--%>
    <input type="hidden" name="id" id="edit_id">
    <div class="form-group"><label>书名：</label><input type="text" name="name" id="edit_name" required></div>
    <div class="form-group"><label>作者：</label><input type="text" name="author" id="edit_author" required></div>
    <div class="form-group"><label>价格：</label><input type="number" name="prices" step="0.01" id="edit_price" required>
    </div>
    <div class="form-group"><label>销量：</label><input type="text" name="sales" id="edit_sales"></div>
    <div class="form-group"><label>库存：</label><input type="number" name="stock" id="edit_stock" required></div>
    <div class="form-group">
      <button type="submit" class="submit-btn">保存修改</button>
      <button type="button" onclick="document.getElementById('editModal').style.display='none'">取消</button>
    </div>
  </form>
</div>

<%@include file="/pages/common/page_nav.jsp"%>
<script>
  function showEditForm(id,name, author, prices, sales, stock) {
    document.getElementById('edit_id').value = id;
    document.getElementById('edit_name').value = name;
    document.getElementById('edit_author').value = author;
    document.getElementById('edit_price').value = prices;
    document.getElementById('edit_sales').value = sales;
    document.getElementById('edit_stock').value = stock;
    document.getElementById('editModal').style.display = 'block';
  }
</script>
<script type="text/javascript">
  $(function () {
    $("#btn").click(function () {
      var val = $("#pn_input").val();
      if (val < 1) {
        val = 1;
      }
      if (val >${requestScope.page.pageTotal}) {
        val =${requestScope.page.pageTotal};
      }
      location.href = "${pageContext.request.contextPath}${requestScope.page.url}&pageNo=" + val;
    })
  })
</script>
<%@include file="/pages/common/foot.jsp" %>
</body>
</html>
