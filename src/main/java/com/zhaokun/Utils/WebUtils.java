package com.zhaokun.Utils;

import jakarta.servlet.http.HttpServletRequest;
import org.apache.commons.beanutils.BeanUtils;

import java.lang.reflect.InvocationTargetException;
import java.util.Map;

/**
 * @author zhaokun
 * @cteate 2026-05-2422:23
 */
public class WebUtils {
  public static <T> T copyParamToBean(Map value, T bean) {
    try {
      BeanUtils.populate(bean, value);
    } catch (Exception e) {
      e.printStackTrace();
    }
    return bean;
  }

  public static Integer parseInt(String str, Integer defalutValue) {
    if (str == null || str.trim().isEmpty()) {
      return defalutValue;
    } else {
      return Integer.parseInt(str);
    }
  }
}
