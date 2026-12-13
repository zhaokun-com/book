package com.zhaokun.pojo;

import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/**
 * @author zhaokun
 * @cteate 2026-06-169:57
 */
public class Cart {
//  private Integer totalCount;
//  private BigDecimal totalPrice;
  private Map<Integer, CartItem> items = new LinkedHashMap<Integer, CartItem>();

  /**
   * 添加商品
   */
  public void addItem(CartItem cartItem) {
    CartItem item = items.get(cartItem.getId());
    if (item == null) {
      items.put(cartItem.getId(), cartItem);
    } else {
      //购物车已经有该商品，数量+1
      item.setCount(item.getCount() + 1);
      //总金额增加
      item.setTotalPrice(cartItem.getPrice().multiply(new BigDecimal(item.getCount())));
    }
  }

  /**
   * 删除商品
   */
  public void deleteItem(Integer id) {
    items.remove(id);
  }

  /**
   * 清空商品
   */
  public void clear() {
    items.clear();
  }

  /**
   * 更新商品
   */
  public void updateCount(Integer id, Integer count) {
    CartItem item = items.get(id);
    if (item != null) {
      item.setCount(count);
      item.setTotalPrice(item.getPrice().multiply(new BigDecimal(item.getCount())));
    }
  }

  public Cart( Map<Integer, CartItem> items) {

    this.items = items;
  }

  public Cart() {
  }

  public Integer getTotalCount() {
    Integer totalCount = 0;
    for (Map.Entry<Integer, CartItem> entry : items.entrySet()) {
      totalCount += entry.getValue().getCount();
    }
    return totalCount;
  }



  public BigDecimal getTotalPrice() {
    BigDecimal totalPrice = new BigDecimal(0);
    for (Map.Entry<Integer, CartItem> entry : items.entrySet()) {
      totalPrice = totalPrice.add(entry.getValue().getTotalPrice());
    }
    return totalPrice;
  }



  public Map<Integer, CartItem> getItems() {
    return items;
  }

  public void setItems(Map<Integer, CartItem> items) {
    this.items = items;
  }

  @Override
  public String toString() {
    return "Cart{" +
      "totalCount=" + getTotalCount() +
      ", totalPrice=" + getTotalPrice() +
      ", items=" + items +
      '}';
  }
}
