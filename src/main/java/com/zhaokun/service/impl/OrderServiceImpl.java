package com.zhaokun.service.impl;

import com.zhaokun.dao.Impl.BookDaoImpl;
import com.zhaokun.dao.Impl.OrderDaoImpl;
import com.zhaokun.dao.Impl.OrderItemDaoImpl;
import com.zhaokun.dao.OrderDao;
import com.zhaokun.dao.OrderItemDao;
import com.zhaokun.pojo.*;
import com.zhaokun.service.OrderService;

import java.util.Date;
import java.util.Map;

/**
 * @author zhaokun
 * @cteate 2026-06-236:20
 */
public class OrderServiceImpl implements OrderService {
  OrderDao orderDao = new OrderDaoImpl();
  OrderItemDao orderItemDao = new OrderItemDaoImpl();
  BookDaoImpl bookDao = new BookDaoImpl();

  @Override
  public String createOrder(Cart cart, Integer userId) {
    //保证生成的订单号唯一
    String orderid = System.currentTimeMillis() + "" + userId;
    //创建一个订单对象
    Order order = new Order(orderid, new Date(), cart.getTotalPrice(), 0, userId);

    //保存订单
    orderDao.saveOrder(order);
    int i = 10 / 0;
    //遍历购物车的每一个商品转换为订单项并保存到数据库
    for (Map.Entry<Integer, CartItem> entry : cart.getItems().entrySet()) {
      CartItem cartItem = entry.getValue();
      OrderItem orderItem = new OrderItem(null, cartItem.getName(), cartItem.getCount(), cartItem.getPrice(), cartItem.getTotalPrice(), orderid);
      orderItemDao.saveOrderItem(orderItem);
      //重新设置book的销售额和库存，并返回给数据库
      Book book = bookDao.queryBookById(cartItem.getId());
      book.setSales(book.getSales() + cartItem.getCount());
      book.setStock(book.getStock() - cartItem.getCount());
      bookDao.updateBook(book);
    }
    //清空购物车时(提交订单后，应当清空购物车)
    cart.clear();
    return orderid;
  }
}
