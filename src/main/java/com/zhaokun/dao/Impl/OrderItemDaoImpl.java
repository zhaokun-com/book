package com.zhaokun.dao.Impl;

import com.zhaokun.dao.BaseDao;
import com.zhaokun.dao.OrderItemDao;
import com.zhaokun.pojo.OrderItem;

/**
 * @author zhaokun
 * @cteate 2026-06-227:27
 */
public class OrderItemDaoImpl extends BaseDao implements OrderItemDao {

  @Override
  public int saveOrderItem(OrderItem orderItem) {
    System.out.println("OrderItemDao线程【"+Thread.currentThread().getName()+"】");
    String sql="insert into t_order_item(name,count,price,totalprice,order_id) values(?,?,?,?,?)";
    return update(sql,orderItem.getName(),orderItem.getCount(),orderItem.getPrice(),orderItem.getTotalPrice(),orderItem.getOrderId());
  }
}
