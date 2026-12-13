package com.zhaokun.web;

import com.zhaokun.Utils.JDBCUtils;
import com.zhaokun.pojo.Cart;
import com.zhaokun.pojo.User;
import com.zhaokun.service.OrderService;
import com.zhaokun.service.impl.OrderServiceImpl;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

/**
 * @author zhaokun
 * @cteate 2026-06-237:21
 */
public class OrderServlet extends BaseServelt{
  protected void createOrder(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
    Cart cart = (Cart) req.getSession().getAttribute("cart");
    OrderServiceImpl orderService = new OrderServiceImpl();
    User user = (User) req.getSession().getAttribute("user");
    if(user==null){
      req.getRequestDispatcher("/pages/user/login.jsp").forward(req,resp);
      return;
    }
    String orderId = orderService.createOrder(cart, user.getId());
    req.getSession().setAttribute("orderId",orderId);
    resp.sendRedirect(req.getContextPath()+"/pages/cart/checkout.jsp");
  }
}
