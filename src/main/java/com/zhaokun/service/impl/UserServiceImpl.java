package com.zhaokun.service.impl;

import com.zhaokun.dao.Impl.UserDaoImpl;
import com.zhaokun.pojo.User;
import com.zhaokun.service.UserService;

/**
 * @author zhaokun
 * @cteate 2026-05-177:45
 */
public class UserServiceImpl implements UserService {
  UserDaoImpl userDao=new UserDaoImpl();
  @Override
  public void registe(User user) {
   userDao.saveUser(user);
  }

  @Override
  public User login(User user) {
    return userDao.queryUserByUsernameAndPassword(user.getUsername(), user.getPassword());

  }

  @Override
  public Boolean exitUsernme(String username) {
    User user = userDao.queryUserByUsername(username);
    if (user==null){
      return false;
    }else {
      return true;
    }
  }
}
