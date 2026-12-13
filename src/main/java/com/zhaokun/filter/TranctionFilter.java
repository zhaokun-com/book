package com.zhaokun.filter;


import com.zhaokun.Utils.JDBCUtils;
import jakarta.servlet.*;

import java.io.IOException;

/**
 * @author zhaokun
 * @cteate 2026-06-2820:14
 */
public class TranctionFilter implements Filter {
  @Override
  public void init(FilterConfig filterConfig) throws ServletException {
    Filter.super.init(filterConfig);
  }

  @Override
  public void doFilter(ServletRequest servletRequest, ServletResponse servletResponse, FilterChain filterChain) throws IOException, ServletException {

    try {
      filterChain.doFilter(servletRequest,servletResponse);
      JDBCUtils.commitAndClose();
    } catch (Exception e) {
      JDBCUtils.rollbackAndClose();
      throw new RuntimeException(e);
    }

  }

  @Override
  public void destroy() {
    Filter.super.destroy();
  }
}
