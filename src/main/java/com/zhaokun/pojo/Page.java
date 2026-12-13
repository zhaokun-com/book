package com.zhaokun.pojo;

import java.util.List;

/**
 * @author zhaokun
 * @cteate 2026-05-3122:40
 */
public class Page<T> {
  public static final Integer PAGE_SIZE = 4;
  //当前页码
  private Integer pageNo;
  //总页码
  private Integer pageTotal;
  //当前页面显示数量
  private Integer pageSize = PAGE_SIZE;
  //总记录数
  private Integer pageTotalCount;
  //当前页面数据
  private List<T> items;
  //根据价格筛选后的当前页面数据
  private List<T> itemPrice;

  //分页条地址
  private String url;

  //按价格区间查找总记录数
  Integer priceCount;
  public List<T> getItemPrice() {
    return itemPrice;
  }

  @Override
  public String toString() {
    return "Page{" +
      "pageNo=" + pageNo +
      ", pageTotal=" + pageTotal +
      ", pageSize=" + pageSize +
      ", pageTotalCount=" + pageTotalCount +
      ", items=" + items +
      ", itemPrice=" + itemPrice +
      ", url='" + url + '\'' +
      ", priceCount=" + priceCount +
      '}';
  }

  public void setItemPrice(List<T> itemPrice) {
    this.itemPrice = itemPrice;
  }



  public Integer getPriceCount() {
    return priceCount;
  }

  public void setPriceCount(Integer priceCount) {
    this.priceCount = priceCount;
  }

  public String getUrl() {
    return url;
  }

  public void setUrl(String url) {
    this.url = url;
  }

  public Page() {

  }

  public Integer getPageNo() {
    return pageNo;
  }

  public Integer getPageTotal() {
    return pageTotal;
  }

  public Integer getPageTotalCount() {
    return pageTotalCount;
  }

  public List<T> getItems() {
    return items;
  }

  public Page(Integer pageNo, Integer pageTotal, Integer pageSize, Integer pageTotalCount, List<T> items) {
    this.pageNo = pageNo;
    this.pageTotal = pageTotal;
    this.pageSize = pageSize;
    this.pageTotalCount = pageTotalCount;
    this.items = items;
  }

  public void setPageNo(Integer pageNo) {
    if (pageNo == null || pageNo < 1) {
      pageNo = 1;
    }
    if (pageTotal != null && pageNo > pageTotal) {
      pageNo = pageTotal;
    }
    this.pageNo = pageNo;
  }

  public void setPageTotal(Integer pageTotal) {
    this.pageTotal = pageTotal;
  }

  public void setPageSize(Integer pageSize) {
    this.pageSize = pageSize;
  }

  public void setPageTotalCount(Integer pageTotalCount) {
    this.pageTotalCount = pageTotalCount;
  }

  public void setItems(List<T> items) {
    this.items = items;
  }
}
