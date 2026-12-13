package com.zhaokun.dao;

import com.zhaokun.pojo.Order;
import com.zhaokun.pojo.OrderItem;

/**
 * @author zhaokun
 * @cteate 2026-06-226:13
 */
public interface OrderDao {
  public int saveOrder(Order order);
}
