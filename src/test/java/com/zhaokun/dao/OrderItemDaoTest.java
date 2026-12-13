package com.zhaokun.dao;

import com.zhaokun.dao.Impl.OrderItemDaoImpl;
import com.zhaokun.pojo.OrderItem;
import org.junit.jupiter.api.Test;

import java.math.BigDecimal;

/**
 * @author zhaokun
 * @cteate 2026-06-2222:19
 */
class OrderItemDaoTest {

  @Test
  void saveOrderItem() {
   OrderItemDao orderItemDao =new OrderItemDaoImpl();
   orderItemDao.saveOrderItem(new OrderItem(null,"zhaokun",15,new BigDecimal(100),new BigDecimal(100),"12345"));
  }
}
