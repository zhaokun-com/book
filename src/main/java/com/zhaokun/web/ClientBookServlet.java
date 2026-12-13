package com.zhaokun.web;

import com.zhaokun.Utils.WebUtils;
import com.zhaokun.pojo.Book;
import com.zhaokun.pojo.Page;
import com.zhaokun.service.BookService;
import com.zhaokun.service.impl.BookServiceImpl;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

/**
 * @author zhaokun
 * @cteate 2026-06-0316:26
 */
@WebServlet("/client/clientServlet")
public class ClientBookServlet extends BaseServelt {
  BookService bookService = new BookServiceImpl();

  protected void page(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
    //    获取请求的参数pageNo和pageSize
    Integer pageNo = WebUtils.parseInt(req.getParameter("pageNo"), 1);
    Integer pageSize = WebUtils.parseInt(req.getParameter("pageSize"), Page.PAGE_SIZE);
    //调用bookservice.page(pageNo,pageSize)返回Page对象
    Page<Book> page = bookService.page(pageNo, pageSize);
    page.setUrl("/client/clientServlet?action=page");
    //保存page对象到request对象
    req.setAttribute("page", page);
    //请求转发到/pages/manager/maneage.jsp页面
    req.getRequestDispatcher("/pages/client/index.jsp").forward(req, resp);
  }

  protected void pageSearch(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
    Integer pageNo = WebUtils.parseInt(req.getParameter("pageNo"), 1);
    Integer pageSize = WebUtils.parseInt(req.getParameter("pageSize"), Page.PAGE_SIZE);
    Integer minPrice = WebUtils.parseInt(req.getParameter("minPrice"), 0);
    Integer maxPrice = WebUtils.parseInt(req.getParameter("maxPrice"), 0);

    Page<Book> page = bookService.pageSearch(pageNo, pageSize, minPrice, maxPrice);
    page.setUrl("/client/clientServlet?action=pageSearch");
    //保存page对象到request对象
    req.setAttribute("page", page);
    //请求转发到筛选后的index.jsp
    req.getRequestDispatcher("/pages/client/index.jsp").forward(req, resp);
//    req.getRequestDispatcher("/pages/client/index_price.jsp").forward(req, resp);
  }

}
