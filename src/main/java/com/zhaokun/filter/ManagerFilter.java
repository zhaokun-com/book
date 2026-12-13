package com.zhaokun.filter;

import jakarta.servlet.*;
import jakarta.servlet.http.HttpServletRequest;

import java.io.IOException;

/**
 * @author zhaokun
 * @cteate 2026-06-2715:38
 */
public class ManagerFilter implements Filter {
  @Override
  public void init(FilterConfig filterConfig) throws ServletException {
    Filter.super.init(filterConfig);
  }

  @Override
  public void doFilter(ServletRequest servletRequest, ServletResponse servletResponse, FilterChain filterChain) throws IOException, ServletException {
    HttpServletRequest httpServletRequest = (HttpServletRequest) servletRequest;
    Object user = httpServletRequest.getSession().getAttribute("user");
    if (user == null) {
      servletRequest.getRequestDispatcher("/pages/user/login.jsp").forward(servletRequest,servletResponse);
    }else{
      filterChain.doFilter(servletRequest,servletResponse);
    }
  }

  @Override
  public void destroy() {
    Filter.super.destroy();
  }
}
