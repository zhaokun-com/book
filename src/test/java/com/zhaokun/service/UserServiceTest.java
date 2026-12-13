package com.zhaokun.service;

import com.zhaokun.dao.Impl.UserDaoImpl;
import com.zhaokun.pojo.User;
import com.zhaokun.service.impl.UserServiceImpl;
import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.*;

/**
 * @author zhaokun
 * @cteate 2026-05-1723:30
 */
class UserServiceTest {
      UserService userService=new UserServiceImpl();
  @Test
  void registe() {
      userService.registe(new User(null,"fengyuli","12345","fengyuli@qq.com"));
  }

  @Test
  void login() {
    User user = userService.login(new User(null, "zhaokun", "zhaokun", null));
    if(user==null){
      System.out.println("查无此人");
    }else {
      System.out.println(user);
    }
  }

  @Test
  void exitUsernme() {
    Boolean exitUsernme = userService.exitUsernme("zhaokun4");
    if (exitUsernme){
      System.out.println("此人存在");
    }else {
      System.out.println("此人不存在");
    }
  }
}
