package com.zhaokun.dao.Impl;

import com.zhaokun.dao.BaseDao;
import com.zhaokun.dao.UserDao;
import com.zhaokun.pojo.User;

/**
 * @author zhaokun
 * @cteate 2026-05-1622:08
 */
public class UserDaoImpl extends BaseDao implements UserDao {

  @Override
  public User queryUserByUsername(String username) {
    String sql = "select * from t_user where username=?";
    return queryForOne(sql, User.class, username);
  }

  @Override
  public User queryUserByUsernameAndPassword(String username, String password) {
    String sql = "select * from t_user where username=? and password=?";
    return queryForOne(sql, User.class, username,password);
  }

  @Override
  public int saveUser(User user) {
    String sql="insert into t_user(username,password,email) values(?,?,?)";
   return update(sql,user.getUsername(),user.getPassword(),user.getEmail());
  }
}
