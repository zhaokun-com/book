package com.zhaokun.dao;

import com.zhaokun.dao.Impl.UserDaoImpl;
import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.*;
/**
    @author zhaokun
    @cteate 2026-05-1622:28
*/class UserDaoTest {

  @Test
  public void queryUserByUsername() {
    UserDaoImpl userDao = new UserDaoImpl();
    System.out.println(userDao.queryUserByUsername("admin"));
  }

  @Test
  void queryUserByUsernameAndPassword() {
  }

  @Test
  void saveUser() {
  }

    @Test
    void testQueryUserByUsername() {
    }

    @Test
    void testQueryUserByUsernameAndPassword() {
    }

    @Test
    void testSaveUser() {
    }
}
