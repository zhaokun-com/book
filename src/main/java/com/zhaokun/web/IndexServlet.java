package com.zhaokun.web;

import com.zhaokun.pojo.Book;
import com.zhaokun.service.BookService;
import com.zhaokun.service.impl.BookServiceImpl;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.List;
import java.util.stream.Collectors;

/**
 * @author zhaokun
 * @cteate 2026-05-2622:58
 */
@WebServlet("/indexServlet")
public class IndexServlet extends HttpServlet {
  private BookService bookService = new BookServiceImpl();

  @Override
  protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

    String keyword = req.getParameter("keyword");
    String sortType = req.getParameter("sortType");

    List<Book> allBooks = bookService.queryBooks();
    if (allBooks == null) allBooks = new ArrayList<>();

    // 搜索过滤（根据 name 或 author）
    List<Book> filteredBooks = allBooks;
    if (keyword != null && !keyword.trim().isEmpty()) {
      String lowerKeyword = keyword.trim().toLowerCase();
      filteredBooks = allBooks.stream()
        .filter(book -> (book.getName() != null && book.getName().toLowerCase().contains(lowerKeyword))
          || (book.getAuthor() != null && book.getAuthor().toLowerCase().contains(lowerKeyword)))
        .collect(Collectors.toList());
    }

    // 排序
    if (sortType != null && !"default".equals(sortType)) {
      switch (sortType) {
        case "price_asc":
          filteredBooks.sort(Comparator.comparing(Book::getPrices));
          break;
        case "price_desc":
          filteredBooks.sort(Comparator.comparing(Book::getPrices).reversed());
          break;
        case "buy_desc":
          filteredBooks.sort(Comparator.comparing(Book::getSales).reversed());
          break;
        default:
          filteredBooks.sort(Comparator.comparing(Book::getId));
          break;
      }
    } else {
      filteredBooks.sort(Comparator.comparing(Book::getId));
    }

    req.setAttribute("bookList", filteredBooks);
    req.setAttribute("keyword", keyword);
    req.setAttribute("sortType", sortType);
    List<Book> bookList = bookService.queryBooks();
    req.getRequestDispatcher("/index.jsp").forward(req, resp);
  }

  @Override
  protected void doPost(HttpServletRequest req, HttpServletResponse resp)
    throws ServletException, IOException {
    doGet(req, resp);
  }
}


