package com.zhaokun.web.longinAndregister;

import com.zhaokun.pojo.User;
import com.zhaokun.service.impl.UserServiceImpl;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

/**
 * @author zhaokun
 * @cteate 2026-05-1723:43
 */
public class RegisterServlet extends HttpServlet {
  UserServiceImpl userService = new UserServiceImpl();

  @Override
  protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
    req.setCharacterEncoding("UTF-8");

    String username = req.getParameter("username");
    System.out.println(username);
    String password = req.getParameter("password");
    String email = req.getParameter("email");
    if (userService.exitUsernme(username)) {
      req.setAttribute("msg","用户名已经存在！");
      req.getRequestDispatcher("/pages/user/register.jsp").forward(req,resp);
      System.out.println("用户已经存在");

    }else {
      userService.registe(new User(null,username,password,email));
      req.getRequestDispatcher("/pages/user/registerSussed.jsp").forward(req,resp);

    }
  }
}
