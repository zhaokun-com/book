package com.zhaokun.test;

import com.zhaokun.Utils.JDBCUtils;

import java.sql.Connection;

/**
 * @author zhaokun
 * @cteate 2026-05-1618:10
 */
public class JDBCTest {
  public static void main(String[] args) {
    for (int i = 0; i < 10; i++) {
      Connection conn = JDBCUtils.getConnection();
      System.out.println(conn);
    }
  }
}
