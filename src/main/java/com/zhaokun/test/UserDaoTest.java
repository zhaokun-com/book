package com.zhaokun.test;

import com.zhaokun.dao.Impl.UserDaoImpl;
import com.zhaokun.pojo.User;
import org.testng.annotations.Test;


/**
    @author zhaokun
    @cteate 2026-05-1622:28
*/
class UserDaoTest {
  UserDaoImpl userDao = new UserDaoImpl();
  @Test
  public void queryUserByUsername() {
    System.out.println(userDao.queryUserByUsername("admin"));
  }

  @Test
 public void queryUserByUsernameAndPassword() {
    UserDaoImpl userDao = new UserDaoImpl();
    System.out.println(userDao.queryUserByUsernameAndPassword("admin", "admin"));

  }

  @Test
  public void saveUser() {
    UserDaoImpl userDao = new UserDaoImpl();
    userDao.saveUser(new User(null,"niuniu","niuniu","niuniu@qq.com"));
  }
}
