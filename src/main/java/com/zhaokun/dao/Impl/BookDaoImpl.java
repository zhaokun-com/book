package com.zhaokun.dao.Impl;

import com.zhaokun.dao.BaseDao;
import com.zhaokun.dao.BookDao;
import com.zhaokun.pojo.Book;

import java.util.List;

/**
 * @author zhaokun
 * @cteate 2026-05-2611:42
 */
public class BookDaoImpl extends BaseDao implements BookDao {

  @Override
  public int addBook(Book book) {
    String sql = "insert into t_book (name,author,prices,sales,stock,img_path)values(?,?,?,?,?,?)";
    int update = update(sql, book.getName(), book.getAuthor(), book.getPrices(), book.getSales(), book.getStock(), book.getImPath());
    return update;
  }

  @Override
  public int deleteBookById(Integer id) {
    String sql = "delete from t_book where id=?";
    return update(sql, id);
  }


  @Override
  public int updateBook(Book book) {
    String sql = "update t_book set name=?,author=?,prices=?,sales=?,stock=?,img_path=? where id=?";
    return update(sql, book.getName(), book.getAuthor(), book.getPrices(), book.getSales(), book.getStock(), book.getImPath(), book.getId());
  }

  @Override
  public Book queryBookById(Integer id) {
    String sql = "select * from t_book where id=?";
    return queryForOne(sql, Book.class, id);
  }

  @Override
  public List<Book> queryBooks() {
    String sql = "select * from t_book";
    return queryForList(sql, Book.class);
  }

  @Override
  public Integer queryForPageTotalCount() {
    String sql = "select count(*) from t_book";
    Number count = (Number) queryForSingleValue(sql);
    return count.intValue();
  }

  @Override
  public List<Book> queryForPageItems(int begin, Integer pageSize) {
    String sql = "select * from t_book limit ?,? ";
    return queryForList(sql, Book.class, begin, pageSize);
  }

  @Override
  public Integer queryByPriceCount(Integer minPrice, Integer maxPrice) {
    String sql = "select count(*) from t_book where prices between ? and ?";
    Number countPrice = (Number) queryForSingleValue(sql, minPrice, maxPrice);
    return countPrice.intValue();
  }

  @Override
  public List<Book> queryByPrice(int begin, Integer pageSize,  Integer minPrice, Integer maxPrice) {
    String sql = "select * from t_book where prices between ? and ? limit ?,?";
    return queryForList(sql, Book.class, minPrice,maxPrice,begin,pageSize);
  }
}
