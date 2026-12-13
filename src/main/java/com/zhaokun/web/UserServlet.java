package com.zhaokun.web;

import com.google.gson.Gson;
import com.zhaokun.Utils.WebUtils;
import com.zhaokun.dao.Impl.UserDaoImpl;
import com.zhaokun.dao.UserDao;
import com.zhaokun.pojo.User;
import com.zhaokun.service.impl.UserServiceImpl;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.apache.commons.beanutils.BeanUtils;

import java.io.IOException;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.util.HashMap;

import static com.google.code.kaptcha.Constants.KAPTCHA_SESSION_KEY;

/**
 * @author zhaokun
 * @cteate 2026-05-248:35
 */
public class UserServlet extends BaseServelt {
  UserDao userDao = new UserDaoImpl();
  UserServiceImpl userService = new UserServiceImpl();

  protected void login(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
    req.setCharacterEncoding("UTF-8");

    String username = req.getParameter("username").trim();
    String password = req.getParameter("password");
    User user = userDao.queryUserByUsernameAndPassword(username, password);
//    req.setAttribute("username", username);
//    req.setAttribute("password", password);
    req.getSession().setAttribute("user", user);
    System.out.println(user);
    if (user != null) {
      req.getRequestDispatcher("/pages/user/loginSussed.jsp").forward(req, resp);
    } else {
      req.setAttribute("msg", "用户名或者密码错误");
//      req.setAttribute("username",username);
//      req.setAttribute("password",password);
      req.getRequestDispatcher("/pages/user/login.jsp").forward(req, resp);
    }
  }

  protected void register(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
    //验证码的目的是防止表单向服务器重复发送数据
    //获取存入session的验证码
    String token = (String) req.getSession().getAttribute(KAPTCHA_SESSION_KEY);
    //删除验证码
    req.getSession().removeAttribute(KAPTCHA_SESSION_KEY);
    String code = req.getParameter("code");
    req.setCharacterEncoding("UTF-8");
    String username = req.getParameter("username");
    String email = req.getParameter("email");
    User user = WebUtils.copyParamToBean(req.getParameterMap(), new User());
    System.out.println(user);
    if (token != null && token.equalsIgnoreCase(code)) {
      if (userService.exitUsernme(username)) {
        req.setAttribute("msg", "用户名已经存在！");
        req.setAttribute("username",username);
        req.setAttribute("email",email);
        req.getRequestDispatcher("/pages/user/register.jsp").forward(req, resp);
        System.out.println("用户已经存在");

      } else {
        userService.registe(user);
        req.getRequestDispatcher("/pages/user/registerSussed.jsp").forward(req, resp);
      }
    }else {
      req.setAttribute("msg", "验证码错误！");
      req.setAttribute("username",username);
      req.setAttribute("email",email);
      req.getRequestDispatcher("/pages/user/register.jsp").forward(req, resp);
    }

  }

  protected void logOut(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
    //注销session
    req.getSession().invalidate();
    //重定向至首页
    resp.sendRedirect(req.getContextPath());
  }

  protected void ajaxExitUsername(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
    String username = req.getParameter("username");
    Boolean exitUsername = userService.exitUsernme(username);
    Gson gson = new Gson();
    HashMap<String, Object> map = new HashMap<>();
    map.put("extiUsername",exitUsername);
    String json = gson.toJson(map);
    resp.getWriter().write(json);
  }
}
