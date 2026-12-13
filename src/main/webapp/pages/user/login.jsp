<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>会员注册</title>
  <style>
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
      font-family: "Microsoft Yahei", sans-serif;
    }

    body {
      min-height: 100vh;
      background: linear-gradient(135deg, #eef2f7 0%, #d9e2f0 100%);
      display: flex;
      flex-direction: column;
      justify-content: center;
      align-items: center;
      padding: 20px;
    }

    /* 错误提示样式 */
    #errorMsg {
      color: #e53935;
      font-size: 14px;
      margin-bottom: 15px;
      height: 20px;
      text-align: center;
    }

    .register-card {
      background: rgba(255, 255, 255, 0.88);
      backdrop-filter: blur(8px);
      padding: 40px 35px;
      border-radius: 16px;
      box-shadow: 0 8px 30px rgba(0, 0, 0, 0.08),
      0 2px 10px rgba(0, 0, 0, 0.05);
    }

    table {
      border-collapse: collapse;
      width: 100%;
    }

    .title {
      font-size: 24px;
      font-weight: 600;
      text-align: center;
      color: #2d3748;
      letter-spacing: 2px;
      padding-bottom: 20px;
    }

    td:first-child {
      font-size: 15px;
      color: #4a5568;
      width: 100px;
      padding-right: 8px;
      text-align: right;
    }

    td {
      padding: 10px 0;
    }

    input {
      width: 240px;
      height: 42px;
      padding: 0 14px;
      border: 1px solid #cbd5e0;
      border-radius: 10px;
      font-size: 14px;
      background-color: #fbfcfe;
      transition: all 0.3s ease;
    }

    input:focus {
      border-color: #3182ce;
      box-shadow: 0 0 0 3px rgba(49, 130, 206, 0.2);
      outline: none;
      background-color: #fff;
    }

    .btn-box {
      text-align: center;
      padding-top: 10px;
    }

    .submit-btn {
      width: 120px;
      height: 42px;
      border: none;
      border-radius: 10px;
      cursor: pointer;
      font-size: 15px;
      background: linear-gradient(135deg, #3182ce, #2b6cb0);
      color: white;
      transition: 0.25s;
    }

    .submit-btn:hover {
      background: linear-gradient(135deg, #2b6cb0, #2c5282);
      box-shadow: 0 4px 12px rgba(49, 130, 206, 0.3);
    }
  </style>
  <!-- 引入 jQuery -->
  <script src="${pageContext.request.contextPath}/jquery-4.0.0.js"></script>
</head>

<body>
<!-- 错误提示区域 -->
<span id="errorMsg">${empty requestScope.msg?"请输入用户名和密码":requestScope.msg}</span>

<div class="register-card">
  <form action="${pageContext.request.contextPath}/userServlet" method="post" id="registerForm">
    <input type="hidden" name="action" value="login">
    <table>
      <tr>
        <td colspan="2" class="title"><a href="${pageContext.request.contextPath}/pages/user/register.jsp">会员注册</a></td>
      </tr>
      <tr>
        <td>用户名称</td>
        <td><input type="text" name="username" placeholder="请输入姓名" id="user"
        value=" ${param.username}"></td>

      </tr>
      <tr>
        <td>用户密码</td>
        <td><input type="text" name="password" id="password"
                   value="${param.password}">
        </td>
      </tr>



      <tr>
        <td colspan="2" class="btn-box">
          <input type="submit" value="提交" class="submit-btn" id="submit">
        </td>
      </tr>
    </table>
  </form>
</div>
</body>
</html>
