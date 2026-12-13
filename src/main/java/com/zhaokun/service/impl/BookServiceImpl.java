package com.zhaokun.service.impl;

import com.zhaokun.dao.BaseDao;
import com.zhaokun.dao.Impl.BookDaoImpl;
import com.zhaokun.pojo.Book;
import com.zhaokun.pojo.Page;
import com.zhaokun.service.BookService;

import java.util.List;

/**
 * @author zhaokun
 * @cteate 2026-05-2616:41
 */
public class BookServiceImpl implements BookService {
  BookDaoImpl bookDao = new BookDaoImpl();

  @Override
  public int addBook(Book book) {
    return bookDao.addBook(book);
  }

  @Override
  public int deleteBookById(Integer id) {
    return bookDao.deleteBookById(id);
  }

  @Override
  public int updateBook(Book book) {
    return bookDao.updateBook(book);
  }

  @Override
  public Book queryBookById(Integer id) {
    return bookDao.queryBookById(id);
  }

  @Override
  public List<Book> queryBooks() {
    return bookDao.queryBooks();
  }

  @Override
  public Page<Book> page(Integer pageNo, Integer pageSize) {
    Page<Book> page = new Page<>();

    //设置每页显示的数量
    page.setPageSize(pageSize);
    //求总记录数
    Integer pageTotalCount = bookDao.queryForPageTotalCount();
    //设置总记录数
    page.setPageTotalCount(pageTotalCount);
    //求总的页码
    Integer pageTotal = (int) Math.ceil((double) pageTotalCount / pageSize);
//    if (pageTotalCount % pageSize > 0) {
//      pageTotal += 1;
//    }
    //设置页码
    page.setPageNo(pageNo);
    //设置总页码
    page.setPageTotal(pageTotal);
    //求当前页数据
    int begin = (page.getPageNo() - 1) * pageSize;
    List<Book> items = bookDao.queryForPageItems(begin, pageSize);
    //设置当前页数据
    page.setItems(items);
    return page;
  }

  @Override
  public Page<Book> pageSearch(Integer pageNo, Integer pageSize, Integer minPrice, Integer maxPrice) {
    Page<Book> page = new Page<>();
    //每页显示数据的数量
    page.setPageSize(pageSize);
    //设置页码
    page.setPageNo(pageNo);
    //求筛选后的总数据数并设置
    Integer priceCount = bookDao.queryByPriceCount(minPrice, maxPrice);
    page.setPriceCount(priceCount);
    //求总页数
    Integer priceCountTotal = priceCount / pageSize;
    if (priceCount % pageSize > 0) {
      priceCountTotal += 1;
    }
    page.setPageTotal(priceCountTotal);
    int begin = (page.getPageNo() - 1) * pageSize;
    List<Book> itemPrice=bookDao.queryByPrice(begin, pageSize,minPrice,maxPrice);
    page.setItemPrice(itemPrice);
    return page;
  }
}
