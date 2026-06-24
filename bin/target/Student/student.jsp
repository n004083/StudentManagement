<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.example.model.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || user.getUserType() != 3) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>高校教学管理系统 - 学生</title>
<style>
    body { font-family: Arial, sans-serif; margin: 0; padding: 0; }
    .header { background: #333; color: white; padding: 15px 20px; }
    .header h1 { margin: 0; }
    .header .logout { float: right; margin-top: 5px; }
    .header .logout a { color: white; text-decoration: none; }
    .content { padding: 20px; }
    .menu { display: grid; grid-template-columns: repeat(2, 1fr); gap: 20px; }
    .menu-item { background: #f5f5f5; padding: 20px; border-radius: 8px; text-align: center; cursor: pointer; }
    .menu-item:hover { background: #e0e0e0; }
    .menu-item a { text-decoration: none; color: #333; }
    .menu-item h3 { margin-top: 0; }
</style>
</head>
<body>
    <div class="header">
        <h1>高校教学管理系统 - 学生</h1>
        <div class="logout"><a href="login.jsp">退出登录</a></div>
    </div>
    <div class="content">
        <h2>欢迎, <%= user.getUsername() %></h2>
        <div class="menu">
            <div class="menu-item"><a href="StudentServlet?action=courses"><h3>查看课程</h3><p>查看已选课程信息</p></a></div>
            <div class="menu-item"><a href="StudentServlet?action=scores"><h3>查看成绩</h3><p>查看课程成绩</p></a></div>
        </div>
    </div>
</body>
</html>