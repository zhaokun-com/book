<%--
  Created by IntelliJ IDEA.
  User: zhaokun
  Date: 2026/5/22
  Time: 10:24
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<style>
  * {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: "Microsoft Yahei", sans-serif;
  }
  body {
    background-color: #f5f5f5;
  }
  /* 顶部导航 淘宝橙风格 */
  .top-nav {
    height: 44px;
    background-color: #ff4400;
    display: flex;
    justify-content: flex-end;
    align-items: center;
    padding-right: 80px;
  }
  .top-nav a {
    color: white;
    text-decoration: none;
    margin: 0 14px;
    font-size: 14px;
  }
  .top-nav a:hover {
    color: #fff5e8;
  }
  /* 头部logo+搜索 */
  .header {
    background: white;
    padding: 20px 80px;
    display: flex;
    justify-content: space-between;
    align-items: center;
    box-shadow: 0 1px 4px rgba(0,0,0,0.1);
  }
  .logo {
    font-size: 32px;
    font-weight: bold;
    color: #ff4400;
  }
  /* 搜索框 */
  .search-wrap {
    display: flex;
    gap:0;
  }
  .search-input {
    width: 450px;
    height: 42px;
    padding: 0 16px;
    border: 2px solid #ff4400;
    border-right: none;
    border-radius: 22px 0 0 22px;
    font-size: 15px;
  }
  .search-btn {
    height: 42px;
    width: 90px;
    background: #ff4400;
    color: white;
    border: none;
    border-radius: 0 22px 22px 0;
    cursor: pointer;
    font-size: 15px;
  }
  /* 筛选排序栏 */
  .filter-bar {
    width: 85%;
    margin: 20px auto;
    background: white;
    padding: 15px 20px;
    border-radius: 8px;
    display: flex;
    align-items: center;
    gap:20px;
  }
  .filter-bar span {
    color: #666;
  }
  .sort-select {
    height: 34px;
    padding: 0 10px;
    border:1px solid #ddd;
    border-radius:4px;
  }
  /* 图书卡片容器 Grid布局 淘宝式多列 */
  .book-container {
    width: 85%;
    margin: 0 auto 40px;
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(240px, 1fr));
    gap: 20px;
  }
  /* 图书卡片 */
  .book-card {
    background: white;
    border-radius: 8px;
    padding: 16px;
    box-shadow: 0 2px 8px rgba(0,0,0,0.06);
    transition: all 0.25s;
  }
  .book-card:hover {
    transform: translateY(-4px);
    box-shadow: 0 6px 16px rgba(0,0,0,0.12);
  }
  .book-name {
    font-size: 16px;
    font-weight: 500;
    color: #333;
    margin-bottom: 8px;
    overflow: hidden;
    text-overflow: ellipsis;
    white-space: nowrap;
  }
  .book-author {
    font-size: 13px;
    color: #888;
    margin-bottom: 10px;
  }
  .book-price {
    font-size: 18px;
    color: #ff4400;
    font-weight: bold;
    margin-bottom: 8px;
  }
  .book-info {
    font-size: 12px;
    color: #999;
    display: flex;
    justify-content: space-between;
  }
  /* 上传图书区域 */
  .upload-book {
    width: 85%;
    margin: 40px auto;
    background: white;
    padding: 30px;
    border-radius: 8px;
    box-shadow: 0 2px 8px rgba(0,0,0,0.06);
  }
  .upload-book h2 {
    color: #333;
    margin-bottom: 25px;
    border-left: 4px solid #ff4400;
    padding-left: 12px;
    font-size: 20px;
  }
  .upload-book table {
    margin: 0 auto;
  }
  .upload-book td {
    padding: 12px 15px;
    font-size: 15px;
  }
  .upload-book td:first-child {
    text-align: right;
    color: #555;
    font-weight: 500;
    width: 100px;
  }
  .upload-book input {
    width: 280px;
    height: 38px;
    padding: 0 12px;
    border: 1px solid #ddd;
    border-radius: 6px;
  }
  .submit-btn {
    background-color: #ff4400;
    color: white;
    border: none;
    cursor: pointer;
    width: 120px;
    height: 40px;
    border-radius:6px;
    font-size:15px;
  }
</style>


