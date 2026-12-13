package com.zhaokun.dao;

import com.zhaokun.dao.Impl.BookDaoImpl;
import com.zhaokun.pojo.Book;
import com.zhaokun.pojo.Page;
import org.junit.jupiter.api.Test;

import java.math.BigDecimal;
import java.util.List;

import static org.junit.jupiter.api.Assertions.*;

/**
 * @author zhaokun
 * @cteate 2026-05-2616:03
 */
class BookDaoTest {
BookDaoImpl bookDao=new BookDaoImpl();
  @Test
  void addBook() {
    bookDao.addBook(new Book(null,"生活的本质","李昆",new BigDecimal(129),1550,300,null));
  }

  @Test
  void deleteBookById() {
    bookDao.deleteBookById(9);
  }

  @Test
  void updateBook() {
    bookDao.updateBook(new Book(8,"生活的本质","李昆",new BigDecimal(129),1550,300,null));
  }

  @Test
  void queryBookById() {
    Book book = bookDao.queryBookById(8);
    System.out.println(book);
  }

  @Test
  void queryBooks() {
    List<Book> books = bookDao.queryBooks();
    books.forEach(System.out::println);
  }
  @Test
  public void queryForPageTotalCount() {
    System.out.println(bookDao.queryForPageTotalCount());
  }

  @Test
  public void queryForPageItems() {
    List<Book> items = bookDao.queryForPageItems(0, Page.PAGE_SIZE);
    for (Book book:items){
      System.out.println(book);
    }
//    items.forEach(System.out::println);
  }
}
