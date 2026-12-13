package com.zhaokun.service;

import com.zhaokun.pojo.User;

/**
 * @author zhaokun
 * @cteate 2026-05-177:39
 */
public interface UserService {

  /**
   * 注册用户，无返回值
   * @param user
   */
  public void registe(User user);

  /**
   * 登录，返回User
   * @param user
   * @return
   */
  public User login(User user);

  /**
   * 查看用户名是否存在，返回一个Boolean
   * @param username
   * @return
   */
  public Boolean exitUsernme(String username);
}
