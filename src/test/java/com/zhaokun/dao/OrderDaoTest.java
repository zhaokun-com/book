package com.zhaokun.dao;

import com.zhaokun.dao.Impl.OrderDaoImpl;
import com.zhaokun.pojo.Order;
import org.junit.jupiter.api.Test;

import java.math.BigDecimal;
import java.util.Date;

/**
 * @author zhaokun
 * @cteate 2026-06-2222:12
 */
class OrderDaoTest {

  @Test
  void saveOrder() {
    OrderDaoImpl orderDao = new OrderDaoImpl();
    orderDao.saveOrder(new Order("12345",new Date(),new BigDecimal(100),0,1));
  }
}
