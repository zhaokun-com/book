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
<span id="errorMsg">${empty msg?"请注册":msg}</span>
<div class="register-card">
  <form action="${pageContext.request.contextPath}/userServlet?action=register" method="post" id="registerForm">
    <input type="hidden" name="action" value="register">
    <table>
      <tr>
        <td colspan="2" class="title">注册会员</td>
        <br>
      </tr>
      <tr>
        <td>用户名称</td>
        <td><input type="text" name="username" placeholder="请输入姓名" id="user" value="${requestScope.username}"></td>
      </tr>
      <tr>
        <td>用户密码</td>
        <td><input type="text" name="password" id="password"></td>
      </tr>
      <tr>
        <td>确认密码</td>
        <td><input type="text" name="ConfirmPassword" id="ConfirmPassword"></td>
      </tr>
      <tr>
        <td>电子邮箱</td>
        <td><input type="text" name="email" placeholder="请输入邮箱" id="email" value="${requestScope.email}"></td>
      </tr>
      <tr>
        <td>验证码</td>
        <td><input type="text" name="code" placeholder="输入右侧验证码" id="code"><img id="img"
                                                                                       src="http://localhost:8080/book/Kaptcha.jpg"
                                                                                       alt="" style="height: 30px"></td>
      </tr>
      <tr>
        <td colspan="2" class="btn-box">
          <input type="submit" value="提交" class="submit-btn" id="submit">
        </td>
      </tr>
    </table>
  </form>
</div>

<script>
  // jQuery 表单验证

  $(function () {
    $("#img").click(function () {
      // 点击图片的时候，向服务器传递新的地址
      this.src = "${pageContext.request.contextPath}/Kaptcha.jpg?d=" + new Date();
    })

    $("#registerForm").submit(function () {
      var user = $("#user").val();
      var password = $("#password").val();
      var ConfirmPassword = $("#ConfirmPassword").val();
      var email = $("#email").val();
      var code = $("#code").val().trim();
      var submit = $("#submit").val();
      var usernamepatt = /^[\u4e00-\u9fa5a-zA-Z0-9]{2,12}$/;
      var passwordpatt = /^\w{5,12}$/;

      var emailpatt = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
      if (!usernamepatt.test(user)) {
        $("#errorMsg").text("用户名格式错误")
        return false;
      }
      if (!passwordpatt.test(password)) {
        $("#errorMsg").text("密码格式不对");
        return false;
      }
      if (password != ConfirmPassword) {
        $("#errorMsg").text("两次密码不一致")
        return false;
      }
      if (!emailpatt.test(email)) {
        $("#errorMsg").text("邮箱格式错误")
        return false;
      }


    })
    $("#user").blur(function () {
      var username = this.value;
      $.getJSON("http://localhost:8080/book/userServlet", "action=ajaxExitUsername&username="+username, function (data) {
        if (data.extiUsername){
          $("#errorMsg").text("用户名已存在");
        }else{
          $("#errorMsg").text("用户名可用");
        }
      })
    })
  })

</script>
</body>
</html>
