<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.example.model.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || user.getUserType() != 1) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>高校教学管理系统 - 管理员</title>
<style>
    body { font-family: Arial, sans-serif; margin: 0; padding: 0; background: #fff5f5; }
    .header { background: linear-gradient(135deg, #dc3545, #b02a37); color: white; padding: 15px 20px; box-shadow: 0 2px 10px rgba(220, 53, 69, 0.3); }
    .header h1 { margin: 0; }
    .header .logout { float: right; margin-top: 5px; }
    .header .logout a { color: white; text-decoration: none; padding: 6px 12px; background: rgba(255,255,255,0.2); border-radius: 4px; }
    .header .logout a:hover { background: rgba(255,255,255,0.3); }
    .content { padding: 20px; }
    .menu { display: grid; grid-template-columns: repeat(2, 1fr); gap: 20px; }
    .menu-item { background: white; padding: 25px; border-radius: 10px; text-align: center; cursor: pointer; border-left: 4px solid #dc3545; box-shadow: 0 2px 8px rgba(0,0,0,0.08); transition: all 0.3s; }
    .menu-item:hover { transform: translateY(-3px); box-shadow: 0 5px 15px rgba(220, 53, 69, 0.2); background: #fff5f5; }
    .menu-item a { text-decoration: none; color: #333; }
    .menu-item h3 { margin-top: 0; color: #dc3545; }
    h2 { color: #dc3545; }
</style>
</head>
<body>
    <div class="header">
        <h1>高校教学管理系统 - 管理员</h1>
        <div class="logout"><a href="login.jsp">退出登录</a></div>
    </div>
    <div class="content">
        <h2>欢迎, <%= user.getUsername() %></h2>
        <div class="menu">
            <div class="menu-item"><a href="AdminServlet?action=users"><h3>用户管理</h3><p>查看和管理系统用户</p></a></div>
            <div class="menu-item"><a href="AdminServlet?action=addUser"><h3>添加用户</h3><p>创建新系统用户</p></a></div>
        </div>
    </div>
</body>
</html>