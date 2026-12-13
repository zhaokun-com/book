package com.zhaokun.web.longinAndregister;

import com.zhaokun.dao.Impl.UserDaoImpl;
import com.zhaokun.dao.UserDao;
import com.zhaokun.pojo.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

/**
 * @author zhaokun
 * @cteate 2026-05-1818:23
 */
public class LoginServlet extends HttpServlet {
  UserDao userDao = new UserDaoImpl();

  @Override
  protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
    req.setCharacterEncoding("UTF-8");

    String username = req.getParameter("username");
    String password = req.getParameter("password");
    User user = userDao.queryUserByUsernameAndPassword(username, password);
    req.setAttribute("username",username);
    req.setAttribute("password",password);
//    req.getSession().setAttribute("username", username);
    System.out.println(user);
    if (user!= null) {
      req.getRequestDispatcher("/pages/user/loginSussed.jsp").forward(req, resp);
    } else {
      req.setAttribute("msg","用户名或者密码错误");
      req.getRequestDispatcher("/pages/user/login.jsp").forward(req, resp);
    }
  }
}
