package com.zhaokun.service;

import com.zhaokun.pojo.Cart;
import com.zhaokun.pojo.CartItem;
import com.zhaokun.service.impl.OrderServiceImpl;
import org.junit.jupiter.api.Test;

import java.math.BigDecimal;

import static org.junit.jupiter.api.Assertions.*;

/**
 * @author zhaokun
 * @cteate 2026-06-236:59
 */
class OrderServiceTest {

  @Test
  void createOrder() {
    OrderServiceImpl orderService = new OrderServiceImpl();
    CartItem cartItem1 = new CartItem(1,"中国史1",10,new BigDecimal(100),new BigDecimal(1000));
    CartItem cartItem2 = new CartItem(2,"中国史2",10,new BigDecimal(100),new BigDecimal(1000));
    CartItem cartItem3 = new CartItem(3,"中国史3",10,new BigDecimal(100),new BigDecimal(1000));
    Cart cart=new Cart();
    cart.addItem(cartItem1);
    cart.addItem(cartItem2);
    cart.addItem(cartItem3);
    String order = orderService.createOrder(cart, 1);
    System.out.println("订单号为："+order);
  }
}
