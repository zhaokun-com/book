package com.zhaokun.dao;

import com.zhaokun.Utils.JDBCUtils;
import org.apache.commons.dbutils.QueryRunner;
import org.apache.commons.dbutils.handlers.BeanHandler;
import org.apache.commons.dbutils.handlers.BeanListHandler;
import org.apache.commons.dbutils.handlers.ScalarHandler;

import java.sql.Connection;
import java.sql.SQLException;
import java.util.Calendar;
import java.util.List;

/**
 * @author zhaokun
 * @cteate 2026-05-1618:20
 */
public abstract class BaseDao {
  /**
   * update操作数据库，实现insert/update/delete
   */
  QueryRunner queryRunner = new QueryRunner();

  /**
   * @param sql
   * @param args
   * @return -1，表示表示update失败
   */
  public int update(String sql, Object... args) {
    Connection conn = JDBCUtils.getConnection();
    try {
      return queryRunner.update(conn, sql, args);
    } catch (Exception e) {
      e.printStackTrace();
      throw new RuntimeException(e);
    }
  }


  public Object queryForSingleValue(String sql,Object...args){
    Connection conn = JDBCUtils.getConnection();
    try {
       return queryRunner.query(conn,sql,new ScalarHandler<>(),args);
    } catch (Exception e) {
      e.printStackTrace();
      throw new RuntimeException(e);
    }
  }

  /**
   * @param sql
   * @param type
   * @param args
   * @param <T>
   * @return 返回单个元素
   */
  public <T> T queryForOne(String sql, Class<T> type, Object... args) {
     Connection conn=JDBCUtils.getConnection();
    try {
      return queryRunner.query(conn, sql, new BeanHandler<T>(type), args);
    }catch (Exception e) {
      e.printStackTrace();
      throw new RuntimeException(e);
    }
  }

  /**

   * @param sql
   * @param type
   * @param args
   * @param <T>
   * @return 返回集合
   */
  public <T> List<T> queryForList(String sql, Class<T> type, Object... args) {
    Connection conn = JDBCUtils.getConnection(); // 自己拿
    try {
      return queryRunner.query(conn, sql, new BeanListHandler<T>(type), args);
    } catch (Exception e) {
      e.printStackTrace();
      throw new RuntimeException(e);
    }
  }
}
