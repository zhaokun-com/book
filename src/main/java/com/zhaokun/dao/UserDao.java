package com.zhaokun.dao;

import com.zhaokun.pojo.User;

/**
 * @author zhaokun
 * @cteate 2026-05-1622:00
 */
public interface UserDao {

  /**
   * 根据用户名查询
   * @param usernamesername
   * @return
   */
  public User queryUserByUsername(String usernamesername);

  /**
   *
   * @param username
   * @param password
   * @return
   */

  public User queryUserByUsernameAndPassword(String username,String password);

  /**
   * 保存用户信息
   *
   * @param user@return
   */
  public int saveUser(User user);

}
