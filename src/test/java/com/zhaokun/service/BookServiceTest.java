package com.zhaokun.service;

import com.zhaokun.pojo.Book;
import com.zhaokun.pojo.Page;
import com.zhaokun.service.impl.BookServiceImpl;
import org.junit.jupiter.api.Test;

import java.math.BigDecimal;
import java.util.List;

import static org.junit.jupiter.api.Assertions.*;

/**
 * @author zhaokun
 * @cteate 2026-05-2616:53
 */
class BookServiceTest {
  BookServiceImpl bookService=new BookServiceImpl();
  @Test
  void addBook() {
    bookService.addBook(new Book(null,"爱的本质","张昆",new BigDecimal(129),1550,300,null));
  }

  @Test
  void deleteBookById() {
    bookService.deleteBookById(10);
  }

  @Test
  void updateBook() {
    bookService.updateBook(new Book(5,"Ai的本质","李昆",new BigDecimal(129),1550,300,null));
  }

  @Test
  void queryBookById() {
    System.out.println(bookService.queryBookById(8));
  }

  @Test
  void queryBooks() {
    bookService.queryBooks().forEach(System.out::println);
  }
  @Test
  void page(){
    Page<Book> page = bookService.page(1, 4);
    System.out.println(page);
  }
}
