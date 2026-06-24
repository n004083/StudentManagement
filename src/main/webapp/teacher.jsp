<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.example.model.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || user.getUserType() != 2) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>高校教学管理系统 - 教师</title>
<style>
    body { font-family: Arial, sans-serif; margin: 0; padding: 0; background: #f0fff4; }
    .header { background: linear-gradient(135deg, #28a745, #1e7e34); color: white; padding: 15px 20px; box-shadow: 0 2px 10px rgba(40, 167, 69, 0.3); }
    .header h1 { margin: 0; }
    .header .logout { float: right; margin-top: 5px; }
    .header .logout a { color: white; text-decoration: none; padding: 6px 12px; background: rgba(255,255,255,0.2); border-radius: 4px; }
    .header .logout a:hover { background: rgba(255,255,255,0.3); }
    .content { padding: 20px; }
    .menu { display: grid; grid-template-columns: repeat(3, 1fr); gap: 20px; }
    .menu-item { background: white; padding: 25px; border-radius: 10px; text-align: center; cursor: pointer; border-left: 4px solid #28a745; box-shadow: 0 2px 8px rgba(0,0,0,0.08); transition: all 0.3s; }
    .menu-item:hover { transform: translateY(-3px); box-shadow: 0 5px 15px rgba(40, 167, 69, 0.2); background: #f0fff4; }
    .menu-item a { text-decoration: none; color: #333; }
    .menu-item h3 { margin-top: 0; color: #28a745; }
    h2 { color: #28a745; }
</style>
</head>
<body>
    <div class="header">
        <h1>高校教学管理系统 - 教师</h1>
        <div class="logout"><a href="login.jsp">退出登录</a></div>
    </div>
    <div class="content">
        <h2>欢迎, <%= user.getUsername() %></h2>
        <div class="menu">
            <div class="menu-item"><a href="TeacherServlet?action=schedule"><h3>查看课表</h3><p>查看授课安排</p></a></div>
            <div class="menu-item"><a href="TeacherServlet?action=students&classId=C001"><h3>查看学生</h3><p>查看授课班级学生</p></a></div>
            <div class="menu-item"><a href="TeacherServlet?action=inputScore&subjectId=S001&classId=C001"><h3>录入成绩</h3><p>录入学生成绩</p></a></div>
        </div>
    </div>
</body>
</html>