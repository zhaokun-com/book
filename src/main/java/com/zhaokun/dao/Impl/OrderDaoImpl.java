package com.zhaokun.dao.Impl;

import com.zhaokun.dao.BaseDao;
import com.zhaokun.dao.OrderDao;
import com.zhaokun.pojo.Order;
import com.zhaokun.pojo.OrderItem;

/**
 * @author zhaokun
 * @cteate 2026-06-226:14
 */
public class OrderDaoImpl extends BaseDao implements OrderDao  {
  @Override
  public int saveOrder(Order order) {
    String sql="insert into t_order(order_id,create_time,price,statues,user_id) values(?,?,?,?,?)";
   return update(sql,order.getOrderId(),order.getCreateTime(),order.getPrice(),order.getStatus(),order.getUserId());
  }
}
