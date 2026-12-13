package com.zhaokun.service;

import com.zhaokun.pojo.Book;
import com.zhaokun.pojo.Page;

import java.util.List;

/**
 * @author zhaokun
 * @cteate 2026-05-2616:38
 */
public interface BookService {

  public int addBook(Book book);

  public int deleteBookById(Integer id);

  public int updateBook(Book book);

  public Book queryBookById(Integer id);

  public List<Book> queryBooks();

  Page<Book> page(Integer pageNo, Integer pageSize);

  Page<Book> pageSearch(Integer pageNo, Integer pageSize, Integer minPrice, Integer maxPrice);
}
