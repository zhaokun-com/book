package com.zhaokun.service;

import com.zhaokun.pojo.Cart;

/**
 * @author zhaokun
 * @cteate 2026-06-236:18
 */
public interface OrderService {
  public String createOrder(Cart cart,Integer userId);
}
