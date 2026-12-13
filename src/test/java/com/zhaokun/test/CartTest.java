package com.zhaokun.test;

import com.zhaokun.pojo.Cart;
import com.zhaokun.pojo.CartItem;
import org.junit.jupiter.api.Test;

import java.math.BigDecimal;

import static org.junit.jupiter.api.Assertions.*;

/**
 * @author zhaokun
 * @cteate 2026-06-1611:19
 */
class CartTest {

  @Test
  void addItem() {
    Cart cart=new Cart();
    cart.addItem(new CartItem(1,"时间简史",1,new BigDecimal(100),new BigDecimal(100)));
    cart.addItem(new CartItem(1,"时间简史",1,new BigDecimal(100),new BigDecimal(100)));
    cart.addItem(new CartItem(1,"时间简史",1,new BigDecimal(100),new BigDecimal(100)));
    cart.addItem(new CartItem(1,"时间简史",1,new BigDecimal(100),new BigDecimal(100)));
    cart.addItem(new CartItem(1,"时间简史",1,new BigDecimal(100),new BigDecimal(100)));
    cart.addItem(new CartItem(1,"时间简史",1,new BigDecimal(100),new BigDecimal(100)));
    cart.addItem(new CartItem(2,"进化简史",1,new BigDecimal(100),new BigDecimal(100)));
    System.out.println(cart);
  }

  @Test
  void deleteItem() {
    Cart cart=new Cart();
    cart.addItem(new CartItem(1,"时间简史",1,new BigDecimal(100),new BigDecimal(100)));
    cart.addItem(new CartItem(1,"时间简史",1,new BigDecimal(100),new BigDecimal(100)));
    cart.addItem(new CartItem(1,"时间简史",1,new BigDecimal(100),new BigDecimal(100)));
    cart.addItem(new CartItem(1,"时间简史",1,new BigDecimal(100),new BigDecimal(100)));
    cart.addItem(new CartItem(1,"时间简史",1,new BigDecimal(100),new BigDecimal(100)));
    cart.addItem(new CartItem(1,"时间简史",1,new BigDecimal(100),new BigDecimal(100)));
    cart.addItem(new CartItem(2,"进化简史",1,new BigDecimal(100),new BigDecimal(100)));
  cart.deleteItem(2);
    System.out.println(cart);
  }

  @Test
  void clear() {
    Cart cart=new Cart();
    cart.addItem(new CartItem(1,"时间简史",1,new BigDecimal(100),new BigDecimal(100)));
    cart.addItem(new CartItem(1,"时间简史",1,new BigDecimal(100),new BigDecimal(100)));
    cart.addItem(new CartItem(1,"时间简史",1,new BigDecimal(100),new BigDecimal(100)));
    cart.addItem(new CartItem(1,"时间简史",1,new BigDecimal(100),new BigDecimal(100)));
    cart.addItem(new CartItem(1,"时间简史",1,new BigDecimal(100),new BigDecimal(100)));
    cart.addItem(new CartItem(1,"时间简史",1,new BigDecimal(100),new BigDecimal(100)));
    cart.addItem(new CartItem(2,"进化简史",1,new BigDecimal(100),new BigDecimal(100)));
    cart.clear();
    System.out.println(cart);
  }

  @Test
  void updateCount() {
    Cart cart=new Cart();
    cart.addItem(new CartItem(1,"时间简史",1,new BigDecimal(100),new BigDecimal(100)));
    cart.addItem(new CartItem(1,"时间简史",1,new BigDecimal(100),new BigDecimal(100)));
    cart.addItem(new CartItem(1,"时间简史",1,new BigDecimal(100),new BigDecimal(100)));
    cart.addItem(new CartItem(1,"时间简史",1,new BigDecimal(100),new BigDecimal(100)));
    cart.addItem(new CartItem(1,"时间简史",1,new BigDecimal(100),new BigDecimal(100)));
    cart.addItem(new CartItem(1,"时间简史",1,new BigDecimal(100),new BigDecimal(100)));
    cart.addItem(new CartItem(2,"进化简史",1,new BigDecimal(100),new BigDecimal(100)));
    cart.updateCount(2,4);
    System.out.println(cart);
  }
}
