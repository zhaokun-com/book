package com.zhaokun.web;

import com.google.gson.Gson;
import com.zhaokun.Utils.WebUtils;
import com.zhaokun.dao.BaseDao;
import com.zhaokun.pojo.Book;
import com.zhaokun.pojo.Cart;
import com.zhaokun.pojo.CartItem;
import com.zhaokun.pojo.Page;
import com.zhaokun.service.impl.BookServiceImpl;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.math.BigDecimal;
import java.util.*;

import static com.zhaokun.pojo.Page.PAGE_SIZE;

/**
 * @author zhaokun
 * @cteate 2026-06-179:27
 */
public class CartServlet extends BaseServelt {
  private BookServiceImpl bookService = new BookServiceImpl();

  protected void addItem(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
    //获取book的id
//    Integer id = Integer.valueOf(req.getParameter("id"));
    Integer id = WebUtils.parseInt(req.getParameter("id"), 0);
    //根据id查找book
    Book book = bookService.queryBookById(id);
    //把book封装成cartItim对象
    CartItem cartItem = new CartItem(book.getId(), book.getName(), 1, book.getPrices(), book.getPrices());
    //调用Cart.add方法
    Cart cart = (Cart) req.getSession().getAttribute("cart");
    if (cart == null) {
      cart = new Cart();
    }
    cart.addItem(cartItem);
    req.getSession().setAttribute("cart", cart);
    req.getSession().setAttribute("lastItemName", cartItem.getName());
//    System.out.println(cart);
    //返回值cart页面,这里要注意要跳转回当前页，而不是首页
//    resp.sendRedirect(req.getContextPath());
    resp.sendRedirect(req.getHeader("Referer"));
  }

  /**
   * refreshPageData提供一个公共分页方法
   * @param req
   * @param pageNo
   */
  protected void refreshPageData(HttpServletRequest req, Integer pageNo) {
    Integer pageSize = WebUtils.parseInt(req.getParameter("pageSize"), PAGE_SIZE);
    Cart cart = (Cart) req.getSession().getAttribute("cart");
    Page<CartItem> page = new Page<>();
    if (cart == null || cart.getItems() == null || cart.getItems().isEmpty()) {
      page.setPageNo(pageNo);
      page.setPageSize(pageSize);
      //设置总页数为0
      page.setPageTotal(0);
      //设置总记录数为0
      page.setPageTotalCount(0);
      page.setItems(new ArrayList<>());
    } else {
      Collection<CartItem> values = cart.getItems().values();
      //将cart的items的values值封装到list中
      ArrayList<CartItem> listCartItem = new ArrayList<>(values);
      //获取总记录数
      int totalCount = listCartItem.size();

      //获取总的页面数
      int totalPage = (int) Math.ceil((double) totalCount / pageSize);

      //
      if (pageNo < 0) {
        pageNo = 1;
      }
      if (pageNo > totalPage) {
        pageNo = totalPage;
      }
      //计算党页的数据
      int start = (pageNo - 1) * pageSize;
      int end = Math.min(start + pageSize, totalCount);
      //将page数据分页
      List<CartItem> pageItems = listCartItem.subList(start, end);//将list分割成多个子集合
      page.setPageNo(pageNo);
      page.setPageSize(pageSize);
      page.setPageTotalCount(totalCount);
      page.setPageTotal(totalPage);
      page.setItems(pageItems);
      req.getSession().setAttribute("page", page);
    }
  }

  protected void deleteItem(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
    Integer id = WebUtils.parseInt(req.getParameter("id"), 0);
    Cart cart = (Cart) req.getSession().getAttribute("cart");
    if (cart != null) {
      cart.deleteItem(id);
      req.getSession().setAttribute("cart", cart);
      //获取购物车当前分页数据
      Page<CartItem> currentPage = (Page<CartItem>) req.getSession().getAttribute("page");
      Integer currentPageNo = 1;
      if (currentPage != null) {
        currentPageNo = currentPage.getPageNo();
      }
      //刷新page
      refreshPageData(req, currentPageNo);
      // 重定向到购物车页面
      resp.sendRedirect(req.getContextPath() + "/pages/cart/cart.jsp");
    } else {
      resp.sendRedirect(req.getHeader("Referer"));
    }


  }

  protected void clear(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
    Cart cart = (Cart) req.getSession().getAttribute("cart");
    cart.clear();
    resp.sendRedirect(req.getHeader("Referer"));
  }

  protected void updateCount(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
    Integer id = WebUtils.parseInt(req.getParameter("id"), 0);
    Integer count = WebUtils.parseInt(req.getParameter("count"), 0);
    Cart cart = (Cart) req.getSession().getAttribute("cart");
    if (cart != null) {
      cart.updateCount(id, count);
      resp.sendRedirect(req.getHeader("Referer"));
    }
  }

  /**
   * page：购物车实现分页
   * @param req
   * @param resp
   * @throws ServletException
   * @throws IOException
   */
  protected void page(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
    Integer pageNo = WebUtils.parseInt(req.getParameter("pageNo"), 1);
    refreshPageData(req,pageNo);
//      req.getRequestDispatcher("/pages/cart/cart.jsp").forward(req, resp);
//      resp.sendRedirect(req.getHeader("Referer"));
      resp.sendRedirect(req.getContextPath() + "/pages/cart/cart.jsp");
    }

  protected void ajaxAddItem(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
    //获取book的id
    Integer id = WebUtils.parseInt(req.getParameter("id"), 0);
    Book book = bookService.queryBookById(id);
    //把book封装成cartItim对象
    CartItem cartItem = new CartItem(book.getId(), book.getName(), 1, book.getPrices(), book.getPrices());
    //调用Cart.add方法
    Cart cart = (Cart) req.getSession().getAttribute("cart");
    if (cart == null) {
      cart = new Cart();
    }
    cart.addItem(cartItem);
    req.getSession().setAttribute("cart", cart);
    req.getSession().setAttribute("lastName",cartItem.getName());

    HashMap<String, Object> map = new HashMap<>();
    map.put("totalCount",cart.getTotalCount());
    map.put("totalPrice",cart.getTotalPrice());
    map.put("lastName",cartItem.getName());
    Gson gson = new Gson();
    String json = gson.toJson(map);
    resp.getWriter().write(json);


  }
}
