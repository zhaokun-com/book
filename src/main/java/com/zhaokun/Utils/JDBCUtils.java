package com.zhaokun.Utils;

import com.alibaba.druid.pool.DruidDataSource;
import com.alibaba.druid.pool.DruidDataSourceFactory;
import com.alibaba.druid.pool.DruidPooledConnection;

import javax.sql.DataSource;
import java.io.InputStream;
import java.sql.Connection;
import java.sql.SQLException;
import java.util.Properties;

/**
 *
 *1.因为一个servlet的一个方法触发的一些列动作都是一个线程，使用ThreadLocal将同一个线程可以调用（conns.get()）同一个jdbc连接
 * 2.
 * @author zhaokun
 * @cteate 2026-05-1616:12
 */
public class JDBCUtils {
  private static DruidDataSource dataSource;
  private static ThreadLocal<Connection> conns = new ThreadLocal<Connection>();

  static {
    Properties properties = new Properties();
    InputStream stream = JDBCUtils.class.getClassLoader().getResourceAsStream("jdbc.properties");
    try {
      properties.load(stream);
      dataSource = (DruidDataSource) DruidDataSourceFactory.createDataSource(properties);

    } catch (Exception e) {
      e.printStackTrace();
    }
  }

  public static Connection getConnection() {
    Connection conn = conns.get();
    if (conn == null) {
      try {
        conn = dataSource.getConnection();
        conns.set(conn);//保存conn到ThreadLocal对象中
        conn.setAutoCommit(false);//设置手动管理事务
      } catch (Exception e) {
        e.printStackTrace();
      }
    }
    return conn;
  }

  //提交事务，并关闭释放连接
  public static void rollbackAndClose() {
    Connection conn = conns.get();
    if (conn != null) {
      try {
        conn.rollback();
      } catch (SQLException e) {
        e.printStackTrace();
      } finally {
        try {
          conn.close();
        } catch (SQLException e) {
          throw new RuntimeException(e);
        }
      }
    }
    conns.remove();//调用结束一定要删除conn，否则会会报错（因为Tomcat使用的是连接池技术与数据库连接）
  }

//  public static void closeConnection(Connection conn) {
//    if (conn != null) {
//      try {
//        conn.close();
//      } catch (Exception e) {
//        e.printStackTrace();
//      }
//    }
//  }

  public static void commitAndClose() {
    Connection conn = conns.get();
    if (conn != null) {
      try {
        conn.commit();
      } catch (SQLException e) {
        e.printStackTrace();
      } finally {
        try {
          conn.close();
        } catch (SQLException e) {
          throw new RuntimeException(e);
        }
      }
    }
    conns.remove();
  }

}
