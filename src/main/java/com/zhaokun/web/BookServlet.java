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
import java.security.interfaces.RSAPrivateCrtKey;
import java.util.List;
import java.util.Map;

/**
 * @author zhaokun
 * @cteate 2026-05-2720:06
 */
@WebServlet("/manager/bookServlet")
public class BookServlet extends BaseServelt {
  private BookService bookService = new BookServiceImpl();

  protected void add(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
    Integer pageNo = WebUtils.parseInt(req.getParameter("pageNo"), 0);
    pageNo += 1;
    Book book = WebUtils.copyParamToBean(req.getParameterMap(), new Book());
    bookService.addBook(book);
    //这里若是选择req.getRequestDispatcher()，将存在一个漏洞，在添加书目成功后，按F5键将会再次向服务器提交添加的信息，因为浏览器会保存最后一个操作步骤。
    //    req.getRequestDispatcher("/manager/bookServlet?action=list").forward(req, resp);
    //sendRedirect的/:表示为端口号
    resp.sendRedirect(req.getContextPath() + "/manager/bookServlet?action=page&pageNo=" + pageNo);
  }


  protected void delete(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
    Integer pageNo = WebUtils.parseInt(req.getParameter("pageNo"), 0);
    Integer id = Integer.parseInt(req.getParameter("id"));
    int i = bookService.deleteBookById(id);
    resp.sendRedirect(req.getContextPath() + "/manager/bookServlet?action=page&pageNo=" + pageNo);
  }

  protected void update(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
    Integer pageNo = WebUtils.parseInt(req.getParameter("pageNo"), 0);
    Book book = WebUtils.copyParamToBean(req.getParameterMap(), new Book());
    System.out.println("req.getParameter():"+req.getParameter("id"));
    bookService.updateBook(book);
    resp.sendRedirect(req.getContextPath() + "/manager/bookServlet?action=page&pageNo=" + pageNo);
  }

  protected void list(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
    List<Book> books = bookService.queryBooks();
    req.setAttribute("books", books);
    req.getRequestDispatcher("/pages/manager/book_manager.jsp").forward(req, resp);
  }

  protected void page(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
    //    获取请求的参数pageNo和pageSize
    Integer pageNo = WebUtils.parseInt(req.getParameter("pageNo"), 1);
    Integer pageSize = WebUtils.parseInt(req.getParameter("pageSize"), Page.PAGE_SIZE);
    //调用bookservice.page(pageNo,pageSize)返回Page对象
    Page<Book> page = bookService.page(pageNo, pageSize);
    //保存page对象到request对象
    page.setUrl("/manager/bookServlet?action=page");
    req.setAttribute("page", page);
    //请求转发到/pages/manager/maneage.jsp页面
    req.getRequestDispatcher("/pages/manager/book_manager.jsp").forward(req, resp);
  }
}
