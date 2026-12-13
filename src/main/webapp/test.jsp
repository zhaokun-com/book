<%--
  Created by IntelliJ IDEA.
  User: zhaokun
  Date: 2026/5/22
  Time: 18:56
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
  <title>Title</title>
</head>
<body>
<%
  session.setAttribute("key","zhao");
  out.println("<p>session.getAttribute(\"key\"): " + session.getAttribute("key") + "</p>");
  String jsessionId = session.getId();
  out.println("jsessionid:"+jsessionId);
%>
<a href="${pageContext.request.contextPath}/testServlet">点击这里查看servlet</a>
<%=request.getContextPath()%>
</body>
</html>
