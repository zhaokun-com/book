package com.zhaokun.web;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.lang.reflect.Method;

/**
 * @author zhaokun
 * @cteate 2026-05-2416:12
 */
public abstract class BaseServelt extends HttpServlet {
  protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
    String action = req.getParameter("action");
    try {
      Method method = this.getClass().getDeclaredMethod(action, HttpServletRequest.class, HttpServletResponse.class);
      System.out.println(method);
      method.invoke(this, req, resp);
    } catch (Exception e) {
      e.printStackTrace();
      throw new RuntimeException(e);//在使用Filter时一定将异常往外抛出，由Filter来接收异常并做出处理
    };
  }

  @Override
  protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
    doPost(req,resp);
  }
}
