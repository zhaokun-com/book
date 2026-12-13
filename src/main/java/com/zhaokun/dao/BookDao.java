package com.zhaokun.dao;


import com.zhaokun.pojo.Book;

import java.util.List;

/**
 * @author zhaokun
 * @cteate 2026-05-2611:28
 */
public interface BookDao {

  public int addBook(Book book);

  public int deleteBookById(Integer id);

  public int updateBook(Book book);

  public Book queryBookById(Integer id);

  public List<Book> queryBooks();

  Integer queryForPageTotalCount();

  List<Book> queryForPageItems(int begin, Integer pageSize);

  Integer queryByPriceCount(Integer minPrice, Integer maxPrice);

  List<Book> queryByPrice(int begin, Integer pageSize, Integer minPrice, Integer maxPrice);
}
