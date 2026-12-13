package com.zhaokun.pojo;

import java.math.BigDecimal;

/**
 * @author zhaokun
 * @cteate 2026-05-2611:30
 */
public class Book {
  private Integer id;
  private String name;
  private String author;
  private BigDecimal prices;
  private Integer sales;
  private Integer stock;
  private String imPath = "/statics/sun.jpg";

  public Book() {
  }

  @Override
  public String toString() {
    return "Book{" +
      "id=" + id +
      ", name='" + name + '\'' +
      ", author='" + author + '\'' +
      ", prices=" + prices +
      ", sales=" + sales +
      ", stock=" + stock +
      ", imPath='" + imPath + '\'' +
      '}';
  }

  public void setId(Integer id) {
    this.id = id;
  }

  public void setName(String name) {
    this.name = name;
  }

  public void setAuthor(String author) {
    this.author = author;
  }

  public void setPrices(BigDecimal prices) {
    this.prices = prices;
  }

  public void setSales(Integer sales) {
    this.sales = sales;
  }

  public void setStock(Integer stock) {
    this.stock = stock;
  }

  public void setImPath(String imPath) {
    if (imPath != null && !"".equals(imPath)) {
      this.imPath = imPath;
    }
  }

  public Integer getId() {
    return id;
  }

  public String getName() {
    return name;
  }

  public String getAuthor() {
    return author;
  }

  public BigDecimal getPrices() {
    return prices;
  }

  public Integer getSales() {
    return sales;
  }

  public Integer getStock() {
    return stock;
  }

  public String getImPath() {
    return imPath;
  }

  public Book(Integer id, String name, String author, BigDecimal prices, Integer sales, Integer stock, String imPath) {
    this.id = id;
    this.name = name;
    this.author = author;
    this.prices = prices;
    this.sales = sales;
    this.stock = stock;
    if (imPath != null && !"".equals(imPath)) {
      this.imPath = imPath;
    }
  }
}
